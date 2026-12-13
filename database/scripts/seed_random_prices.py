#!/usr/bin/env python3
"""
Script to seed random prices for components that don't have prices in the database.

This script:
1. Finds all components without prices
2. Generates random prices based on component type
3. Inserts the prices into the ComponentPrices table

Usage:
    py -3.11 seed_random_prices.py ^
  --connection-string "Server=localhost;Database=KAZABUILD_DB;Trusted_Connection=Yes;Encrypt=Yes;TrustServerCertificate=Yes" ^
  --odbc-driver "ODBC Driver 17 for SQL Server"  ^
  --batch-size 1000

"""

import argparse
import logging
import random
import sys
import uuid
from datetime import datetime
from typing import Any, Dict, List, Optional, Tuple

try:
    import pyodbc
    from tqdm import tqdm
except ImportError:
    print("Missing dependencies. Please install: pip install pyodbc tqdm", file=sys.stderr)
    sys.exit(1)

# ========================================================================== #
# CONFIGURATION                                                              #
# ========================================================================== #

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
    datefmt="%Y-%m-%d %H:%M:%S",
)
logger = logging.getLogger(__name__)

# Fallback price ranges for different component types (in PLN)
# Format: (min_price, max_price)
COMPONENT_PRICE_RANGES: Dict[str, Tuple[float, float]] = {
    "CPU": (200.0, 3200.0),
    "GPU": (380.0, 6200.0),
    "MEMORY": (80.0, 1400.0),
    "MOTHERBOARD": (170.0, 1800.0),
    "STORAGE": (80.0, 1800.0),
    "POWER_SUPPLY": (100.0, 1200.0),
    "CASE": (95.0, 1000.0),
    "CASE_FAN": (22.0, 280.0),
    "COOLER": (60.0, 800.0),
    "MONITOR": (250.0, 3000.0),
}

# Default price range if component type is not found
DEFAULT_PRICE_RANGE = (10.0, 1000.0)

# Default vendor names for random selection
VENDOR_NAMES = [
    "Amazon",
    "Newegg",
    "Best Buy",
    "Micro Center",
    "B&H Photo",
    "TigerDirect",
    "Walmart",
    "Target",
    "Fry's Electronics",
    "Overstock",
]

# Default currency
DEFAULT_CURRENCY = "PLN"

# ========================================================================== #
# DATABASE CLASS                                                             #
# ========================================================================== #


class DatabaseConnection:
    """Manages database connection and queries."""

    def __init__(self, connection_string: str, odbc_driver: str = "ODBC Driver 17 for SQL Server"):
        self.connection_string = connection_string
        self.odbc_driver = odbc_driver
        self.conn = None
        self.cursor = None

    def connect(self):
        """Establish database connection."""
        try:
            # Add ODBC driver to connection string if not present
            conn_str = self.connection_string
            if "Driver=" not in conn_str:
                conn_str = f"Driver={{{self.odbc_driver}}};{conn_str}"

            self.conn = pyodbc.connect(conn_str)
            self.cursor = self.conn.cursor()
            logger.info("Successfully connected to database")
        except pyodbc.Error as e:
            logger.error(f"Failed to connect to database: {e}")
            raise

    def disconnect(self):
        """Close database connection."""
        if self.cursor:
            self.cursor.close()
        if self.conn:
            self.conn.close()
        logger.info("Database connection closed")

    def execute(self, query: str, params: tuple = ()):
        """Execute a query."""
        if params:
            return self.cursor.execute(query, params)
        return self.cursor.execute(query)

    def executemany(self, query: str, params_list: List[tuple]):
        """Execute a query for multiple sets of parameters."""
        return self.cursor.executemany(query, params_list)

    def fetchall(self):
        """Fetch all results from the last query."""
        return self.cursor.fetchall()

    def commit(self):
        """Commit the current transaction."""
        self.conn.commit()


# ========================================================================== #
# PRICE SEEDING LOGIC                                                        #
# ========================================================================== #


