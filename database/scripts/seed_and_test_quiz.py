#!/usr/bin/env python3
"""
Seed KAZABUILD questionnaire questions/answers permanently and test build generation.

Usage (Seed + Test):
    py -3.11 seed_and_test_quiz.py ^
      --connection-string "Server=localhost,1433;Database=kazabuild_db;UID=sa;PWD=YourStrong!Passw0rd123;Encrypt=No;TrustServerCertificate=Yes" ^
      --api-url "http://localhost:5000" ^
      --auth-token "<YOUR_JWT_TOKEN>" ^
      --user-id "<YOUR_USER_UUID>" ^
      --iterations 10

Usage (Seed Only):
    py -3.11 seed_and_test_quiz.py ^
      --connection-string "Server=localhost,1433;Database=kazabuild_db;UID=sa;PWD=YourStrong!Passw0rd123;Encrypt=No;TrustServerCertificate=Yes" ^
      --seed-only
"""

import argparse
import csv
import itertools
import json
import logging
import random
import sys
import uuid
from typing import Dict, List, Tuple

try:
    import pyodbc
    import requests
    from tqdm import tqdm
    import urllib3

    urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)
except ImportError:
    print("Missing dependencies. Please install: py -3.11 -m pip install pyodbc requests tqdm", file=sys.stderr)
    sys.exit(1)

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
    datefmt="%Y-%m-%d %H:%M:%S",
)
logger = logging.getLogger(__name__)

MANDATORY_QUESTIONS = [
    "quiz_q_01_usage",
    "quiz_q_02_workload",
    "quiz_q_04_budget",
]

SINGLE_SELECT_QUESTIONS = {
    "quiz_q_02_workload",
    "quiz_q_04_budget",
}

QUIZ_DATA: Dict[str, List[str]] = {
    "quiz_q_01_usage": [
        "usage_everyday",
        "usage_gaming",
        "usage_creative",
        "usage_3d_engineering",
        "usage_coding_ai",
        "usage_streaming_audio",
    ],
    "quiz_q_02_workload": [
        "workload_light",
        "workload_moderate",
        "workload_heavy",
        "workload_pro",
    ],
    "quiz_q_03_priority": [
        "priority_graphics",
        "priority_multitasking",
        "priority_quiet",
        "priority_reliability",
        "priority_looks",
    ],
    "quiz_q_04_budget": [
        "budget_01_entry",
        "budget_02_balanced",
        "budget_03_mid_high",
        "budget_04_performance",
        "budget_05_enthusiast",
    ],
}

BUDGET_BOUNDS_PLN: Dict[str, Tuple[float, float]] = {
    "budget_01_entry": (2000.0, 3200.0),
    "budget_02_balanced": (3200.0, 4800.0),
    "budget_03_mid_high": (4800.0, 7000.0),
    "budget_04_performance": (7000.0, 10500.0),
    "budget_05_enthusiast": (10500.0, 15000.0),
}

class DatabaseConnection:
    """Manages SQL Server connection and queries."""

    def __init__(self, connection_string: str, odbc_driver: str = "ODBC Driver 17 for SQL Server"):
        self.connection_string = connection_string
        self.odbc_driver = odbc_driver
        self.conn = None
        self.cursor = None

    def connect(self):
        conn_str = self.connection_string
        if "Driver=" not in conn_str:
            conn_str = f"Driver={{{self.odbc_driver}}};{conn_str}"
        self.conn = pyodbc.connect(conn_str)
        self.cursor = self.conn.cursor()
        logger.info("Connected to database.")

    def disconnect(self):
        if self.cursor:
            self.cursor.close()
        if self.conn:
            self.conn.close()
        logger.info("Disconnected from database.")

    def execute(self, query: str, params: tuple = ()):
        if params:
            return self.cursor.execute(query, params)
        return self.cursor.execute(query)

    def fetchall(self):
        return self.cursor.fetchall()

    def commit(self):
        self.conn.commit()


