
USE hospital_recruitment;


-- Q1. Display all candidate records.
SELECT * FROM candidates;


-- Q2. Display candidate names, qualifications and current cities.
SELECT candidate_name, highest_qualification, city
FROM candidates;


-- Q3. List all hospitals located in Kerala.
SELECT * FROM hospitals
WHERE state = 'Kerala';

-- Q4. Show all open job vacancies.
SELECT * FROM job_openings
WHERE job_status = 'Open';

-- Q5. Find candidates with more than 3 years of experience.
SELECT candidate_id, candidate_name, experience_years, specialisation
FROM candidates
WHERE experience_years > 3
ORDER BY experience_years DESC;

-- Q6. Display jobs with a salary maximum above ₹50,000.
SELECT job_id, job_title, hospital_id, salary_min, salary_max
FROM job_openings
WHERE salary_max > 50000
ORDER BY salary_max DESC;

-- Q7. List candidates registered after 1 January 2026.
SELECT candidate_id, candidate_name, registration_date, source
FROM candidates
WHERE registration_date > DATE '2026-01-01'
ORDER BY registration_date;

-- Q8. Find candidates whose names begin with 'A'.
SELECT candidate_id, candidate_name, city, highest_qualification
FROM candidates
WHERE candidate_name LIKE 'A%'
ORDER BY candidate_name;

-- Q9. Display all applications with status 'Shortlisted'.
SELECT * FROM applications
WHERE application_status = 'Shortlisted';

-- Q10. Show job openings ordered by posting date, newest first.
SELECT job_id, job_title, hospital_id, job_posted_date, job_status
FROM job_openings
ORDER BY job_posted_date DESC;

-- Q11. Find candidates with zero years of experience.
SELECT candidate_id, candidate_name, highest_qualification, specialisation
FROM candidates
WHERE experience_years = 0;

-- Q12. List applications submitted during the first quarter of 2026.
SELECT * FROM applications
WHERE application_date BETWEEN DATE '2026-01-01' AND DATE '2026-03-31'
ORDER BY application_date;

-- Q13. Find jobs where the minimum salary is greater than ₹25,000 and vacancies are at least 3.
SELECT job_id, job_title, vacancies, salary_min, salary_max
FROM job_openings
WHERE salary_min > 25000 AND vacancies >= 3
ORDER BY job_id;

-- Q14. Identify candidates whose specialisation is Nursing or ICU.
SELECT candidate_id, candidate_name, specialisation, experience_years
FROM candidates
WHERE specialisation IN ('Nursing', 'ICU')
ORDER BY specialisation, candidate_name;

-- Q15. Find placements where commission payment is Pending or Overdue.
SELECT placement_id, application_id, commission_amount, payment_status, payment_date
FROM placements
WHERE payment_status IN ('Pending', 'Overdue')
ORDER BY payment_status, placement_id;

-- Q16. Display records where payment_date is NULL.
SELECT * FROM placements
WHERE payment_date IS NULL
ORDER BY payment_status, placement_id;

-- Q17. Find hospitals whose contract status is 'Renewal Due'.
SELECT * FROM hospitals
WHERE contract_status = 'Renewal Due';

-- Q18. Find candidates from Kerala who have more than 2 years of experience.
SELECT candidate_id, candidate_name, city, experience_years
FROM candidates
WHERE state = 'Kerala' AND experience_years > 2
ORDER BY experience_years DESC;

-- Q19. Count the total number of candidates, hospitals, job openings and applications.
SELECT
  (SELECT COUNT(*) FROM candidates)    AS total_candidates,
  (SELECT COUNT(*) FROM hospitals)     AS total_hospitals,
  (SELECT COUNT(*) FROM job_openings)  AS total_job_openings,
  (SELECT COUNT(*) FROM applications)  AS total_applications;

-- Q20. Calculate the average experience of candidates.
SELECT ROUND(AVG(experience_years), 2) AS avg_experience_years
FROM candidates;

-- Q21. Find the highest and lowest salary maximum across all job openings.
SELECT MAX(salary_max) AS highest_salary_max,
       MIN(salary_max) AS lowest_salary_max
FROM job_openings;

-- Q22. Count candidates by qualification.
SELECT highest_qualification, COUNT(*) AS candidates
FROM candidates
GROUP BY highest_qualification
ORDER BY candidates DESC;

-- Q23. Count job openings by department.
SELECT department, COUNT(*) AS job_openings
FROM job_openings
GROUP BY department
ORDER BY job_openings DESC;

-- Q24. Calculate the number of applications received for each job.
-- LEFT JOIN keeps jobs that received no applications (they show 0).
SELECT j.job_id, j.job_title, COUNT(a.application_id) AS applications
FROM job_openings j
LEFT JOIN applications a ON a.job_id = j.job_id
GROUP BY j.job_id, j.job_title
ORDER BY applications DESC, j.job_id;