def truncate_string(value: str, max_length: int) -> str:
    """
    Truncate a string to the maximum length.
    
    Args:
        value: String to truncate
        max_length: Maximum allowed length
    
    Returns:
        Truncated string
    """
    if len(value) <= max_length:
        return value
    return value[:max_length - 3] + "..."


def get_price_range(component_type: str) -> Tuple[float, float]:
    """
    Get the price range for a component type.
    
    Args:
        component_type: The type of component (e.g., "CPU", "GPU")
    
    Returns:
        Tuple of (min_price, max_price)
    """
    # Try exact match first
    if component_type in COMPONENT_PRICE_RANGES:
        return COMPONENT_PRICE_RANGES[component_type]
    
    # Try case-insensitive match
    for key, value in COMPONENT_PRICE_RANGES.items():
        if key.upper() == component_type.upper():
            return value
    
    # Return default range
    logger.warning(f"Unknown component type '{component_type}', using default price range")
    return DEFAULT_PRICE_RANGE


def _to_float(value: Any, default: float = 0.0) -> float:
    """Safely convert SQL numeric/Decimal values to float."""
    if value is None:
        return default
    try:
        return float(value)
    except (TypeError, ValueError):
        return default


def _clamp(value: float, low: float, high: float) -> float:
    """Clamp a numeric value between low and high bounds."""
    return max(low, min(high, value))


def _normalize_component_type(component_type: Any) -> str:
    """Normalize database component type labels into canonical uppercase keys."""
    raw = str(component_type or "").upper().replace("-", "_").replace(" ", "_")
    aliases = {
        "POWERSUPPLY": "POWER_SUPPLY",
        "PSU": "POWER_SUPPLY",
        "CASEFAN": "CASE_FAN",
        "PCCASE": "CASE",
        "RAM": "MEMORY",
    }
    return aliases.get(raw, raw)


