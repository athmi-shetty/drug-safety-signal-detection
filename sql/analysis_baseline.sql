-- Query 1:Top 10 most commonly reported reactions in the baseline reports(all drugs,no filter).
   select reactions,count(*) total_reactions from faers_project.baseline_faers_clean
   group by reactions order by total_reactions desc limit 10;


-- Baseline counts for reactions that were in the ibuprofen top 10 but not in the baseline top 10.
-- Needed to calculate PRR = ibuprofen count / baseline count for each one.

-- Baseline reports mentioning pain (ibuprofen: 668)
select count(*) as reaction_count from faers_project.baseline_faers_clean where reactions='pain';

-- Baseline reports mentioning arthralgia (ibuprofen: 381)
select count(*) as reaction_count from faers_project.baseline_faers_clean where reactions='arthralgia';

-- Baseline reports mentioning drug hypersensitivity (ibuprofen: 378)
select count(*) as reaction_count from faers_project.baseline_faers_clean where reactions='drug hypersensitivity';

-- Baseline reports mentioning vomiting (ibuprofen: 370)
select count(*) as reaction_count from faers_project.baseline_faers_clean where reactions='vomiting';


-- Query 2: how many reports are in the baseline table?
-- Each report has several rows (one per reaction), so I count distinct report IDs.
-- Answer: 10,000
select count(distinct safetyreportid) as total_reports
from faers_project.baseline_faers_clean;


-- Query 3: every reaction in baseline reports and how many reports mention it
-- Same as the top 10 query but without limit, so I get the full list.
-- Needed later to compare each reaction with the ibuprofen.
select reactions, count(*) as total_reaction
from faers_project.baseline_faers_clean
group by reactions
order by total_reaction desc;


