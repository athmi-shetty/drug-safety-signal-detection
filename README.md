# Drug Safety Signal Detection: Ibuprofen

I wanted to find out which side effects are reported more often with ibuprofen than with other medicines. I used public FDA reports and compared the two groups.

## Question
Which reactions show up unusually often in ibuprofen reports, compared with reports for other medicines?

## Data
- Source: FDA FAERS (adverse event reports), taken from the openFDA API.
- 10,000 ibuprofen reports, and 10,000 reports for other medicines. I call these the baseline.
- This is only a sample, not all the FDA data.

## What I did
1. Collected the reports with Python (`fetch_ibuprofen_data.py`, `fetch_baseline_data.py`).
2. Cleaned them with pandas (`clean_ibuprofen_data.py`, `clean_baseline_data.py`): one reaction per row, lowercase, duplicates removed.
3. Loaded both tables into MySQL (`sql/load_ibuprofen.sql`, `sql/load_basline.sql`).
4. Analysed them with SQL (`sql/analysis_ibuprofen.sql`, `sql/analysis_baseline.sql`, `sql/analysis_prr.sql`).
5. Made a chart with matplotlib (`make_chart.py`).

## Method
I used the PRR (Proportional Reporting Ratio).

PRR = number of ibuprofen reports with a reaction / number of baseline reports with the same reaction

Both groups have 10,000 reports, so I could divide the counts directly. A PRR of 1 means the reaction is as common as normal. A PRR of 2 means it is twice as common.

I flagged a reaction if:
- the PRR is 2 or more, and
- it has at least 20 ibuprofen reports (so a tiny count doesn't give a fake signal).

I chose 20 myself. At 50, some sensible reactions like erosive oesophagitis dropped out, and at 10 there were too many flags.

## Results
- 222 reactions were flagged.
- The top ones are stomach and gut problems (erosive oesophagitis, duodenal ulcer haemorrhage) and kidney problems (acute kidney injury, chronic kidney disease). These match known risks of painkillers like ibuprofen.
- Example: acute kidney injury had 153 ibuprofen reports and 4 baseline reports, so its PRR is 38.25.

![Top 10 flagged reactions](charts/top_flagged_reactions.png)

The chart shows the 10 reactions with the highest PRR. The dashed line is PRR = 2. The full list of 222 is in `data/processed/all_flagged_reactions.csv`.

## Limitations
- It is a sample of 10,000 reports, mostly from one time period.
- Many baseline counts are very small (1 to 5), so a few extra reports would change the PRR a lot.
- A flag does not prove that ibuprofen causes the reaction. It is only a reason to look closer.
- Pain and joint pain are probably flagged because people take ibuprofen for pain.
- "Product use issue", "intentional product use issue" and "completed suicide" describe misuse or overdose, not normal side effects.
- I used an inner join, so reactions that appear only in ibuprofen are left out.

## How to run
1. Put your own FDA API key in the two fetch scripts (they show `YOUR_API_KEY_HERE`).
2. Run the fetch scripts, then the clean scripts.
3. Run the load SQL files in MySQL, then the analysis SQL files.
4. Run `python make_chart.py` to make the chart.

Tools: Python, pandas, MySQL, SQL, matplotlib.