use churn;
SELECT * FROM linkedin;
alter table linkedin_job_postings_2024_2025_500k rename to linkedin ;

select job_id,count(*) as total_posts from linkedin
group by job_id
having total_posts >1;

select count(*)as count from linkedin
where job_id is null 
or job_title is null
or company_name is null
or industry is null
or location is null or salary_min is null or salary_max is null or posted_date is null or seniority_level is null or
employment_type is null or remote_type is null or skills_required is null or experience_required is null ;
-- dtpyes
describe linkedin;
select 
    *,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'churn'
  AND TABLE_NAME = 'linkedin';
  
  select distinct (job_title) as job_title,count(*) as total_posts
  from linkedin
  group by job_title
  order by total_posts desc;
  
  SELECT * FROM linkedin;
  
  alter table linkedin add column year int;
  alter table linkedin add column month int;
  alter table linkedin add column month_name varchar(30);
   alter table linkedin add column day int;
  
  set sql_safe_updates=0;
  update linkedin set  year=year(posted_date);

update linkedin set month= month(posted_date);

update linkedin set month_name= monthname(posted_date);
update linkedin set day= day(posted_date);

-- queries
select distinct industry,month,count(*) total_posts
from linkedin
group by industry,month 
order by month asc;

select  industry,min(salary_min),max(salary_max) from linkedin
group by industry;

-- year wise posts from company

SELECT 
    company_name,
    SUM(CASE WHEN year = 2024 THEN 1 ELSE 0 END) AS posts_2024,
    SUM(CASE WHEN year = 2025 THEN 1 ELSE 0 END) AS posts_2025
FROM linkedin
WHERE year IN (2024, 2025)
GROUP BY company_name;

select * from linkedin;

ALTER TABLE linkedin
ADD city VARCHAR(100),
ADD country VARCHAR(100);

update linkedin set
       city = SUBSTRING_INDEX(location, ',', 1),
    country = TRIM(SUBSTRING_INDEX(location, ',', -1)) ;
    
-- city wise and country wise posts year wise
SELECT 
    city,country,
    SUM(CASE WHEN year = 2024 THEN 1 ELSE 0 END) AS posts_2024,
    SUM(CASE WHEN year = 2025 THEN 1 ELSE 0 END) AS posts_2025
FROM linkedin
WHERE year IN (2024, 2025)
GROUP BY city,country;

-- seniority level posts
select seniority_level,count(*) total_posts, 
   sum(case when year=2024 then 1 else 0 end) as posts_2024,
   sum(case when year=2025 then 1 else 0 end) as posts_2025
from linkedin
group by seniority_level;

select * from linkedin;

select employment_type,count(*) total_posts ,
    sum(case when year=2024 then 1 else 0 end) as posts_2024,
    sum(case when year=2025 then 1 else 0 end) as posts_2025
from linkedin
group by employment_type;

select remote_type,count(*) total_posts,
     sum(case when year=2024 then 1 else 0 end) as posts_2024,
	sum(case when year=2025 then 1 else 0 end) as posts_2025
    from linkedin
    group by remote_type;
    
    select distinct industry,skills_required,count(*) from linkedin
    group by industry,skills_required;
    
    SELECT skills_required, COUNT(*) AS demand
 FROM linkedin
GROUP BY skills_required
ORDER BY demand DESC
limit 10;

select company_name,experience_required,count(*) total_posts,job_title from linkedin
group by company_name,experience_required,job_title
order by total_posts desc
limit 15;


