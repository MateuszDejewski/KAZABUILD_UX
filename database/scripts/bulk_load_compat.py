import pyodbc

conn_str = (
    "Driver={ODBC Driver 17 for SQL Server};"
    "Server=localhost,1433;"
    "Database=kazabuild_db;"
    "UID=sa;PWD=YourStrong!Passw0rd123;"
    "Encrypt=No;TrustServerCertificate=Yes;"
)

conn = pyodbc.connect(conn_str, autocommit=True)
cur = conn.cursor()

print("1/4 Preparing database and truncating ComponentCompatibilities...")
cur.execute("ALTER DATABASE [kazabuild_db] SET RECOVERY SIMPLE")
cur.execute("DROP INDEX IF EXISTS [IX_ComponentCompatibilities_ComponentId] ON [ComponentCompatibilities]")
cur.execute("DROP INDEX IF EXISTS [IX_ComponentCompatibilities_CompatibleComponentId] ON [ComponentCompatibilities]")
cur.execute("TRUNCATE TABLE [ComponentCompatibilities]")

print("2/4 Running server-side BULK INSERT from /import/kazabuild_compat_export.csv...")
cur.execute("""
    BULK INSERT [ComponentCompatibilities]
    FROM '/import/kazabuild_compat_export.csv'
    WITH (
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0d0a',
        TABLOCK,
        BATCHSIZE = 50000
    )
""")
print("    BULK INSERT complete.")

print("3/4 Inserting always-compatible pairs (Phase 4)...")
cur.execute("""
    DECLARE @now DATETIME = GETUTCDATE();
    DECLARE @pairs TABLE (t1 NVARCHAR(50), t2 NVARCHAR(50));
    INSERT INTO @pairs VALUES
        ('COOLER', 'MOTHERBOARD'),
        ('GPU', 'MOTHERBOARD'),
        ('POWER_SUPPLY', 'MOTHERBOARD'),
        ('CASE_FAN', 'CASE'),
        ('MONITOR', 'GPU');

    INSERT INTO ComponentCompatibilities WITH (TABLOCK)
        (Id, ComponentId, CompatibleComponentId, DatabaseEntryAt, LastEditedAt, Note)
    SELECT NEWID(), c1.Id, c2.Id, @now, @now, NULL
    FROM @pairs p
    JOIN Components c1 ON c1.Type = p.t1
    JOIN Components c2 ON c2.Type = p.t2;

    INSERT INTO ComponentCompatibilities WITH (TABLOCK)
        (Id, ComponentId, CompatibleComponentId, DatabaseEntryAt, LastEditedAt, Note)
    SELECT NEWID(), c2.Id, c1.Id, @now, @now, NULL
    FROM @pairs p
    JOIN Components c1 ON c1.Type = p.t1
    JOIN Components c2 ON c2.Type = p.t2;
""")
print("    Always-compatible pairs inserted.")

print("4/4 Recreating non-clustered indexes...")
cur.execute("CREATE NONCLUSTERED INDEX [IX_ComponentCompatibilities_ComponentId] ON [ComponentCompatibilities] ([ComponentId])")
cur.execute("CREATE NONCLUSTERED INDEX [IX_ComponentCompatibilities_CompatibleComponentId] ON [ComponentCompatibilities] ([CompatibleComponentId])")

cur.execute("SELECT COUNT_BIG(*) FROM [ComponentCompatibilities]")
print(f"Done! Total compatibility rows: {cur.fetchone()[0]:,}")

cur.close()
conn.close()