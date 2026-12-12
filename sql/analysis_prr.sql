-- Flagged signals: PRR >= 2 and at least 10 ibuprofen reports
-- (minimum reports so that tiny counts don't create false alarms)
select i.reactions,
       i.total_reaction as ibuprofen_count,
       b.total_reaction as baseline_count,
       round(i.total_reaction / b.total_reaction, 2) as prr
from (select reactions, count(*) as total_reaction
      from faers_project.ibuprofen_faers_clean
      group by reactions) as i
join (select reactions, count(*) as total_reaction
      from faers_project.baseline_faers_clean
      group by reactions) as b
  on i.reactions = b.reactions
where i.total_reaction >= 20
  and i.total_reaction / b.total_reaction >= 2
order by prr desc ;