-- ============================================================
-- PRDA-04 Job Market Analysis - SQL queries
-- Database: project_job_market_analysis   Table: Market (742 rows)
-- Salary unit: K = 1000 US dollars per year
-- Author: Akash Dinkar Vaishnav
-- ============================================================

-- 0. Look at the data
SELECT * FROM project_job_market_analysis.Market LIMIT 10;
DESCRIBE project_job_market_analysis.Market;

-- 1. Missing values check (-1 means information not available)
SELECT
    COUNT(*) AS total_rows,
    SUM(Rating = -1) AS rating_missing,
    SUM(Founded = -1) AS founded_missing,
    SUM(Headquarters = '-1') AS headquarters_missing,
    SUM(Size = '-1') AS size_missing,
    SUM(Industry = '-1') AS industry_missing,
    SUM(Sector = '-1') AS sector_missing,
    SUM(Revenue = '-1') AS revenue_missing,
    SUM(Competitors = '-1') AS competitors_missing,
    SUM(Lower_Salary = -1) AS lower_salary_missing,
    SUM(Upper_Salary = -1) AS upper_salary_missing,
    SUM(Avg_SalaryK = -1) AS avg_salary_missing,
    SUM(Age = -1) AS age_missing,
    SUM(Degree = 'na') AS degree_na
FROM project_job_market_analysis.Market;

-- 2. States with the most jobs
SELECT
    Job_Location AS state,
    COUNT(*) AS total_jobs
FROM project_job_market_analysis.Market
GROUP BY Job_Location
ORDER BY total_jobs DESC;

-- 3. Average minimum and maximum salary in different states
SELECT
    Job_Location AS state,
    COUNT(*) AS total_jobs,
    ROUND(AVG(Lower_Salary), 1) AS avg_min_salary_k,
    ROUND(AVG(Upper_Salary), 1) AS avg_max_salary_k
FROM project_job_market_analysis.Market
GROUP BY Job_Location
ORDER BY avg_max_salary_k DESC;

-- 4. Average salary in different states
SELECT
    Job_Location AS state,
    COUNT(*) AS total_jobs,
    ROUND(AVG(Avg_SalaryK), 1) AS avg_salary_k
FROM project_job_market_analysis.Market
GROUP BY Job_Location
ORDER BY avg_salary_k DESC;

-- 5. Top 5 industries with the most data science job postings
SELECT
    Industry,
    COUNT(*) AS total_jobs
FROM project_job_market_analysis.Market
WHERE Industry <> '-1'
GROUP BY Industry
ORDER BY total_jobs DESC
LIMIT 5;

-- 6. Companies with the maximum number of job openings
SELECT
    company_txt AS company,
    COUNT(*) AS job_openings
FROM project_job_market_analysis.Market
GROUP BY company_txt
ORDER BY job_openings DESC   -- most job openings first
LIMIT 10;                    -- show the top 10 companies

-- 7. Job titles with the maximum number of jobs
SELECT
    job_title_sim AS job_title,
    COUNT(*) AS job_openings
FROM project_job_market_analysis.Market
GROUP BY job_title_sim
ORDER BY job_openings DESC;

-- 8. Average salary of the job titles with the most jobs
SELECT
    job_title_sim AS job_title,
    COUNT(*) AS job_openings,
    ROUND(AVG(Avg_SalaryK), 1) AS avg_salary_k
FROM project_job_market_analysis.Market
WHERE job_title_sim <> 'na'          -- remove rows without a clean title
GROUP BY job_title_sim
ORDER BY job_openings DESC;

-- 9. Skills required for each job title (1 = skill required)
SELECT
    job_title_sim AS job_title,
    COUNT(*) AS job_openings,
    SUM(Python) AS python,
    SUM(sql_) AS sql_skill,
    SUM(excel) AS excel,
    SUM(tableau) AS tableau,
    SUM(bi) AS power_bi,
    SUM(spark) AS spark,
    SUM(aws) AS aws,
    SUM(hadoop) AS hadoop,
    SUM(sas) AS sas,
    SUM(keras) AS keras,
    SUM(pytorch) AS pytorch,
    SUM(scikit) AS scikit,
    SUM(tensor) AS tensorflow,
    SUM(flink) AS flink,
    SUM(mongo) AS mongo,
    SUM(google_an) AS google_analytics
FROM project_job_market_analysis.Market
WHERE job_title_sim <> 'na'
GROUP BY job_title_sim
ORDER BY job_openings DESC;

-- 10. Relation between average salary and education (degree)
SELECT
    CASE
        WHEN Degree = 'M'  THEN 'Master'
        WHEN Degree = 'P'  THEN 'PhD'
        ELSE 'Not mentioned'
    END AS education,
    COUNT(*) AS job_openings,
    ROUND(AVG(Avg_SalaryK), 1) AS avg_salary_k
FROM project_job_market_analysis.Market
GROUP BY education
ORDER BY avg_salary_k DESC;

-- 11. Clean data for Tableau / Power BI (export to CSV with "Don't Limit" rows)
SELECT
    ID,
    Job_Title,
    job_title_sim AS Job_Title_Clean,
    seniority_by_title AS Seniority,
    company_txt AS Company,
    Job_Location AS State,
    Location,
    CASE WHEN Headquarters = '-1' THEN 'Unknown' ELSE Headquarters END AS Headquarters,
    Size,
    NULLIF(Founded, -1) AS Founded,
    NULLIF(Age, -1) AS Company_Age,
    Type_of_ownership,
    CASE WHEN Industry = '-1' THEN 'Unknown' ELSE Industry END AS Industry,
    CASE WHEN Sector = '-1' THEN 'Unknown' ELSE Sector END AS Sector,
    Revenue,
    NULLIF(Rating, -1) AS Rating,
    Lower_Salary,
    Upper_Salary,
    Avg_SalaryK,
    CASE WHEN Degree = 'M' THEN 'Master'
         WHEN Degree = 'P' THEN 'PhD'
         ELSE 'Not mentioned' END AS Education,
    Python + 0 AS Python,
    sql_ + 0 AS SQL_Skill,
    excel + 0 AS Excel,
    tableau + 0 AS Tableau,
    bi + 0 AS Power_BI,
    spark + 0 AS Spark,
    aws + 0 AS AWS,
    hadoop + 0 AS Hadoop,
    sas + 0 AS SAS,
    keras + 0 AS Keras,
    pytorch + 0 AS PyTorch,
    scikit + 0 AS Scikit,
    tensor + 0 AS TensorFlow,
    flink + 0 AS Flink,
    mongo + 0 AS Mongo,
    google_an + 0 AS Google_Analytics
FROM project_job_market_analysis.Market;