def generate_spec_based_price(component: Dict[str, Any]) -> float:
    """
    Generate a realistic PLN price based on the component's hardware specifications,
    applying small random vendor variance (+/- 8%).

    Args:
        component: Dictionary containing component metadata and specification columns

    Returns:
        Calculated price in PLN rounded to 2 decimal places
    """
    comp_type = _normalize_component_type(component.get("type"))
    name_u = str(component.get("name") or "").upper()
    variance = random.uniform(0.92, 1.08)

    if comp_type == "CPU":
        cores = _to_float(component.get("cpu_cores"), 4.0)
        boost_raw = _to_float(component.get("cpu_boost"), 3.5)
        boost_ghz = boost_raw / 1000.0 if boost_raw > 100.0 else boost_raw
        socket_u = str(component.get("cpu_socket") or "").upper()

        base = 110.0 + cores * 75.0 + max(0.0, boost_ghz - 3.0) * 140.0
        if "AM5" in socket_u or "1851" in socket_u:
            base += 180.0
        elif "1700" in socket_u:
            base += 90.0
        elif "AM4" in socket_u or "1200" in socket_u:
            base += 20.0
        if "X3D" in name_u:
            base += 420.0
        if any(k in name_u for k in ("THREADRIPPER", "EPYC", "XEON")):
            base *= 1.4
        return round(_clamp(base * variance, 200.0, 3200.0), 2)

    if comp_type == "GPU":
        vram_raw = _to_float(component.get("gpu_vram"), 4.0)
        vram_gb = vram_raw / 1024.0 if vram_raw > 512.0 else vram_raw
        boost_mhz = _to_float(component.get("gpu_boost"), 1500.0)

        base = 180.0 + vram_gb * 95.0 + max(0.0, boost_mhz - 1200.0) * 0.42
        if any(k in name_u for k in ("5090", "4090", "RTX 5000", "RTX 6000", "W7900")):
            base += 2200.0
        elif any(k in name_u for k in ("5080", "4080", "7900 XTX", "9070 XT")):
            base += 1300.0
        elif any(k in name_u for k in ("5070", "4070", "3090", "3080", "7900 XT", "7800 XT")):
            base += 650.0
        elif any(k in name_u for k in ("4060", "3070", "3060", "7700 XT", "7600", "6700")):
            base += 160.0
        return round(_clamp(base * variance, 380.0, 6200.0), 2)

    if comp_type == "MOTHERBOARD":
        ram_u = str(component.get("mb_ram_type") or "").upper()
        socket_u = str(component.get("mb_socket") or "").upper()
        wifi = str(component.get("mb_wifi") or "").strip().lower()
        ram_slots = _to_float(component.get("mb_ram_slots"), 2.0)

        base = 180.0
        if "DDR5" in ram_u:
            base += 220.0
        elif "DDR4" in ram_u:
            base += 60.0
        if "AM5" in socket_u or "1851" in socket_u:
            base += 180.0
        elif "1700" in socket_u:
            base += 90.0
        if wifi and wifi not in ("none", "no", "n/a"):
            base += 130.0
        if ram_slots >= 4.0:
            base += 90.0
        return round(_clamp(base * variance, 170.0, 1800.0), 2)

    if comp_type == "MEMORY":
        cap_gb = _to_float(component.get("mem_capacity"), 16.0)
        if cap_gb > 1_000_000_000:
            cap_gb /= 1_000_000_000.0
        elif cap_gb > 512.0:
            cap_gb /= 1024.0
        ram_u = str(component.get("mem_ram_type") or "").upper()
        speed = _to_float(component.get("mem_speed"), 3200.0)
        has_rgb = bool(component.get("mem_rgb"))

        base = 40.0 + cap_gb * 9.5
        if "DDR5" in ram_u:
            base *= 1.3
        if speed > 4000.0:
            base += (speed - 4000.0) * 0.03
        if has_rgb:
            base += 35.0
        return round(_clamp(base * variance, 80.0, 1400.0), 2)

    if comp_type == "STORAGE":
        cap_gb = _to_float(component.get("st_capacity"), 500.0)
        if 0.0 < cap_gb <= 32.0:
            cap_gb *= 1000.0
        elif cap_gb > 50000.0:
            cap_gb /= 1024.0
        drive_u = str(component.get("st_drive_type") or "").upper()
        has_nvme = bool(component.get("st_nvme"))

        per_gb = 0.24 if has_nvme else (0.18 if "SSD" in drive_u else 0.09)
        base = 55.0 + cap_gb * per_gb + (40.0 if has_nvme else 0.0)
        return round(_clamp(base * variance, 80.0, 1800.0), 2)

    if comp_type == "POWER_SUPPLY":
        wattage = _to_float(component.get("psu_wattage"), 550.0)
        eff_u = str(component.get("psu_efficiency") or "").upper()
        mod_u = str(component.get("psu_modularity") or "").upper()

        base = 50.0 + wattage * 0.32
        if "TITANIUM" in eff_u:
            base += 280.0
        elif "PLATINUM" in eff_u:
            base += 180.0
        elif "GOLD" in eff_u:
            base += 75.0
        if "FULL" in mod_u:
            base += 70.0
        elif "SEMI" in mod_u:
            base += 30.0
        return round(_clamp(base * variance, 100.0, 1200.0), 2)

    if comp_type == "CASE":
        ff_u = str(component.get("case_form_factor") or "").upper()
        transparent = bool(component.get("case_transparent"))
        max_gpu_len = _to_float(component.get("case_max_gpu_len"), 320.0)

        base = 110.0
        if "FULL" in ff_u or "EATX" in ff_u:
            base += 240.0
        elif "MID" in ff_u or "ATX" in ff_u:
            base += 75.0
        if transparent:
            base += 60.0
        if max_gpu_len > 360.0:
            base += 75.0
        return round(_clamp(base * variance, 95.0, 1000.0), 2)

    if comp_type == "COOLER":
        is_water = bool(component.get("cooler_water"))
        rad_size = _to_float(component.get("cooler_rad_size"), 240.0)
        fan_qty = max(1.0, _to_float(component.get("cooler_fan_qty"), 1.0))

        base = (180.0 + rad_size * 0.85) if is_water else (55.0 + fan_qty * 45.0)
        return round(_clamp(base * variance, 60.0, 800.0), 2)

    if comp_type == "CASE_FAN":
        qty = max(1.0, _to_float(component.get("fan_qty"), 1.0))
        has_pwm = bool(component.get("fan_pwm"))
        led = str(component.get("fan_led") or "").strip().lower()

        unit = 24.0 + (10.0 if has_pwm else 0.0)
        if led and led not in ("none", "no", "n/a"):
            unit += 14.0
        return round(_clamp(qty * unit * variance, 22.0, 280.0), 2)

    if comp_type == "MONITOR":
        v_res = _to_float(component.get("mon_vres"), 1080.0)
        refresh = _to_float(component.get("mon_refresh"), 60.0)
        screen_size = _to_float(component.get("mon_size"), 24.0)
        panel_u = str(component.get("mon_panel") or "").upper()

        base = 220.0
        if v_res >= 2160.0:
            base += 950.0
        elif v_res >= 1440.0:
            base += 420.0
        else:
            base += 60.0

        if refresh >= 240.0:
            base += 520.0
        elif refresh >= 144.0:
            base += 220.0
        elif refresh >= 100.0:
            base += 90.0

        if screen_size >= 32.0:
            base += 260.0
        elif screen_size >= 27.0:
            base += 110.0

        if "OLED" in panel_u:
            base += 1050.0
        elif "IPS" in panel_u:
            base += 65.0
        return round(_clamp(base * variance, 250.0, 3000.0), 2)

    # Fallback to range-based random pricing for unrecognized types
    min_price, max_price = get_price_range(comp_type)
    return round(random.uniform(min_price, max_price), 2)


