import requests
import pandas as pd
import time

url = "https://api.fda.gov/drug/event.json"

records = []
batch_size = 1000
total_batches = 10   # 10 x 1000 = 10,000 reports total

for i in range(total_batches):
    params = {
        "limit": batch_size,
        "skip": i * batch_size,
        "api_key": "YOUR_API_KEY_HERE"
    }

    response = requests.get(url, params=params)
    data = response.json()

    if "results" not in data:
        print(f"Batch {i+1} failed. FDA response was:")
        print(data)
        break

    for report in data["results"]:
        patient = report.get("patient", {})

        reactions = [r["reactionmeddrapt"] for r in patient.get("reaction", [])]

        records.append({
            "safetyreportid": report.get("safetyreportid"),
            "reactions": ", ".join(reactions),
            "receivedate": report.get("receivedate"),
            "serious": report.get("serious")
        })

    print(f"Batch {i+1} done, total records so far: {len(records)}")
    time.sleep(1)

df = pd.DataFrame(records)
print(df.shape)

df.to_csv("data/raw/baseline_faers_raw.csv", index=False)
print("Saved to CSV successfully!")