select
    jpf.*,
    cd.*
    from job_postings_fact jpf
    inner join company_dim cd
    on jpf.company_id = cd.company_id;