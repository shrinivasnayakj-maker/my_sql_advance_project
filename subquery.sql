/*Find all job postings where the average yearly salary is 
greater than the overall 
average yearly salary across all job postings.*/
SELECT *
FROM public.job_postings_fact
WHERE salary_year_avg > (
    SELECT AVG(salary_year_avg)
    FROM public.job_postings_fact
);

/*
Business insight:
This query identifies job opportunities offering salaries 
above the overall market average in your dataset. 
It can help job seekers focus on relatively higher-paying 
opportunities and help recruiters understand the upper-paying 
segment of the market.
*/


/*Find all job postings that offer the 
highest yearly average salary in the dataset. 
Display the job title, company ID, and yearly average salary.*/
SELECT job_title, company_id, salary_year_avg
FROM job_postings_fact
WHERE salary_year_avg =(
    SELECT MAX(salary_year_avg)
    FROM job_postings_fact
);
/* 
Business insight:
This identifies the highest-paying job opportunities in the dataset.
 It can reveal which job titles and companies offer the highest 
 compensation.
*/


/*Find job postings where the yearly average salary 
is greater than the average yearly salary offered by 
that particular company.*/
SELECT
    j.job_title,
    j.company_id,
    j.salary_year_avg
FROM public.job_postings_fact j
WHERE j.salary_year_avg > (
    SELECT AVG(j2.salary_year_avg)
    FROM public.job_postings_fact j2
    WHERE j2.company_id = j.company_id
);
/* 
Business insight:
This query identifies job postings offering salaries above their
respective company's average. 
It helps reveal comparatively higher-paying positions within 
individual organisations rather than comparing every company 
against one overall average.
*/