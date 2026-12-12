import pandas as pd
import matplotlib.pyplot as plt

df=pd.read_csv("C:/Users/admin/OneDrive/Desktop/drug-safety-signal-detection/data/processed/top_flagged_reactions.csv")
print(df)

df=df.sort_values("prr")

plt.figure(figsize=(10,6))

bars=plt.barh(df["reactions"],df["prr"])

plt.bar_label(bars,fmt="%.1f",padding=3)

plt.axvline(2,linestyle="--", color="red",linewidth=2,label="Flag threshold(PRR=2)")
plt.legend()

plt.xlabel("PRR(ibuprofen share/baseline share)")
plt.title("Top 10 reactions reported more often with ibuprofen than the baseline")

plt.tight_layout()
plt.savefig("charts/top_flagged_reactions.png")
print("chart saved")