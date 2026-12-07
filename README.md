Hospital Recruitment & HR Analytics Using SQL
Project Overview
This project uses SQL to analyse hospital recruitment operations, including candidate sourcing, hospital vacancies, job applications, interviews, placements, and recruitment commissions.

The analysis is organised around 89 numbered business questions, progressing from basic data retrieval to advanced SQL techniques and a management-level recruitment performance report.
Business Objectives
- Explore candidate profiles, qualifications, experience, and sourcing channels.
- Analyse hospital job openings, vacancies, salaries, and application volumes.
- Track application statuses, interviews, and successful placements.
- Evaluate recruitment commissions and payment status.
- Compare recruitment performance across hospitals, job titles, and candidate sources.
- Produce management-oriented KPIs and trends.
Dataset Structure
The requirements document describes six relational tables:
1. hospitals
2. candidates
3. job_openings
4. applications
5. interviews
6. placements
SQL Skills Demonstrated
- SELECT, WHERE, ORDER BY, DISTINCT
- Aggregate functions and GROUP BY
- HAVING and conditional filtering
- INNER JOIN and LEFT JOIN
- Subqueries and EXISTS / NOT EXISTS
- Date functions and monthly / quarterly trends
- Common Table Expressions (CTEs)
- Views
- Window functions: RANK, DENSE_RANK, LAG, ROW_NUMBER
- Business KPIs, conversion rates, and commission analysis
- Data-quality checks, including duplicate-profile investigation
Repository Structure
Hospital-Recruitment-HR-Analytics/
├── README.md
├── sql/
│   └── hospital_recruitment_analysis.sql
├── documentation/
│   └── Hospital_Recruitment_SQL_Requirements.pdf
└── screenshots/
    └── query_results/
How to Run
1. Install MySQL 8.0 or a compatible MySQL environment.
2. Create the database named hospital_recruitment.
3. Import or create the six required tables and load the corresponding dataset.
4. Open sql/hospital_recruitment_analysis.sql in MySQL Workbench or another SQL client.
5. Execute the queries in order. Some later queries create views that are used by subsequent queries.
Important: The SQL file in this repository contains the analysis queries and starts with USE hospital_recruitment;. It does not include the table-creation statements or source data. You must create/import the six tables before running the analysis. The requirements PDF describes the expected table names and workflow.

Key Analysis Areas
Area	Examples of analysis
Candidate analysis	Experience, qualifications, specialisations, sourcing channels
Vacancy analysis	Open jobs, salary ranges, departments, vacancies
Application analysis	Application status, volume, monthly and quarterly trends
Interview analysis	Interview outcomes and selection conversion
Placement analysis	Placement counts, salary, time-to-hire
Hospital performance	Applications, placements, conversion, commissions
Management reporting	Recruitment KPIs, trends, top hospitals and job titles


Business Value
The queries are designed to help recruitment teams understand hiring pipeline performance, identify high-performing hospitals and candidate sources, monitor commission collections, and spot vacancies that attract applications but do not convert into placements.
Notes
- Monetary values in the requirements are expressed in Indian rupees (INR).
- The SQL uses MySQL-oriented functions and syntax, including DATE_FORMAT, DATEDIFF, GROUP_CONCAT, and window functions.
- Query outputs and business interpretations can be added to the screenshots/query_results/ folder as you execute and validate the analysis.
Author
Nisha KG