-- Q25. Find the average salary range by job title.
SELECT job_title,
       ROUND(AVG(salary_min), 0)              AS avg_salary_min,
       ROUND(AVG(salary_max), 0)              AS avg_salary_max,
       ROUND(AVG(salary_max - salary_min), 0) AS avg_range_width
FROM job_openings
GROUP BY job_title
ORDER BY avg_salary_max DESC;

-- Q26. Count placements by payment status.
SELECT payment_status, COUNT(*) AS placements
FROM placements
GROUP BY payment_status
ORDER BY placements DESC;

-- Q27. Calculate total commission generated by each hospital.
SELECT h.hospital_id, h.hospital_name, SUM(p.commission_amount) AS total_commission
FROM placements p
JOIN applications a   ON a.application_id = p.application_id
JOIN job_openings j   ON j.job_id = a.job_id
JOIN hospitals h      ON h.hospital_id = j.hospital_id
GROUP BY h.hospital_id, h.hospital_name
ORDER BY total_commission DESC;

-- Q28. Find the number of candidates registered through each source.
SELECT source, COUNT(*) AS candidates
FROM candidates
GROUP BY source
ORDER BY candidates DESC;

-- Q29. Display each job title with its hospital name and location.
SELECT j.job_id, j.job_title, h.hospital_name, h.city, h.state
FROM job_openings j
JOIN hospitals h ON h.hospital_id = j.hospital_id
ORDER BY j.job_id;

-- Q30. Display candidate name, job title and application status for every application.
SELECT a.application_id, c.candidate_name, j.job_title, a.application_status
FROM applications a
JOIN candidates c   ON c.candidate_id = a.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
ORDER BY a.application_id;

-- Q31. Show candidate name, hospital name and application date.
SELECT c.candidate_name, h.hospital_name, a.application_date
FROM applications a
JOIN candidates c   ON c.candidate_id = a.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN hospitals h    ON h.hospital_id = j.hospital_id
ORDER BY a.application_date;

-- Q32. Display interview details along with candidate name and job title.
SELECT i.interview_id, c.candidate_name, j.job_title, i.interview_date,
       i.interview_round, i.interview_mode, i.interview_result
FROM interviews i
JOIN applications a ON a.application_id = i.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
ORDER BY i.interview_date;

-- Q33. List every placement with candidate name, hospital name, joining date and salary.
SELECT p.placement_id, c.candidate_name, h.hospital_name,
       p.joining_date, p.agreed_gross_monthly_salary AS monthly_salary
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN hospitals h    ON h.hospital_id = j.hospital_id
ORDER BY p.joining_date;

-- Q34. Find candidates who applied to more than one hospital.
SELECT c.candidate_id, c.candidate_name,
       COUNT(DISTINCT j.hospital_id) AS hospitals_applied_to
FROM applications a
JOIN candidates c   ON c.candidate_id = a.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
GROUP BY c.candidate_id, c.candidate_name
HAVING COUNT(DISTINCT j.hospital_id) > 1
ORDER BY hospitals_applied_to DESC, c.candidate_id;

-- Q35. Show all applications, including candidates who have not attended an interview.
-- LEFT JOIN: applications with no interview row get NULL interview columns.
SELECT a.application_id, c.candidate_name, a.application_status,
       i.interview_date, i.interview_round, i.interview_result
FROM applications a
JOIN candidates c        ON c.candidate_id = a.candidate_id
LEFT JOIN interviews i   ON i.application_id = a.application_id
ORDER BY (i.interview_id IS NULL) DESC, a.application_id;

-- Q36. List hospitals with their total number of applications.
SELECT h.hospital_id, h.hospital_name, COUNT(a.application_id) AS total_applications
FROM hospitals h
LEFT JOIN job_openings j  ON j.hospital_id = h.hospital_id
LEFT JOIN applications a  ON a.job_id = j.job_id
GROUP BY h.hospital_id, h.hospital_name
ORDER BY total_applications DESC;

-- Q37. Display each placed candidate with the commission amount payable by the hospital.
SELECT c.candidate_name, h.hospital_name, p.commission_amount, p.payment_status
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN hospitals h    ON h.hospital_id = j.hospital_id
ORDER BY p.commission_amount DESC;

-- Q38. Find candidates who applied for jobs outside their home state.
SELECT a.application_id, c.candidate_name, c.state AS home_state,
       h.hospital_name, h.state AS hospital_state
FROM applications a
JOIN candidates c   ON c.candidate_id = a.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN hospitals h    ON h.hospital_id = j.hospital_id
WHERE c.state <> h.state
ORDER BY c.candidate_name, a.application_id;

