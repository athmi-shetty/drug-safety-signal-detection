import pandas as pd

df = pd.read_csv("data/raw/baseline_faers_raw.csv")

df["reactions"] = df["reactions"].str.split(", ")
df = df.explode("reactions")

df["reactions"] = df["reactions"].str.lower()

rows_before = len(df)
df = df.drop_duplicates(subset=["safetyreportid", "reactions"])
print("Duplicate rows removed:", rows_before - len(df))

df["receivedate"] = pd.to_datetime(df["receivedate"], format="%Y%m%d")

serious_mapping = {
    1: "Serious",
    2: "Not Serious"
}
df["serious"] = df["serious"].map(serious_mapping)

print(df.isnull().sum())
print(df.head(10).to_string())

df.to_csv("data/processed/baseline_faers_clean.csv", index=False)
print("Cleaned data saved successfully")