class QuizSeederAndTester:
    def __init__(self, db: DatabaseConnection, api_url: str = "", auth_token: str = "", user_id: str = ""):
        self.db = db
        self.api_url = api_url.rstrip("/")
        self.headers = {
            "Authorization": f"Bearer {auth_token}",
            "Content-Type": "application/json",
        }
        self.user_id = user_id
        self.questions: Dict[str, Dict] = {}
        self.all_answer_ids: List[str] = []
        self.answer_map: Dict[str, str] = {}

    def reset_quiz(self):
        """Remove all existing questionnaire questions, answers, and user answer records."""
        logger.info("Resetting existing questionnaire data...")
        self.db.execute("DELETE FROM UserAnswers")
        self.db.execute("UPDATE UserPreferences SET UserPreferenceAnswerId = NULL")
        self.db.execute("DELETE FROM UserPreferenceAnswers")
        self.db.execute("DELETE FROM UserPreferences")
        self.db.commit()
        self.questions.clear()
        self.all_answer_ids.clear()
        self.answer_map.clear()
        logger.info("Cleared all old quiz questions and answers.")

    def load_and_seed_quiz(self):
        """Load existing questionnaire data and permanently insert any missing questions or answers."""
        logger.info("Loading existing questionnaire metadata...")

        self.db.execute("SELECT Id, Question FROM UserPreferences")
        for row in self.db.fetchall():
            self.questions[row.Question] = {"id": str(row.Id), "answers": []}

        self.db.execute("SELECT Id, UserPreferenceId, Answer FROM UserPreferenceAnswers")
        for row in self.db.fetchall():
            a_id, q_id, a_text = str(row.Id), str(row.UserPreferenceId), row.Answer
            self.all_answer_ids.append(a_id)
            for q_text, q_data in self.questions.items():
                if q_data["id"] == q_id:
                    q_data["answers"].append({"id": a_id, "text": a_text})
                    self.answer_map[a_id] = f"[{q_text}] {a_text}"
                    break

        inserted_questions = 0
        inserted_answers = 0

        for q_text, answers in QUIZ_DATA.items():
            if q_text in self.questions:
                q_id = self.questions[q_text]["id"]
            else:
                q_id = str(uuid.uuid4())
                self.db.execute(
                    "INSERT INTO UserPreferences (Id, Question, DatabaseEntryAt, LastEditedAt) "
                    "VALUES (?, ?, GETUTCDATE(), GETUTCDATE())",
                    (q_id, q_text),
                )
                self.questions[q_text] = {"id": q_id, "answers": []}
                inserted_questions += 1

            existing_answers = {a["text"] for a in self.questions[q_text]["answers"]}
            for ans_text in answers:
                if ans_text not in existing_answers:
                    a_id = str(uuid.uuid4())
                    self.db.execute(
                        "INSERT INTO UserPreferenceAnswers (Id, UserPreferenceId, Answer, DatabaseEntryAt, LastEditedAt) "
                        "VALUES (?, ?, ?, GETUTCDATE(), GETUTCDATE())",
                        (a_id, q_id, ans_text),
                    )
                    self.questions[q_text]["answers"].append({"id": a_id, "text": ans_text})
                    self.all_answer_ids.append(a_id)
                    self.answer_map[a_id] = f"[{q_text}] {ans_text}"
                    inserted_answers += 1

        if inserted_questions or inserted_answers:
            self.db.commit()
            logger.info(
                "Seeded %d new questions and %d new answers (kept permanently).",
                inserted_questions,
                inserted_answers,
            )
        else:
            logger.info("All %d quiz questions and answers already exist in the database.", len(QUIZ_DATA))

    def get_answer_text(self, answer_id: str) -> str:
        return self.answer_map.get(answer_id, f"Unknown({answer_id})")

    def clear_user_data(self):
        """Clear only the test user's temporary answers and generated builds."""
        self.db.execute("DELETE FROM UserAnswers WHERE UserId = ?", (self.user_id,))
        self.db.execute("DELETE FROM Builds WHERE UserId = ? AND Status = 'GENERATED'", (self.user_id,))
        self.db.commit()

    def insert_answers(self, answer_ids: List[str]):
        if not answer_ids:
            return
        values = [(str(uuid.uuid4()), self.user_id, a_id) for a_id in answer_ids]
        self.db.cursor.executemany(
            "INSERT INTO UserAnswers (Id, UserId, UserPreferenceAnswerId, DatabaseEntryAt, LastEditedAt) "
            "VALUES (?, ?, ?, GETUTCDATE(), GETUTCDATE())",
            values,
        )
        self.db.commit()

    def trigger_generation(self) -> bool:
        try:
            response = requests.post(f"{self.api_url}/Builds/generate", headers=self.headers, verify=False)
            if response.status_code == 200:
                return True
            logger.warning("API Call Failed: %s - %s", response.status_code, response.text)
            return False
        except requests.RequestException as exc:
            logger.error("API Connection Error: %s", exc)
            return False

    def get_generated_results(self) -> List[Dict]:
        results = []
        self.db.execute(
            "SELECT Id, Name, Description, Status, DatabaseEntryAt "
            "FROM Builds "
            "WHERE UserId = ? AND Status = 'GENERATED' "
            "ORDER BY DatabaseEntryAt DESC",
            (self.user_id,),
        )
        builds = self.db.fetchall()

        for build in builds:
            build_id = str(build.Id)
            self.db.execute(
                "SELECT c.Id, c.Name, c.Type, "
                "  (SELECT TOP 1 Price FROM ComponentPrices cp "
                "   WHERE cp.ComponentId = c.Id ORDER BY cp.FetchedAt DESC) AS Price "
                "FROM BuildComponents bc "
                "JOIN Components c ON bc.ComponentId = c.Id "
                "WHERE bc.BuildId = ?",
                (build_id,),
            )
            components = self.db.fetchall()

            comp_list = []
            total_price = 0.0
            for comp in components:
                price = float(comp.Price) if comp.Price else 0.0
                comp_list.append(f"{comp.Name} ({price:.2f})")
                total_price += price

            results.append(
                {
                    "BuildId": build_id,
                    "BuildName": build.Name,
                    "Description": build.Description or "",
                    "TotalPrice": total_price,
                    "ComponentCount": len(components),
                    "Components": "; ".join(comp_list),
                }
            )
        return results

    def generate_random_scenario(self, mode: str) -> List[str]:
        selected_answers: List[str] = []

        def get_answers(q_text: str):
            return self.questions.get(q_text, {}).get("answers", [])

        def pick_random(answers, min_k=1, max_k=1):
            if not answers:
                return []
            k = random.randint(min_k, min(max_k, len(answers)))
            return [a["id"] for a in random.sample(answers, k)]

        def pick_for_question(q_text: str, min_k: int, max_k: int):
            answers = get_answers(q_text)
            if q_text in SINGLE_SELECT_QUESTIONS:
                return pick_random(answers, 1, 1)
            return pick_random(answers, min_k, max_k)

        active_questions = [q for q in QUIZ_DATA.keys() if q in self.questions]
        mandatory = [q for q in active_questions if q in MANDATORY_QUESTIONS]
        optional = [q for q in active_questions if q not in MANDATORY_QUESTIONS]

        if mode == "min":
            for q in mandatory:
                selected_answers.extend(pick_for_question(q, 1, 1))
        elif mode == "all":
            for q in active_questions:
                answers = get_answers(q)
                if q in SINGLE_SELECT_QUESTIONS:
                    selected_answers.extend(pick_random(answers, 1, 1))
                else:
                    selected_answers.extend([a["id"] for a in answers])
        elif mode == "single":
            for q in mandatory:
                selected_answers.extend(pick_for_question(q, 1, 1))
            for q in optional:
                if random.random() > 0.5:
                    selected_answers.extend(pick_for_question(q, 1, 1))
        elif mode == "small":
            for q in mandatory:
                selected_answers.extend(pick_for_question(q, 1, 3))
            optional_pool = [a["id"] for q in optional for a in get_answers(q)]
            if optional_pool:
                count = random.randint(0, 3)
                selected_answers.extend(random.sample(optional_pool, min(count, len(optional_pool))))
        elif mode == "random":
            for q in mandatory:
                ans = get_answers(q)
                selected_answers.extend(pick_for_question(q, 1, len(ans)))
            for q in optional:
                if random.random() > 0.5:
                    ans = get_answers(q)
                    selected_answers.extend(pick_for_question(q, 1, len(ans)))
        elif mode == "large":
            for q in mandatory:
                ans = get_answers(q)
                selected_answers.extend(pick_for_question(q, 1, len(ans)))
            for q in optional:
                if random.random() > 0.1:
                    ans = get_answers(q)
                    selected_answers.extend(pick_for_question(q, max(1, len(ans) - 1), len(ans)))

        return list(set(selected_answers))

    def _get_answer_id(self, question_key: str, answer_key: str) -> str:
        """Resolve a (question_key, answer_key) pair to its database UUID."""
        for ans in self.questions.get(question_key, {}).get("answers", []):
            if ans["text"].strip().lower() == answer_key.strip().lower():
                return ans["id"]
        raise KeyError(f"Answer '{answer_key}' not found under question '{question_key}'.")

    def generate_matrix_scenarios(self) -> List[Tuple[str, str, List[str]]]:
        """
        Build a deterministic 155-case test matrix covering:
        1. All 6 single usages x 4 workloads x 5 budgets (120 cases)
        2. Every priority individually x 5 budgets (25 cases)
        3. All priorities combined x 5 budgets (5 cases)
        4. All usages + all priorities stress test x 5 budgets (5 cases)
        """
        scenarios: List[Tuple[str, str, List[str]]] = []
        usages = QUIZ_DATA["quiz_q_01_usage"]
        workloads = QUIZ_DATA["quiz_q_02_workload"]
        priorities = QUIZ_DATA["quiz_q_03_priority"]
        budgets = QUIZ_DATA["quiz_q_04_budget"]

        # 1. Every usage x workload x budget (no priority)
        for usage in usages:
            for workload in workloads:
                for budget in budgets:
                    ids = [
                        self._get_answer_id("quiz_q_01_usage", usage),
                        self._get_answer_id("quiz_q_02_workload", workload),
                        self._get_answer_id("quiz_q_04_budget", budget),
                    ]
                    scenarios.append((f"matrix_core:{usage}|{workload}", budget, ids))

        # 2. Every priority individually x every budget
        for priority in priorities:
            for budget in budgets:
                ids = [
                    self._get_answer_id("quiz_q_01_usage", "usage_gaming"),
                    self._get_answer_id("quiz_q_02_workload", "workload_moderate"),
                    self._get_answer_id("quiz_q_03_priority", priority),
                    self._get_answer_id("quiz_q_04_budget", budget),
                ]
                scenarios.append((f"matrix_priority:{priority}", budget, ids))

        # 3. All priorities combined x every budget
        for budget in budgets:
            ids = [
                self._get_answer_id("quiz_q_01_usage", "usage_3d_engineering"),
                self._get_answer_id("quiz_q_02_workload", "workload_heavy"),
                self._get_answer_id("quiz_q_04_budget", budget),
            ] + [self._get_answer_id("quiz_q_03_priority", p) for p in priorities]
            scenarios.append(("matrix_all_priorities", budget, ids))

        # 4. Full stress test: all usages + all priorities x every budget
        for budget in budgets:
            ids = (
                [self._get_answer_id("quiz_q_01_usage", u) for u in usages]
                + [self._get_answer_id("quiz_q_02_workload", "workload_pro")]
                + [self._get_answer_id("quiz_q_03_priority", p) for p in priorities]
                + [self._get_answer_id("quiz_q_04_budget", budget)]
            )
            scenarios.append(("matrix_stress_all", budget, ids))

        return scenarios

    def generate_exhaustive_scenarios(self, max_cases: int = 0) -> List[Tuple[str, str, List[str]]]:
        """
        Generate the full Cartesian product of all 40,320 valid quiz combinations.
        If max_cases > 0, stops after collecting that many scenarios.
        """
        usages = QUIZ_DATA["quiz_q_01_usage"]
        workloads = QUIZ_DATA["quiz_q_02_workload"]
        priorities = QUIZ_DATA["quiz_q_03_priority"]
        budgets = QUIZ_DATA["quiz_q_04_budget"]

        usage_subsets = [
            list(comb)
            for r in range(1, len(usages) + 1)
            for comb in itertools.combinations(usages, r)
        ]
        priority_subsets = [
            list(comb)
            for r in range(0, len(priorities) + 1)
            for comb in itertools.combinations(priorities, r)
        ]

        scenarios: List[Tuple[str, str, List[str]]] = []
        for budget in budgets:
            budget_id = self._get_answer_id("quiz_q_04_budget", budget)
            for workload in workloads:
                workload_id = self._get_answer_id("quiz_q_02_workload", workload)
                for u_subset in usage_subsets:
                    u_ids = [self._get_answer_id("quiz_q_01_usage", u) for u in u_subset]
                    for p_subset in priority_subsets:
                        p_ids = [self._get_answer_id("quiz_q_03_priority", p) for p in p_subset]
                        label = f"exhaustive:{workload}|u={len(u_subset)}|p={len(p_subset)}"
                        scenarios.append((label, budget, u_ids + [workload_id] + p_ids + [budget_id]))
                        if max_cases > 0 and len(scenarios) >= max_cases:
                            return scenarios

        return scenarios

    def _extract_budget_key(self, answer_ids: List[str]) -> str:
        """Find the selected budget key from a list of answer UUIDs."""
        for aid in answer_ids:
            mapped = self.answer_map.get(aid, "")
            if mapped.startswith("[quiz_q_04_budget]"):
                return mapped.split("]", 1)[1].strip()
        return "unknown"

    def run_tests(
        self,
        test_mode: str,
        iterations: int,
        output_csv: str,
        max_cases: int = 0,
    ):
        if test_mode == "matrix":
            scenarios = self.generate_matrix_scenarios()
        elif test_mode == "exhaustive":
            scenarios = self.generate_exhaustive_scenarios(max_cases=max_cases)
        else:
            modes = ["min", "single", "small", "random", "large"]
            picked_modes = ["all"] + [random.choice(modes) for _ in range(max(0, iterations - 1))]
            scenarios = []
            for mode in picked_modes:
                ans_ids = self.generate_random_scenario(mode)
                scenarios.append((f"random:{mode}", self._extract_budget_key(ans_ids), ans_ids))

        logger.info("Starting build generation tests (%s mode, %d cases)...", test_mode, len(scenarios))

        success_count = 0
        tier_order_ok_count = 0
        total_builds = 0
        valid_json_builds = 0
        within_budget_builds = 0
        ten_component_builds = 0
        stats_by_budget: Dict[str, Dict[str, int]] = {}

        with open(output_csv, "w", newline="", encoding="utf-8") as csvfile:
            fieldnames = [
                "ScenarioMode",
                "BudgetKey",
                "TargetMinPln",
                "TargetMaxPln",
                "Success",
                "BuildCount",
                "Tier",
                "TotalPrice",
                "DescPricePln",
                "ValidJson",
                "WithinBudget",
                "TierOrderOk",
                "ComponentCount",
                "BuildName",
                "Description",
                "Components",
                "SelectedAnswerCount",
                "SelectedAnswers",
            ]
            writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
            writer.writeheader()

            for scenario_label, budget_key, answer_ids in tqdm(
                scenarios, total=len(scenarios), desc="Testing builds"
            ):
                target_min, target_max = BUDGET_BOUNDS_PLN.get(budget_key, (0.0, 0.0))
                budget_stat = stats_by_budget.setdefault(
                    budget_key, {"total": 0, "passed": 0, "tier_ok": 0}
                )
                budget_stat["total"] += 1

                self.clear_user_data()
                self.insert_answers(answer_ids)

                success = self.trigger_generation()
                results = self.get_generated_results()
                selected_answers_str = "; ".join(self.get_answer_text(aid) for aid in answer_ids)

                if not success or not results:
                    writer.writerow(
                        {
                            "ScenarioMode": scenario_label,
                            "BudgetKey": budget_key,
                            "TargetMinPln": target_min,
                            "TargetMaxPln": target_max,
                            "Success": success,
                            "BuildCount": len(results),
                            "Tier": "N/A",
                            "TotalPrice": 0,
                            "DescPricePln": 0,
                            "ValidJson": False,
                            "WithinBudget": False,
                            "TierOrderOk": False,
                            "ComponentCount": 0,
                            "BuildName": "N/A",
                            "Description": "",
                            "Components": "",
                            "SelectedAnswerCount": len(answer_ids),
                            "SelectedAnswers": selected_answers_str,
                        }
                    )
                    csvfile.flush()
                    continue

                success_count += 1
                budget_stat["passed"] += 1

                # Parse JSON descriptions and verify tier price ordering
                parsed_rows = []
                prices_by_tier: Dict[str, float] = {}
                for res in results:
                    tier = "unknown"
                    desc_price = 0.0
                    valid_json = False
                    try:
                        parsed = json.loads(res["Description"])
                        if isinstance(parsed, dict) and parsed.get("v") == 1:
                            tier = str(parsed.get("tier", "unknown")).lower()
                            desc_price = float(parsed.get("pricePln", 0.0))
                            valid_json = desc_price > 0
                    except (ValueError, TypeError):
                        pass

                    prices_by_tier[tier] = res["TotalPrice"]
                    parsed_rows.append((res, tier, desc_price, valid_json))

                tier_order_ok = (
                    len(results) == 3
                    and "budget" in prices_by_tier
                    and "balanced" in prices_by_tier
                    and "performance" in prices_by_tier
                    and prices_by_tier["budget"] <= prices_by_tier["balanced"] <= prices_by_tier["performance"]
                )
                if tier_order_ok:
                    tier_order_ok_count += 1
                    budget_stat["tier_ok"] += 1

                # Allow +/- 15% tolerance on total build price relative to selected budget bounds
                tol_min = target_min * 0.85
                tol_max = target_max * 1.15

                for res, tier, desc_price, valid_json in parsed_rows:
                    total_builds += 1
                    if valid_json:
                        valid_json_builds += 1
                    if res["ComponentCount"] == 10:
                        ten_component_builds += 1
                    within_budget = (
                        target_max > 0 and tol_min <= res["TotalPrice"] <= tol_max
                    )
                    if within_budget:
                        within_budget_builds += 1

                    writer.writerow(
                        {
                            "ScenarioMode": scenario_label,
                            "BudgetKey": budget_key,
                            "TargetMinPln": target_min,
                            "TargetMaxPln": target_max,
                            "Success": success,
                            "BuildCount": len(results),
                            "Tier": tier,
                            "TotalPrice": round(res["TotalPrice"], 2),
                            "DescPricePln": round(desc_price, 2),
                            "ValidJson": valid_json,
                            "WithinBudget": within_budget,
                            "TierOrderOk": tier_order_ok,
                            "ComponentCount": res["ComponentCount"],
                            "BuildName": res["BuildName"],
                            "Description": res["Description"],
                            "Components": res["Components"],
                            "SelectedAnswerCount": len(answer_ids),
                            "SelectedAnswers": selected_answers_str,
                        }
                    )
                csvfile.flush()

        self.clear_user_data()
        logger.info("========== TEST SUMMARY (%s) ==========", test_mode)
        logger.info("API success rate      : %d/%d", success_count, len(scenarios))
        logger.info("Tier price order OK   : %d/%d succeeded runs", tier_order_ok_count, success_count)
        logger.info("Valid JSON & price > 0: %d/%d builds", valid_json_builds, total_builds)
        logger.info("10 components present : %d/%d builds", ten_component_builds, total_builds)
        logger.info("Within +/-15%% budget  : %d/%d builds", within_budget_builds, total_builds)
        for b_key, st in sorted(stats_by_budget.items()):
            logger.info(
                "  %-22s: %d/%d succeeded | %d/%d tier-ordered",
                b_key,
                st["passed"],
                st["total"],
                st["tier_ok"],
                st["passed"],
            )
        logger.info("Results saved to %s.", output_csv)

