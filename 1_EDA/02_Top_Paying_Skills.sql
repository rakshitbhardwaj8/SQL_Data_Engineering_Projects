/*
What are the highest paying skills for Data Engineers?
-Calculate the median salary for each skill required in data engineer ppsition.
-Focus on remote positions with specified salaries
-Include skill frequency to identify both salary & demand
Why? Identify which skills commands the highest compensation while also showinh
how common those skills are, provining a more complete picture for skill development priority. 
*/
select
    sd.skills as Skills,
   round( median(jpf.salary_year_avg),0) as Median_Salary,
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
Having count(jpf.*) > 100
order by
     Median_Salary desc
limit 25;
/*
Key Insights

-Rust had the highest median salary at **$210K**, but relatively low demand with only **232 job postings**, indicating a high-paying but niche skill.

-Airflow** showed the strongest overall market opportunity, with a **$150K median salary** and the highest demand at **9,996 job postings**.

-Terraform stood out as one of the best combinations of salary and demand, offering a **$184K median salary** across **3,248 postings**.

-Kubernetes also demonstrated strong market demand with **4,202 postings** while maintaining a high median salary of **$150.5K**.

-Golang offered a strong balance between specialization and earning potential, with a **$184K median salary** and **912 job postings**.

-Cloud and infrastructure-related technologies such as **Terraform, Kubernetes, Airflow, and Ansible** consistently appeared among high-paying skills.

-Backend and API technologies including **GraphQL, MongoDB, FastAPI, Django, Redis, and TypeScript** were also associated with strong salary levels.

-The analysis shows that **higher demand does not necessarily result in higher salaries**; specialized skills can command premium salaries despite fewer job opportunities.

-Skills such as Airflow, Kubernetes, and Terraform** provide a stronger balance between salary potential and job availability than many niche technologies.

-Overall, the results highlight growing opportunities in **Data Engineering, Cloud Engineering, DevOps, and Platform Engineering** roles.

-Salary figures represent the median salaries of jobs mentioning each skill and should be interpreted as **correlation rather than evidence that a specific skill directly causes higher compensation**.


┌────────────┬───────────────┬──────────────┐
│   Skills   │ Median_Salary │ Demand_Count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ golang     │      184000.0 │          912 │
│ terraform  │      184000.0 │         3248 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ zoom       │      168438.0 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ bitbucket  │      155000.0 │          478 │
│ django     │      155000.0 │          265 │
│ crystal    │      154224.0 │          129 │
│ c          │      151500.0 │          444 │
│ atlassian  │      151500.0 │          249 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ css        │      150000.0 │          262 │
│ airflow    │      150000.0 │         9996 │
│ ruby       │      150000.0 │          736 │
│ node       │      150000.0 │          179 │
│ redis      │      149000.0 │          605 │
│ vmware     │      148798.0 │          136 │
│ ansible    │      148798.0 │          475 │
│ jupyter    │      147500.0 │          400 │
└────────────┴───────────────┴──────────────┘
  25 rows                         3 columns
*/
