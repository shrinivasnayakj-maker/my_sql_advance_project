/*Find common skills between Data Analyst and Data Scientist jobs*/
SELECT s.skills
FROM skills_dim s
JOIN skills_job_dim sj ON s.skill_id = sj.skill_id
JOIN job_postings_fact j ON sj.job_id = j.job_id
WHERE j.job_title_short = 'Data Analyst'

INTERSECT

SELECT s.skills
FROM skills_dim s
JOIN skills_job_dim sj ON s.skill_id = sj.skill_id
JOIN job_postings_fact j ON sj.job_id = j.job_id
WHERE j.job_title_short = 'Data Scientist'

ORDER BY skills;
/*
Business insight: This identifies the technical skills 
shared by both roles. These common skills may be useful 
for someone who wants to keep career options open between 
data analysis and data science.
*/


/*Find skills required for Data Analyst jobs but not Data Scientist jobs*/

SELECT s.skills
FROM skills_dim s
JOIN skills_job_dim sj ON s.skill_id = sj.skill_id
JOIN job_postings_fact j ON sj.job_id = j.job_id
WHERE j.job_title_short = 'Data Analyst'

EXCEPT

SELECT s.skills
FROM skills_dim s
JOIN skills_job_dim sj ON s.skill_id = sj.skill_id
JOIN job_postings_fact j ON sj.job_id = j.job_id
WHERE j.job_title_short = 'Data Scientist';

/*
Business insight: This helps identify skills that appear in 
Data Analyst postings but not in Data Scientist postings. 
It can help distinguish the skill requirements of the two career paths.
*/


/*Find countries where both Data Analyst and Business Analyst jobs 
are available*/

SELECT job_country
FROM job_postings_fact 
WHERE job_title_short = 'Data Analyst'
INTERSECT
SELECT job_country
FROM job_postings_fact 
WHERE job_title_short = 'Business Analyst';

/*Business insight: This reveals geographical markets 
where both analytical job categories are represented. 
It can help identify countries with a wider range of 
analyst opportunities.*/
