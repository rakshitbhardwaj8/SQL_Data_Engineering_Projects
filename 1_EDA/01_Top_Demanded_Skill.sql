/*
Question: What are the top 10 demanded skills in the job postings?
-Identify the top 10 demanded skills for data engineers
Focus on remote job postings
*/
select
    sd.skills as Skills,
    count(jpf.*) as Demand_Count
from
    job_postings_fact jpf
inner join
    skills_job_dim sjd
    on jpf.job_id = sjd.job_id
inner join
    skills_dim sd
    on sjd.skill_id = sd.skill_id
where
    jpf.job_title_short = 'Data Engineer'
    and jpf.job_work_from_home = TRUE
group by
    sd.skills
order by
    Demand_Count desc
limit 10;
/*
┌────────────┬──────────────┐
│   Skills   │ Demand_Count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
  10 rows         2 columns
*/