-- Q39. Find job openings that received more than 5 applications.
SELECT j.job_id, j.job_title, COUNT(*) AS applications
FROM job_openings j
JOIN applications a ON a.job_id = j.job_id
GROUP BY j.job_id, j.job_title
HAVING COUNT(*) > 5
ORDER BY applications DESC, j.job_id;

-- Q40. Find hospitals that received more than 10 applications.
SELECT h.hospital_name, COUNT(*) AS applications
FROM hospitals h
JOIN job_openings j ON j.hospital_id = h.hospital_id
JOIN applications a ON a.job_id = j.job_id
GROUP BY h.hospital_name
HAVING COUNT(*) > 10
ORDER BY applications DESC;

-- Q41. List qualifications with more than 10 registered candidates.
SELECT highest_qualification, COUNT(*) AS candidates
FROM candidates
GROUP BY highest_qualification
HAVING COUNT(*) > 10
ORDER BY candidates DESC;

-- Q42. Find job titles with an average offered salary above ₹30,000.
-- "Offered salary" = midpoint of the advertised range on each opening.
SELECT job_title,
       ROUND(AVG((salary_min + salary_max) / 2.0), 0) AS avg_offered_salary
FROM job_openings
GROUP BY job_title
HAVING AVG((salary_min + salary_max) / 2.0) > 30000
ORDER BY avg_offered_salary DESC;

-- Q43. Find hospitals whose total commission amount exceeds ₹50,000.
SELECT h.hospital_name, SUM(p.commission_amount) AS total_commission
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN hospitals h    ON h.hospital_id = j.hospital_id
GROUP BY h.hospital_name
HAVING SUM(p.commission_amount) > 50000
ORDER BY total_commission DESC;

-- Q44. Identify candidates who attended at least 2 interviews.
-- "Attended" is read as "had an interview record"; No Show rows are included here.
SELECT c.candidate_id, c.candidate_name, COUNT(i.interview_id) AS interviews
FROM candidates c
JOIN applications a ON a.candidate_id = c.candidate_id
JOIN interviews i   ON i.application_id = a.application_id
GROUP BY c.candidate_id, c.candidate_name
HAVING COUNT(i.interview_id) >= 2
ORDER BY interviews DESC, c.candidate_id;

-- Q45. Find specialisations with more than 5 placements.
SELECT c.specialisation, COUNT(*) AS placements
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
GROUP BY c.specialisation
HAVING COUNT(*) > 5
ORDER BY placements DESC;

-- Q46. List payment statuses where the total commission amount exceeds ₹1,00,000.
SELECT payment_status, SUM(commission_amount) AS total_commission
FROM placements
GROUP BY payment_status
HAVING SUM(commission_amount) > 100000
ORDER BY total_commission DESC;

-- Q47. Find candidates whose experience is above the overall average experience.
SELECT candidate_id, candidate_name, experience_years
FROM candidates
WHERE experience_years > (SELECT AVG(experience_years) FROM candidates)
ORDER BY experience_years DESC, candidate_id;

-- Q48. Find job openings with salary_max above the average salary_max.
SELECT job_id, job_title, salary_max
FROM job_openings
WHERE salary_max > (SELECT AVG(salary_max) FROM job_openings)
ORDER BY salary_max DESC;

-- Q49. Identify the hospital with the highest number of applications.
-- Uses = MAX(...) so a tie would return every tied hospital.
SELECT h.hospital_name, COUNT(*) AS applications
FROM hospitals h
JOIN job_openings j ON j.hospital_id = h.hospital_id
JOIN applications a ON a.job_id = j.job_id
GROUP BY h.hospital_id, h.hospital_name
HAVING COUNT(*) = (
  SELECT MAX(cnt) FROM (
    SELECT COUNT(*) AS cnt
    FROM job_openings j2
    JOIN applications a2 ON a2.job_id = j2.job_id
    GROUP BY j2.hospital_id
  ) t
);

-- Q50. Find candidates who have never applied for a job.
SELECT c.candidate_id, c.candidate_name
FROM candidates c
WHERE NOT EXISTS (SELECT 1 FROM applications a WHERE a.candidate_id = c.candidate_id);

-- Q51. Find candidates who have an application but no placement.
SELECT c.candidate_id, c.candidate_name
FROM candidates c
WHERE EXISTS (SELECT 1 FROM applications a WHERE a.candidate_id = c.candidate_id)
  AND NOT EXISTS (
    SELECT 1
    FROM applications a
    JOIN placements p ON p.application_id = a.application_id
    WHERE a.candidate_id = c.candidate_id)
ORDER BY c.candidate_id;

