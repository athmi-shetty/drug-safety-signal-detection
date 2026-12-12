-- Query 1:Top 10 most commonly reported reactions in ibuprofen reports
select reactions,count(*) as total_reaction  from faers_project.ibuprofen_faers_clean 
group by reactions  order by total_reaction desc limit 10;


-- Query 2: how many reports are in the ibuprofen table?
-- Each report has several rows (one per reaction), so I count distinct report IDs.
-- Answer: 10,000
select count(distinct safetyreportid) as total_reports
from faers_project.ibuprofen_faers_clean;


-- Query 3: every reaction in ibuprofen reports and how many reports mention it
-- Same as the top 10 query but without limit, so I get the full list.
-- Needed later to compare each reaction with the baseline.
select reactions, count(*) as total_reaction
from faers_project.ibuprofen_faers_clean
group by reactions
order by total_reaction desc;
  
 