def get_components_for_pricing(
    db: DatabaseConnection,
    include_priced: bool = False
) -> List[Dict[str, Any]]:
    """
    Fetch components along with their hardware specifications for spec-based pricing.

    Args:
        db: Database connection
        include_priced: If True, fetch all components (used with --reseed-prices)

    Returns:
        List of component specification dictionaries
    """
    where_clause = "" if include_priced else """
        WHERE NOT EXISTS (
            SELECT 1
            FROM ComponentPrices cp
            WHERE cp.ComponentId = c.Id
        )
    """

    query = f"""
        SELECT
            c.Id,
            c.Name,
            c.Type,
            cpu.CoreTotal AS CpuCores,
            cpu.BoostPerformanceSpeed AS CpuBoost,
            cpu.SocketType AS CpuSocket,
            gpu.VideoMemoryAmount AS GpuVram,
            gpu.CoreBoostClockSpeed AS GpuBoost,
            mb.RAMType AS MbRamType,
            mb.SocketType AS MbSocket,
            mb.WirelessNetworkingStandard AS MbWifi,
            mb.RAMSlotsAmount AS MbRamSlots,
            mem.Capacity AS MemCapacity,
            mem.RAMType AS MemRamType,
            mem.Speed AS MemSpeed,
            mem.HaveRGB AS MemRgb,
            st.Capacity AS StCapacity,
            st.DriveType AS StDriveType,
            st.HasNVMe AS StNvme,
            psu.PowerOutput AS PsuWattage,
            psu.EfficiencyRating AS PsuEfficiency,
            psu.ModularityType AS PsuModularity,
            cs.FormFactor AS CaseFormFactor,
            cs.HasTransparentSidePanel AS CaseTransparent,
            cs.MaxVideoCardLength AS CaseMaxGpuLen,
            cl.IsWaterCooled AS CoolerWater,
            cl.RadiatorSize AS CoolerRadSize,
            cl.FanQuantity AS CoolerFanQty,
            cf.Quantity AS FanQty,
            cf.PulseWidthModulation AS FanPwm,
            cf.LEDType AS FanLed,
            mon.VerticalResolution AS MonVres,
            mon.MaxRefreshRate AS MonRefresh,
            mon.ScreenSize AS MonSize,
            mon.PanelType AS MonPanel
        FROM Components c
        LEFT JOIN CPUComponents cpu ON cpu.Id = c.Id
        LEFT JOIN GPUComponents gpu ON gpu.Id = c.Id
        LEFT JOIN MotherboardComponents mb ON mb.Id = c.Id
        LEFT JOIN MemoryComponents mem ON mem.Id = c.Id
        LEFT JOIN StorageComponents st ON st.Id = c.Id
        LEFT JOIN PowerSupplyComponents psu ON psu.Id = c.Id
        LEFT JOIN CaseComponents cs ON cs.Id = c.Id
        LEFT JOIN CoolerComponents cl ON cl.Id = c.Id
        LEFT JOIN CaseFanComponents cf ON cf.Id = c.Id
        LEFT JOIN MonitorComponents mon ON mon.Id = c.Id
        {where_clause}
        ORDER BY c.Type, c.Name
    """

    db.execute(query)
    results = db.fetchall()

    components: List[Dict[str, Any]] = []
    for row in results:
        components.append({
            "id": str(row.Id),
            "name": row.Name,
            "type": row.Type,
            "cpu_cores": row.CpuCores,
            "cpu_boost": row.CpuBoost,
            "cpu_socket": row.CpuSocket,
            "gpu_vram": row.GpuVram,
            "gpu_boost": row.GpuBoost,
            "mb_ram_type": row.MbRamType,
            "mb_socket": row.MbSocket,
            "mb_wifi": row.MbWifi,
            "mb_ram_slots": row.MbRamSlots,
            "mem_capacity": row.MemCapacity,
            "mem_ram_type": row.MemRamType,
            "mem_speed": row.MemSpeed,
            "mem_rgb": row.MemRgb,
            "st_capacity": row.StCapacity,
            "st_drive_type": row.StDriveType,
            "st_nvme": row.StNvme,
            "psu_wattage": row.PsuWattage,
            "psu_efficiency": row.PsuEfficiency,
            "psu_modularity": row.PsuModularity,
            "case_form_factor": row.CaseFormFactor,
            "case_transparent": row.CaseTransparent,
            "case_max_gpu_len": row.CaseMaxGpuLen,
            "cooler_water": row.CoolerWater,
            "cooler_rad_size": row.CoolerRadSize,
            "cooler_fan_qty": row.CoolerFanQty,
            "fan_qty": row.FanQty,
            "fan_pwm": row.FanPwm,
            "fan_led": row.FanLed,
            "mon_vres": row.MonVres,
            "mon_refresh": row.MonRefresh,
            "mon_size": row.MonSize,
            "mon_panel": row.MonPanel,
        })

    return components


