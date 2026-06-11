import sys
import subprocess
import os

# ==========================================
# 0. THE SELF-HEALING BOOTSTRAPPER
# ==========================================
print("--- [System Check] Verifying Libraries ---")
required_libraries = ["pandas", "sqlalchemy", "pyodbc"]

for package in required_libraries:
    try:
        __import__(package)
    except ImportError:
        print(f"-> Package '{package}' is missing. Installing it directly into this workspace...")
        subprocess.check_call([sys.executable, "-m", "pip", "install", package, "--user"])

# Now safely import the verified libraries
import pandas as pd
from sqlalchemy import create_engine

print("--- [System Check] All packages loaded successfully! ---")

# ==========================================
# 1. DATABASE CONFIGURATION
# ==========================================
# Changed from your Windows user name to 'localhost' as shown in your SSMS root node
SERVER_NAME = 'localhost'  
DATABASE_NAME = 'apple_retail_db'       

print(f"Attempting connection to database '{DATABASE_NAME}' on '{SERVER_NAME}'...")

engine = None
# We try both driver configurations directly against localhost
connection_strategies = [
    f"mssql+pyodbc://@{SERVER_NAME}/{DATABASE_NAME}?driver=ODBC+Driver+17+for+SQL+Server&trusted_connection=yes",
    f"mssql+pyodbc://@{SERVER_NAME}/{DATABASE_NAME}?driver=ODBC+Driver+18+for+SQL+Server&trusted_connection=yes&encrypt=no&trustServerCertificate=yes"
]

for conn_str in connection_strategies:
    try:
        temp_engine = create_engine(conn_str)
        with temp_engine.connect() as conn:
            engine = temp_engine
            print("✓ Connected to Microsoft SQL Server successfully!")
            break
    except Exception:
        continue

if engine is None:
    print("❌ Connection failed. Please check if your SQL Server service is paused or stopped.")
    sys.exit()

# ==========================================
# 2. FILE MAPPING
# ==========================================
data_files = {
    'category.csv': 'category',
    'products.csv': 'products',
    'stores.csv': 'stores',
    'sales.csv': 'sales',
    'warranty.csv': 'warranty'
}

# ==========================================
# 3. RUN MIGRATION LOOP
# ==========================================
for csv_file, table_name in data_files.items():
    if os.path.exists(csv_file):
        print(f"\nProcessing file: {csv_file}")
        df = pd.read_csv(csv_file)
        
        # Clean columns to lowercase and remove spaces to prevent SQL syntax bugs
        df.columns = [col.strip().lower() for col in df.columns]
        
        print(f"-> Streaming rows into SQL table: '{table_name}'...")
        df.to_sql(table_name, con=engine, if_exists='replace', index=False)
        print(f"✓ Success! {len(df)} rows loaded.")
    else:
        print(f"⚠️ Warning: Could not find '{csv_file}' in this directory. Skipping.")

print("\n🎉 Process Finished! All available Apple data has been migrated to MSSQL.")