def main() -> int:
    parser = argparse.ArgumentParser(
        description="Permanently seed KAZABUILD quiz questions and test build generation."
    )
    parser.add_argument("--connection-string", required=True, help="SQL Server connection string (without Driver=)")
    parser.add_argument("--odbc-driver", default="ODBC Driver 17 for SQL Server", help="ODBC driver name")
    parser.add_argument("--seed-only", action="store_true", help="Only seed quiz questions/answers without running API tests")
    parser.add_argument(
        "--reset-quiz",
        action="store_true",
        help="Delete existing quiz questions, answers, and user answers before seeding the redesigned quiz",
    )
    parser.add_argument(
        "--test-mode",
        choices=["matrix", "exhaustive", "random"],
        default="matrix",
        help="Test mode: 'matrix' (155 deterministic cases), 'exhaustive' (up to 40,320 cases), or 'random'",
    )
    parser.add_argument("--api-url", help="Base URL of the API (e.g., http://localhost:5000)")
    parser.add_argument("--auth-token", help="Bearer JWT token for a valid user")
    parser.add_argument("--user-id", help="UUID of the user the token belongs to")
    parser.add_argument("--iterations", type=int, default=30, help="Number of iterations in 'random' mode (default: 30)")
    parser.add_argument("--max-cases", type=int, default=0, help="Optional case cap for 'exhaustive' mode (0 = all 40,320)")
    parser.add_argument("--output", default="build_generation_test_results.csv", help="Output CSV file")
    args = parser.parse_args()

    if not args.seed_only and not (args.api_url and args.auth_token and args.user_id):
        parser.error("--api-url, --auth-token, and --user-id are required unless --seed-only is specified.")

    db = DatabaseConnection(args.connection_string, args.odbc_driver)
    try:
        db.connect()
        runner = QuizSeederAndTester(
            db,
            api_url=args.api_url or "",
            auth_token=args.auth_token or "",
            user_id=args.user_id or "",
        )
        if args.reset_quiz:
            runner.reset_quiz()
        runner.load_and_seed_quiz()

        if not args.seed_only:
            runner.run_tests(
                test_mode=args.test_mode,
                iterations=args.iterations,
                output_csv=args.output,
                max_cases=args.max_cases,
            )
        return 0
    except Exception as exc:
        logger.error("Execution failed: %s", exc, exc_info=True)
        return 1
    finally:
        db.disconnect()


if __name__ == "__main__":
    sys.exit(main())