-- Q52. Find the highest-paid placed candidate.
SELECT c.candidate_name, h.hospital_name, j.job_title, p.agreed_gross_monthly_salary
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN hospitals h    ON h.hospital_id = j.hospital_id
WHERE p.agreed_gross_monthly_salary = (SELECT MAX(agreed_gross_monthly_salary) FROM placements);

-- Q53. Find hospitals whose total commission is above the average commission per hospital.
-- Average is taken over hospitals that actually earned commission.
WITH hospital_commission AS (
  SELECT h.hospital_id, h.hospital_name, SUM(p.commission_amount) AS total_commission
  FROM placements p
  JOIN applications a ON a.application_id = p.application_id
  JOIN job_openings j ON j.job_id = a.job_id
  JOIN hospitals h    ON h.hospital_id = j.hospital_id
  GROUP BY h.hospital_id, h.hospital_name
)
SELECT hospital_name, total_commission,
       ROUND((SELECT AVG(total_commission) FROM hospital_commission), 2) AS avg_per_hospital
FROM hospital_commission
WHERE total_commission > (SELECT AVG(total_commission) FROM hospital_commission)
ORDER BY total_commission DESC;

-- Q54. Candidates who applied to EVERY job in one department (chosen department: Pharmacy).
-- Relational division: count the distinct Pharmacy jobs each candidate applied to and
-- keep only those whose count equals the total number of Pharmacy jobs.
SELECT c.candidate_id, c.candidate_name,
       COUNT(DISTINCT j.job_id) AS pharmacy_jobs_applied
FROM candidates c
JOIN applications a ON a.candidate_id = c.candidate_id
JOIN job_openings j ON j.job_id = a.job_id
WHERE j.department = 'Pharmacy'
GROUP BY c.candidate_id, c.candidate_name
HAVING COUNT(DISTINCT j.job_id) = (SELECT COUNT(*) FROM job_openings WHERE department = 'Pharmacy')
ORDER BY c.candidate_id;

-- Coverage check: the most jobs any single candidate has applied to, per department.
WITH cov AS (
  SELECT j.department, a.candidate_id, COUNT(DISTINCT j.job_id) AS jobs_covered
  FROM applications a
  JOIN job_openings j ON j.job_id = a.job_id
  GROUP BY j.department, a.candidate_id
)
SELECT d.department, d.total_jobs, MAX(cov.jobs_covered) AS best_candidate_coverage
FROM (SELECT department, COUNT(*) AS total_jobs FROM job_openings GROUP BY department) d
JOIN cov ON cov.department = d.department
GROUP BY d.department, d.total_jobs
ORDER BY d.department;

-- Q55. Extract the month and year from each application date.
SELECT application_id, application_date,
       EXTRACT(MONTH FROM application_date) AS app_month,
       EXTRACT(YEAR  FROM application_date) AS app_year
FROM applications
ORDER BY application_date;

-- Q56. Calculate monthly application counts.
SELECT DATE_FORMAT(application_date, '%Y-%m') AS month, COUNT(*) AS applications
FROM applications
GROUP BY 1
ORDER BY 1;

-- Q57. Calculate monthly placements based on joining_date.
SELECT DATE_FORMAT(joining_date, '%Y-%m') AS month, COUNT(*) AS placements
FROM placements
GROUP BY 1
ORDER BY 1;

-- Q58. Average number of days between application_date and joining_date for placed candidates.
SELECT ROUND(AVG(DATEDIFF(p.joining_date, a.application_date)), 1) AS avg_days_to_join
FROM placements p
JOIN applications a ON a.application_id = p.application_id;

-- Q59. Find the earliest and latest joining dates.
SELECT MIN(joining_date) AS earliest_joining, MAX(joining_date) AS latest_joining
FROM placements;

-- Q60. Compare application volumes by quarter.
SELECT EXTRACT(YEAR FROM application_date)    AS year,
       EXTRACT(QUARTER FROM application_date) AS quarter,
       COUNT(*) AS applications
FROM applications
GROUP BY 1, 2
ORDER BY 1, 2;

-- Q61. Find the number of interviews conducted each month.
SELECT DATE_FORMAT(interview_date, '%Y-%m') AS month, COUNT(*) AS interviews
FROM interviews
GROUP BY 1
ORDER BY 1;

-- Q62. Identify the month with the highest placement count (ties included).
SELECT DATE_FORMAT(joining_date, '%Y-%m') AS month, COUNT(*) AS placements
FROM placements
GROUP BY 1
HAVING COUNT(*) = (
  SELECT MAX(cnt) FROM (
    SELECT COUNT(*) AS cnt FROM placements GROUP BY DATE_FORMAT(joining_date, '%Y-%m')
  ) t
)
ORDER BY 1;