def clear_all_prices(db: DatabaseConnection) -> None:
    """Delete all existing rows from ComponentPrices before reseeding."""
    logger.info("Clearing existing records from ComponentPrices...")
    db.execute("DELETE FROM ComponentPrices")
    db.commit()
    logger.info("Cleared all existing component prices")


def seed_prices_for_components(
    db: DatabaseConnection,
    components: List[Dict[str, Any]],
    currency: str = DEFAULT_CURRENCY,
    batch_size: int = 1000
) -> int:
    """
    Seed spec-based prices for a list of components.

    Args:
        db: Database connection
        components: List of component specification dictionaries
        currency: Currency code (default: PLN)
        batch_size: Number of prices to insert per batch

    Returns:
        Number of prices inserted
    """
    if not components:
        logger.info("No components found to seed prices for")
        return 0

    insert_query = """
        INSERT INTO ComponentPrices
        (Id, SourceUrl, ComponentId, VendorName, FetchedAt, Price, Currency, DatabaseEntryAt, LastEditedAt, Note)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    """

    now = datetime.utcnow()
    price_records = []

    logger.info(f"Generating spec-based prices for {len(components)} components...")

    for component in tqdm(components, desc="Generating prices"):
        component_id = component["id"]
        component_name = component["name"]
        price = generate_spec_based_price(component)
        vendor_name = truncate_string(random.choice(VENDOR_NAMES), 50)

        # Generate a fake but realistic-looking URL (max 255 chars)
        base_url = f"https://www.{vendor_name.lower().replace(' ', '')}.com/product/{component_id[:8]}"
        source_url = truncate_string(base_url, 255)

        # Truncate note to max 255 characters
        note_text = f"Seeded spec-based price - {component_name}"
        note = truncate_string(note_text, 255)

        price_id = str(uuid.uuid4())

        price_records.append((
            price_id,
            source_url,
            component_id,
            vendor_name,
            now,
            price,
            currency,
            now,
            now,
            note
        ))

    # Insert in batches
    logger.info(f"Inserting {len(price_records)} prices into database...")
    total_inserted = 0

    for i in tqdm(range(0, len(price_records), batch_size), desc="Inserting prices"):
        batch = price_records[i:i + batch_size]
        db.cursor.fast_executemany = True
        db.executemany(insert_query, batch)
        db.commit()
        total_inserted += len(batch)

    logger.info(f"Successfully inserted {total_inserted} prices")
    return total_inserted


