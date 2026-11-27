# Job Market Analysis

Analysis of **742 data science job postings** in the United States using **SQL** and **Power BI**.
The project answers 10 business questions about where the jobs are, which industries and companies hire the most,
how much each role pays, which skills are needed, and how education changes the salary.

## Dashboard

**Page 1: Where the Jobs Are**

![Dashboard page 1](dashboard_page1_where_the_jobs_are.png)

**Page 2: Roles, Skills and Education**

![Dashboard page 2](dashboard_page2_roles_skills_education.png)

## Key Findings

- **Location:** California has the most jobs (152 of 742). California, Massachusetts and New York have 44% of all jobs.
- **Pay by state:** California pays the most among the big states ($123.5K on average). Nebraska is the lowest ($54.3K).
- **Industries:** Biotech and Pharmaceuticals is first with 112 jobs. Biotech and Health Care together have 161 jobs.
- **Job titles:** Data scientist is 42% of all jobs (313). Analyst has 101 jobs.
- **Pay by job title:** Data scientists earn $118.3K on average. Analysts earn $66.1K.
- **Skills:** SQL and Excel are the top skills for analyst jobs. Python is needed in 77% of data scientist jobs.
- **Education:** PhD jobs pay $116.0K, Master jobs $105.6K, and jobs that do not mention a degree $94.7K.

Salary unit: K = 1000 US dollars per year.

## Data

- Source: MySQL table `Market` in database `project_job_market_analysis` (742 rows, 42 columns).
- The value `-1` means "information not available". It was handled before the analysis:
  Competitors was not used (62% missing), Rating, Founded and Company Age were kept as empty cells,
  and missing Industry, Sector and Headquarters were written as "Unknown".
- Clean file for the dashboard: `market_analysis_clean.csv` (742 rows, 36 columns).

## Tools

- MySQL and MySQL Workbench (analysis)
- Power BI (dashboard)
- Excel (file check)

## Files

| File | What it is |
|---|---|
| `PRDA-04_Job_Market_Analysis_Report.pdf` | Insights report with findings and suggestions |
| `PRDA-04_Job_Market_Analysis.pptx` | Presentation (11 slides) |
| `dashboard.pbix` | Power BI dashboard (2 pages, 8 charts) |
| `PRDA-04_job_market_queries.sql` | All SQL queries for the 10 questions |
| `market_analysis_clean.csv` | Clean data used in the dashboard (742 rows) |
| `dashboard_page1_*.png`, `dashboard_page2_*.png` | Dashboard pictures shown above |

## Suggestions

- **For companies:** Pay close to $118K for data scientist roles (more in California). Ask for SQL and Python in data roles, and SQL, Excel and Tableau for analysts. Half of the postings do not mention a degree, so asking for skills and experience widens the talent pool.
- **For job seekers:** Learn SQL first. For analyst jobs, build Excel, SQL and Tableau or Power BI skills. Add Python and machine learning to move to higher paid roles.

## Limitations

- Some states, companies and job titles have very few jobs, so their averages are not reliable.
- Salary values are estimates in the original data.
- The Degree column only shows if a Master or PhD credit is mentioned in the posting.

## Author

Akash Dinkar Vaishnav