-- Q63. Which hospital generated the highest recruitment commission?
SELECT h.hospital_name, SUM(p.commission_amount) AS total_commission
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN hospitals h    ON h.hospital_id = j.hospital_id
GROUP BY h.hospital_id, h.hospital_name
ORDER BY total_commission DESC
LIMIT 1;

-- Q64. Which job title attracted the most applications?
SELECT j.job_title, COUNT(*) AS applications
FROM applications a
JOIN job_openings j ON j.job_id = a.job_id
GROUP BY j.job_title
ORDER BY applications DESC
LIMIT 1;

-- Q65. Which qualification resulted in the highest number of placements?
SELECT c.highest_qualification, COUNT(*) AS placements
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
GROUP BY c.highest_qualification
ORDER BY placements DESC
LIMIT 1;

-- Q66. Which candidate source produced the most placements?
SELECT c.source, COUNT(*) AS placements
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
GROUP BY c.source
ORDER BY placements DESC
LIMIT 1;

-- Q67. What percentage of applications resulted in placements?
SELECT (SELECT COUNT(*) FROM applications) AS applications,
       (SELECT COUNT(*) FROM placements)   AS placements,
       ROUND(100.0 * (SELECT COUNT(*) FROM placements)
                   / (SELECT COUNT(*) FROM applications), 2) AS placement_pct;

-- Q68. Calculate the interview-to-selection conversion rate.
-- Shown two ways: against all interviews, and against interviews actually attended (No Show removed).
SELECT COUNT(*) AS total_interviews,
       SUM(interview_result = 'Selected') AS selected,
       ROUND(100.0 * SUM(interview_result = 'Selected') / COUNT(*), 2) AS pct_of_all_interviews,
       SUM(interview_result <> 'No Show') AS attended,
       ROUND(100.0 * SUM(interview_result = 'Selected')
             / SUM(interview_result <> 'No Show'), 2) AS pct_of_attended
FROM interviews;