# ========================================================================== #
# MAIN                                                                       #
# ========================================================================== #


def main():
    parser = argparse.ArgumentParser(
        description="Seed spec-based PLN prices for components in the database"
    )
    parser.add_argument(
        "--connection-string",
        required=True,
        help="SQL Server connection string (without Driver=)"
    )
    parser.add_argument(
        "--odbc-driver",
        default="ODBC Driver 17 for SQL Server",
        help="ODBC driver name (default: 'ODBC Driver 17 for SQL Server')"
    )
    parser.add_argument(
        "--currency",
        default=DEFAULT_CURRENCY,
        help="Currency code (default: PLN)"
    )
    parser.add_argument(
        "--batch-size",
        type=int,
        default=1000,
        help="Number of prices to insert per batch (default: 1000)"
    )
    parser.add_argument(
        "--reseed-prices",
        action="store_true",
        help="Delete all existing ComponentPrices and reseed spec-based prices for every component"
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Show what would be done without actually modifying prices"
    )

    args = parser.parse_args()

    db = DatabaseConnection(args.connection_string, args.odbc_driver)

    try:
        db.connect()

        # Fetch components with specs
        logger.info("Loading components for pricing...")
        components = get_components_for_pricing(db, include_priced=args.reseed_prices)

        if not components:
            logger.info("All components already have prices. Use --reseed-prices to replace them.")
            return

        # Group by type for reporting
        type_counts: Dict[str, int] = {}
        for comp in components:
            comp_type = str(comp["type"])
            type_counts[comp_type] = type_counts.get(comp_type, 0) + 1

        logger.info(f"Found {len(components)} components to price:")
        for comp_type, count in sorted(type_counts.items()):
            logger.info(f"  {comp_type}: {count}")

        if args.dry_run:
            logger.info("DRY RUN: Showing sample calculated prices (first 5 components):")
            for comp in components[:5]:
                sample_price = generate_spec_based_price(comp)
                logger.info(f"  [{comp['type']}] {comp['name']} -> {sample_price:.2f} {args.currency}")
            logger.info("Run without --dry-run to apply changes")
            return

        if args.reseed_prices:
            clear_all_prices(db)

        # Seed prices
        total_inserted = seed_prices_for_components(
            db,
            components,
            currency=args.currency,
            batch_size=args.batch_size
        )

        logger.info(f"Successfully seeded {total_inserted} prices")

    except Exception as e:
        logger.error(f"Error: {e}", exc_info=True)
        sys.exit(1)
    finally:
        db.disconnect()


if __name__ == "__main__":
    main()

