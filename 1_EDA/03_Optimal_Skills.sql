/*
What are the most optimal skills for Data. Engineers-balancing both demand & salary?
-Create a ranking column that combines demand count & median salary to identify the most valuable skills.
-Focus only on remote data Engineer positions with specified annual salaries.
-Why?
*/

select
    sd.skills as Skills,
   round( median(jpf.salary_year_avg),0) as Median_Salary,
    --count(jpf.*) as Demand_Count
    round(ln(count(jpf.*)),1) as Demand_Count,
    round(median(jpf.salary_year_avg)*ln(count(jpf.*))/1000000,2) as optimal_score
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
     and jpf.job_work_from_home = TRUE and
        jpf.salary_year_avg is not null
group by
    sd.skills
Having count(jpf.*) > 100
order by
     optimal_score desc
limit 25;

/*
### Key Insights

* **Terraform ranked #1 overall** with the highest optimal score of **0.97**, combining a strong **$184K median salary** with solid demand.

* **Python achieved the second-highest optimal score (0.95)** and one of the highest demand scores (**7.0**), reinforcing its importance as a core Data Engineering skill.

* **SQL also recorded the maximum demand score of 7.0**, with a **$130K median salary** and an optimal score of **0.91**, highlighting its continued importance across data roles.

* **AWS ranked among the strongest cloud skills**, with a **$137.3K median salary**, **6.7 demand score**, and **0.91 optimal score**.

* **Airflow showed an excellent salary-demand balance**, offering a **$150K median salary** and ranking within the top five skills overall.

* Big-data technologies such as **Spark, Kafka, Databricks, PySpark, and Hadoop** consistently appeared among the top-ranked skills, demonstrating strong demand for distributed data-processing capabilities.

* **Snowflake** ranked highly with an optimal score of **0.82**, indicating strong opportunities in modern cloud data warehousing.

* Among cloud platforms, **AWS ranked highest**, followed by **Azure and GCP**, suggesting AWS currently provides the strongest salary-demand combination within this dataset.

* **Kubernetes had one of the highest median salaries at $150.5K**, although its lower demand score resulted in an overall optimal score of **0.75**.

* The strongest skill combination emerging from the analysis is **Python + SQL + Cloud + Data Orchestration + Distributed Processing**, represented by Python, SQL, AWS, Airflow, Spark, and Kafka.

* Overall, the analysis suggests that professionals combining **core programming and SQL skills with cloud infrastructure and modern data engineering technologies** may have the strongest balance of market demand and earning potential.

┌────────────┬───────────────┬──────────────┬───────────────┐
│   Skills   │ Median_Salary │ Demand_Count │ optimal_score │
│  varchar   │    double     │    double    │    double     │
├────────────┼───────────────┼──────────────┼───────────────┤
│ terraform  │      184000.0 │          5.3 │          0.97 │
│ python     │      135000.0 │          7.0 │          0.95 │
│ aws        │      137320.0 │          6.7 │          0.91 │
│ sql        │      130000.0 │          7.0 │          0.91 │
│ airflow    │      150000.0 │          6.0 │          0.89 │
│ spark      │      140000.0 │          6.2 │          0.87 │
│ snowflake  │      135500.0 │          6.1 │          0.82 │
│ kafka      │      145000.0 │          5.7 │          0.82 │
│ azure      │      128000.0 │          6.2 │          0.79 │
│ java       │      135000.0 │          5.7 │          0.77 │
│ scala      │      137290.0 │          5.5 │          0.76 │
│ git        │      140000.0 │          5.3 │          0.75 │
│ kubernetes │      150500.0 │          5.0 │          0.75 │
│ databricks │      132750.0 │          5.6 │          0.74 │
│ redshift   │      130000.0 │          5.6 │          0.73 │
│ gcp        │      136000.0 │          5.3 │          0.72 │
│ hadoop     │      135000.0 │          5.3 │          0.71 │
│ nosql      │      134415.0 │          5.3 │          0.71 │
│ pyspark    │      140000.0 │          5.0 │           0.7 │
│ mongodb    │      135750.0 │          4.9 │          0.67 │
│ docker     │      135000.0 │          5.0 │          0.67 │
│ go         │      140000.0 │          4.7 │          0.66 │
│ r          │      134775.0 │          4.9 │          0.66 │
│ github     │      135000.0 │          4.8 │          0.65 │
│ bigquery   │      135000.0 │          4.8 │          0.65 │
└────────────┴───────────────┴──────────────┴───────────────┘
  25 rows                                         4 columns

*/