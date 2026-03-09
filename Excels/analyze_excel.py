import pandas as pd
import os

files = [
    "Fees Record 2025-26 (4) (2).xlsx",
    "Non Payment 2025-26.xlsx"
]

print("Analyzing Excel Files...")

for file in files:
    try:
        print(f"\n--- File: {file} ---")
        if os.path.exists(file):
            df = pd.read_excel(file)
            print("Columns found:")
            for col in df.columns:
                print(f"- {col}")
            print(f"Total Rows: {len(df)}")
            print("First 2 rows sample:")
            print(df.head(2).to_string())
        else:
            print("File not found.")
    except Exception as e:
        print(f"Error reading {file}: {e}")