-- Q69. Which state contributed the most placed candidates (candidate's home state)?
SELECT c.state,
       COUNT(*) AS placements,
       COUNT(DISTINCT c.candidate_id) AS distinct_candidates
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
GROUP BY c.state
ORDER BY placements DESC;

-- Q70. Which hospital has the highest average salary among its placements?
SELECT h.hospital_name, COUNT(*) AS placements,
       ROUND(AVG(p.agreed_gross_monthly_salary), 0) AS avg_salary
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN job_openings j ON j.job_id = a.job_id
JOIN hospitals h    ON h.hospital_id = j.hospital_id
GROUP BY h.hospital_id, h.hospital_name
ORDER BY avg_salary DESC
LIMIT 5;

-- Q71. Pending and overdue commission as a percentage of total commission.
SELECT SUM(commission_amount) AS total_commission,
       SUM(CASE WHEN payment_status IN ('Pending','Overdue') THEN commission_amount END) AS pending_and_overdue,
       ROUND(100.0 * SUM(CASE WHEN payment_status IN ('Pending','Overdue') THEN commission_amount END)
             / SUM(commission_amount), 2) AS pending_and_overdue_pct
FROM placements;

-- Q72. Jobs with many applications but no placements.
-- "Many" = at least the average number of applications per job.
WITH job_apps AS (
  SELECT j.job_id, j.job_title, h.hospital_name, COUNT(a.application_id) AS applications,
         COUNT(p.placement_id) AS placements
  FROM job_openings j
  JOIN hospitals h          ON h.hospital_id = j.hospital_id
  LEFT JOIN applications a  ON a.job_id = j.job_id
  LEFT JOIN placements p    ON p.application_id = a.application_id
  GROUP BY j.job_id, j.job_title, h.hospital_name
)
SELECT job_id, job_title, hospital_name, applications
FROM job_apps
WHERE placements = 0
  AND applications >= (SELECT AVG(applications) FROM job_apps)
ORDER BY applications DESC;

-- Q73. Create a view showing hospital-wise applications, placements and commission.
CREATE OR REPLACE VIEW vw_hospital_performance AS
SELECT h.hospital_id, h.hospital_name,
       COUNT(DISTINCT a.application_id)         AS total_applications,
       COUNT(DISTINCT p.placement_id)           AS total_placements,
       COALESCE(SUM(p.commission_amount), 0)    AS total_commission
FROM hospitals h
LEFT JOIN job_openings j  ON j.hospital_id = h.hospital_id
LEFT JOIN applications a  ON a.job_id = j.job_id
LEFT JOIN placements p    ON p.application_id = a.application_id
GROUP BY h.hospital_id, h.hospital_name;

SELECT * FROM vw_hospital_performance ORDER BY total_commission DESC;

-- Q74. Create a view showing candidate application history.
CREATE OR REPLACE VIEW vw_candidate_application_history AS
SELECT c.candidate_id, c.candidate_name, a.application_id, a.application_date,
       j.job_title, h.hospital_name, a.application_status,
       i.interview_result,
       CASE WHEN p.placement_id IS NOT NULL THEN 'Yes' ELSE 'No' END AS placed
FROM candidates c
JOIN applications a        ON a.candidate_id = c.candidate_id
JOIN job_openings j        ON j.job_id = a.job_id
JOIN hospitals h           ON h.hospital_id = j.hospital_id
LEFT JOIN interviews i     ON i.application_id = a.application_id
LEFT JOIN placements p     ON p.application_id = a.application_id;

SELECT * FROM vw_candidate_application_history
ORDER BY candidate_id, application_date;

-- Q75. Use a CTE to calculate application-to-placement conversion by hospital.
WITH app_counts AS (
  SELECT j.hospital_id, COUNT(*) AS applications
  FROM applications a
  JOIN job_openings j ON j.job_id = a.job_id
  GROUP BY j.hospital_id
),
placement_counts AS (
  SELECT j.hospital_id, COUNT(*) AS placements
  FROM placements p
  JOIN applications a ON a.application_id = p.application_id
  JOIN job_openings j ON j.job_id = a.job_id
  GROUP BY j.hospital_id
)
SELECT h.hospital_name,
       COALESCE(ac.applications, 0) AS applications,
       COALESCE(pc.placements, 0)   AS placements,
       ROUND(100.0 * COALESCE(pc.placements, 0) / NULLIF(ac.applications, 0), 2) AS conversion_pct
FROM hospitals h
LEFT JOIN app_counts ac        ON ac.hospital_id = h.hospital_id
LEFT JOIN placement_counts pc  ON pc.hospital_id = h.hospital_id
ORDER BY (conversion_pct IS NULL), conversion_pct DESC;

-- Q76. Rank hospitals by total commission using RANK().
SELECT hospital_name, total_commission,
       RANK() OVER (ORDER BY total_commission DESC) AS commission_rank
FROM vw_hospital_performance
ORDER BY commission_rank, hospital_name;

-- Q77. Rank job titles by number of applications using DENSE_RANK().
SELECT j.job_title, COUNT(*) AS applications,
       DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS application_rank
FROM applications a
JOIN job_openings j ON j.job_id = a.job_id
GROUP BY j.job_title
ORDER BY application_rank, j.job_title;

-- Q78. Calculate each hospital's percentage contribution to total commission.
SELECT hospital_name, total_commission,
       ROUND(100.0 * total_commission / SUM(total_commission) OVER (), 2) AS pct_of_total
FROM vw_hospital_performance
ORDER BY pct_of_total DESC, hospital_name;

-- Q79. Use LAG() to compare monthly application counts with the previous month.
WITH monthly AS (
  SELECT DATE_FORMAT(application_date, '%Y-%m') AS month, COUNT(*) AS applications
  FROM applications
  GROUP BY 1
)
SELECT month, applications,
       LAG(applications) OVER (ORDER BY month) AS prev_month,
       applications - LAG(applications) OVER (ORDER BY month) AS change,
       ROUND(100.0 * (applications - LAG(applications) OVER (ORDER BY month))
             / NULLIF(LAG(applications) OVER (ORDER BY month), 0), 1) AS change_pct
FROM monthly
ORDER BY month;

-- Q80. Use ROW_NUMBER() to identify the latest application for each candidate.
-- application_id is the tie-breaker when a candidate has two applications on the same day.
WITH ranked AS (
  SELECT a.candidate_id, a.application_id, a.application_date, a.job_id, a.application_status,
         ROW_NUMBER() OVER (PARTITION BY a.candidate_id
                            ORDER BY a.application_date DESC, a.application_id DESC) AS rn
  FROM applications a
)
SELECT r.candidate_id, c.candidate_name, r.application_id, r.application_date, r.application_status
FROM ranked r
JOIN candidates c ON c.candidate_id = r.candidate_id
WHERE r.rn = 1
ORDER BY r.candidate_id;

-- Q81. Top 5 hospitals by placement count, with their placement conversion rate.
SELECT hospital_name, total_applications, total_placements,
       ROUND(100.0 * total_placements / NULLIF(total_applications, 0), 2) AS conversion_pct
FROM vw_hospital_performance
ORDER BY total_placements DESC, conversion_pct DESC
LIMIT 5;

-- Q82. Top 5 candidate sources by successful placements.
SELECT c.source, COUNT(*) AS placements
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN candidates c   ON c.candidate_id = a.candidate_id
GROUP BY c.source
ORDER BY placements DESC
LIMIT 5;

-- Q83. Candidates interviewed more than once but never placed.
SELECT c.candidate_id, c.candidate_name, COUNT(i.interview_id) AS interviews
FROM candidates c
JOIN applications a ON a.candidate_id = c.candidate_id
JOIN interviews i   ON i.application_id = a.application_id
WHERE NOT EXISTS (
  SELECT 1 FROM applications a2
  JOIN placements p ON p.application_id = a2.application_id
  WHERE a2.candidate_id = c.candidate_id)
GROUP BY c.candidate_id, c.candidate_name
HAVING COUNT(i.interview_id) > 1
ORDER BY interviews DESC, c.candidate_id;

-- Q84. Hospitals with open vacancies but no applications.
-- Hospital has at least one Open job, and none of its jobs has received an application.
SELECT h.hospital_id, h.hospital_name
FROM hospitals h
WHERE EXISTS (SELECT 1 FROM job_openings j WHERE j.hospital_id = h.hospital_id AND j.job_status = 'Open')
  AND NOT EXISTS (SELECT 1 FROM job_openings j JOIN applications a ON a.job_id = j.job_id
                  WHERE j.hospital_id = h.hospital_id);

-- Check 1: the open jobs with the fewest applications.
SELECT j.job_id, j.job_title, h.hospital_name, COUNT(a.application_id) AS applications
FROM job_openings j
JOIN hospitals h         ON h.hospital_id = j.hospital_id
LEFT JOIN applications a ON a.job_id = j.job_id
WHERE j.job_status = 'Open'
GROUP BY j.job_id, j.job_title, h.hospital_name
ORDER BY applications, j.job_id
LIMIT 3;

-- Check 2: hospitals that have no job openings at all.
SELECT h.hospital_name
FROM hospitals h
WHERE NOT EXISTS (SELECT 1 FROM job_openings j WHERE j.hospital_id = h.hospital_id);

-- Q85. Average time-to-hire for each job title, ranked (1 = fastest).
SELECT j.job_title,
       COUNT(*) AS placements,
       ROUND(AVG(DATEDIFF(p.joining_date, a.application_date)), 1) AS avg_days_to_hire,
       RANK() OVER (ORDER BY AVG(DATEDIFF(p.joining_date, a.application_date))) AS speed_rank
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN job_openings j ON j.job_id = a.job_id
GROUP BY j.job_title
ORDER BY speed_rank;

-- Q86. Top 3 job titles by total commission generated.
SELECT j.job_title, COUNT(*) AS placements, SUM(p.commission_amount) AS total_commission
FROM placements p
JOIN applications a ON a.application_id = p.application_id
JOIN job_openings j ON j.job_id = a.job_id
GROUP BY j.job_title
ORDER BY total_commission DESC
LIMIT 3;

-- Q87. Duplicate candidate profiles based on candidate_name.
-- Step 1: names that appear more than once, with the details that help judge if they are the same person.
SELECT LOWER(TRIM(candidate_name)) AS name_key,
       COUNT(*) AS profiles,
       GROUP_CONCAT(candidate_id ORDER BY candidate_id SEPARATOR ', ')         AS candidate_ids,
       GROUP_CONCAT(city ORDER BY candidate_id SEPARATOR ', ')                       AS cities,
       GROUP_CONCAT(highest_qualification ORDER BY candidate_id SEPARATOR ', ')      AS qualifications,
       GROUP_CONCAT(experience_years ORDER BY candidate_id SEPARATOR ', ')     AS experience
FROM candidates
GROUP BY LOWER(TRIM(candidate_name))
HAVING COUNT(*) > 1
ORDER BY profiles DESC, name_key;

-- Step 2: a stricter key. Same name + city + qualification is a much stronger duplicate signal.
SELECT LOWER(TRIM(candidate_name)) AS name_key, city, highest_qualification,
       COUNT(*) AS profiles, GROUP_CONCAT(candidate_id ORDER BY candidate_id SEPARATOR ', ') AS candidate_ids
FROM candidates
GROUP BY LOWER(TRIM(candidate_name)), city, highest_qualification
HAVING COUNT(*) > 1;

-- Q88. Complete recruitment performance summary by hospital.
WITH v AS (
  SELECT j.hospital_id, SUM(j.vacancies) AS vacancies FROM job_openings j GROUP BY j.hospital_id
),
a AS (
  SELECT j.hospital_id, COUNT(*) AS applications
  FROM applications a JOIN job_openings j ON j.job_id = a.job_id GROUP BY j.hospital_id
),
i AS (
  SELECT j.hospital_id, COUNT(*) AS interviews
  FROM interviews i JOIN applications a ON a.application_id = i.application_id
  JOIN job_openings j ON j.job_id = a.job_id GROUP BY j.hospital_id
),
p AS (
  SELECT j.hospital_id, COUNT(*) AS placements, SUM(p.commission_amount) AS commission
  FROM placements p JOIN applications a ON a.application_id = p.application_id
  JOIN job_openings j ON j.job_id = a.job_id GROUP BY j.hospital_id
)
SELECT h.hospital_name,
       COALESCE(v.vacancies, 0)    AS vacancies,
       COALESCE(a.applications, 0) AS applications,
       COALESCE(i.interviews, 0)   AS interviews,
       COALESCE(p.placements, 0)   AS placements,
       ROUND(100.0 * COALESCE(p.placements, 0) / NULLIF(a.applications, 0), 2) AS conversion_pct,
       COALESCE(p.commission, 0)   AS commission
FROM hospitals h
LEFT JOIN v ON v.hospital_id = h.hospital_id
LEFT JOIN a ON a.hospital_id = h.hospital_id
LEFT JOIN i ON i.hospital_id = h.hospital_id
LEFT JOIN p ON p.hospital_id = h.hospital_id
ORDER BY commission DESC, h.hospital_name;

-- Q89a. Management report: headline KPIs.
SELECT 'Total hospitals' AS metric, COUNT(*) AS metric_value FROM hospitals
UNION ALL SELECT 'Active hospital contracts', COUNT(*) FROM hospitals WHERE contract_status = 'Active'
UNION ALL SELECT 'Total candidates', COUNT(*) FROM candidates
UNION ALL SELECT 'Open job postings', COUNT(*) FROM job_openings WHERE job_status = 'Open'
UNION ALL SELECT 'Open vacancies (positions)', COALESCE(SUM(vacancies), 0) FROM job_openings WHERE job_status = 'Open'
UNION ALL SELECT 'Total applications', COUNT(*) FROM applications
UNION ALL SELECT 'Interviews', COUNT(*) FROM interviews
UNION ALL SELECT 'Placements', COUNT(*) FROM placements
UNION ALL SELECT 'Application-to-placement conversion (%)',
         ROUND(100.0 * (SELECT COUNT(*) FROM placements) / (SELECT COUNT(*) FROM applications), 2)
UNION ALL SELECT 'Total commission generated (INR)', SUM(commission_amount) FROM placements
UNION ALL SELECT 'Paid commission (INR)', COALESCE(SUM(CASE WHEN payment_status = 'Paid' THEN commission_amount END), 0) FROM placements
UNION ALL SELECT 'Pending commission (INR)', COALESCE(SUM(CASE WHEN payment_status = 'Pending' THEN commission_amount END), 0) FROM placements
UNION ALL SELECT 'Overdue commission (INR)', COALESCE(SUM(CASE WHEN payment_status = 'Overdue' THEN commission_amount END), 0) FROM placements;

-- Q89b. Monthly application and placement trend (one row per month).
WITH months AS (
  SELECT DATE_FORMAT(application_date, '%Y-%m') AS month FROM applications
  UNION SELECT DATE_FORMAT(joining_date, '%Y-%m') FROM placements
)
SELECT m.month,
       (SELECT COUNT(*) FROM applications a WHERE DATE_FORMAT(a.application_date, '%Y-%m') = m.month) AS applications,
       (SELECT COUNT(*) FROM placements p   WHERE DATE_FORMAT(p.joining_date, '%Y-%m') = m.month)     AS placements
FROM months m
ORDER BY m.month;

-- Q89c. Top 5 hospitals (by commission).
SELECT hospital_name, total_applications, total_placements, total_commission
FROM vw_hospital_performance
ORDER BY total_commission DESC
LIMIT 5;

-- Q89d. Top 5 job titles (by applications), with placements and commission.
SELECT j.job_title,
       COUNT(a.application_id)                   AS applications,
       COUNT(p.placement_id)                     AS placements,
       COALESCE(SUM(p.commission_amount), 0)     AS commission
FROM job_openings j
LEFT JOIN applications a ON a.job_id = j.job_id
LEFT JOIN placements p   ON p.application_id = a.application_id
GROUP BY j.job_title
ORDER BY applications DESC
LIMIT 5;

-- Q89e. Candidate-source performance.
SELECT c.source,
       COUNT(DISTINCT c.candidate_id)  AS candidates,
       COUNT(DISTINCT a.application_id) AS applications,
       COUNT(DISTINCT p.placement_id)  AS placements,
       ROUND(100.0 * COUNT(DISTINCT p.placement_id) / NULLIF(COUNT(DISTINCT a.application_id), 0), 2) AS conversion_pct,
       COALESCE(SUM(p.commission_amount), 0) AS commission
FROM candidates c
LEFT JOIN applications a ON a.candidate_id = c.candidate_id
LEFT JOIN placements p   ON p.application_id = a.application_id
GROUP BY c.source
ORDER BY placements DESC;