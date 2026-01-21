SELECT *
FROM Emp_attrition_Techcrush;

--Exploratory Analysis of the influence of Career Development Opportunities on Employee Retention

-- Part A: Career Development Opportunities vs Attrition

SELECT job_role, count(*) as total_employee,
count(*) * 100/ (select count (*) from Emp_attrition_Techcrush) as Percentage_share
FROM Emp_attrition_Techcrush
GROUP BY Job_Role 
ORDER BY total_employee;

/*The result of the above query certifies that the data is fairly distributed among the job roles with a percentage range of "11".
This is to ensure that we have a balanced dataset. */

SELECT Attrition, count(*) as total_attrition,
count(*) * 100/ (select count (*) from Emp_attrition_Techcrush) as Attrition_rate
FROM Emp_attrition_Techcrush
GROUP BY Attrition;

/* The above query shows the overall attrition rate of the company. */

ALTER TABLE Emp_attrition_Techcrush
ALTER COLUMN Number_of_promotions FLOAT;

SELECT distinct Job_Role, count(*) as Total_employees, sum(number_of_promotions) as Total_Promotions,
sum(case when Leadership_Opportunities = 'Yes' then 1 else 0 end) as Total_Leadership_Roles,
sum(case when Innovation_Opportunities = 'Yes' then 1 else 0 end) as Total_Innovation_Roles
FROM Emp_attrition_Techcrush
GROUP BY Job_Role;

/* This is the distribution of promotions, leadership opportunities and innovation opportunities available to employees
in the different job roles. These are the career development metrics that are used in these analysis.
*/
  
  SELECT Attrition,  sum(Number_of_promotions) as Total_Promotions_Received,
 avg(Number_of_promotions) as Avg_Promotions_Received, 2
FROM Emp_attrition_Techcrush
GROUP BY Attrition;

/* It is clear that the number of promotion received affects the general retention of employees in the company.
*/

SELECT job_role, count(*) AS Total_employee,
sum(case when Attrition = 'Left' then 1 else 0 end) as Attrition_Count,
sum(case when Attrition = 'Left' then 1 else 0 end) * 100 / count(*) as Role_Attrition_Rate,
sum(case when Leadership_Opportunities = 'Yes' then 1 else 0 end) * 100 / count(*) as Leadership_Access_Rate,
sum(case when Innovation_Opportunities = 'Yes' then 1 else 0 end) * 100 / count(*) as Innovation_Opp_Rate
FROM Emp_attrition_Techcrush
GROUP BY Job_Role
ORDER BY Role_Attrition_Rate DESC;

/* The attrition count and rate based on job roles as affected by average leadership amd innovation opportunities
*/

select count(*) as total_employee, leadership_opportunities, Innovation_Opportunities
from Emp_attrition_Techcrush
group by leadership_opportunities, Innovation_Opportunities;


SELECT (Number_of_Promotions + 
case when Leadership_Opportunities = 'Yes' then 1 else 0 end + 
case when Innovation_Opportunities = 'Yes' then 1 else 0 end) as Career_Growth_Index,
count(*) as Employee_Count,
sum(case when Attrition = 'Left' then 1 else 0 end) as Left_Count,
round(sum(case when Attrition = 'Left' then 1 else 0 end) * 100 / count(*), 1) as Attrition_Rate
FROM Emp_attrition_Techcrush
GROUP BY 
(Number_of_Promotions + 
case when Leadership_Opportunities = 'Yes' then 1 else 0 end + 
case when Innovation_Opportunities = 'Yes' then 1 else 0 end)
ORDER BY Career_Growth_Index ASC;

/* The Career Growth Index (CGI) vividly shows that lack of career development opportunities is a major limiting factor to 
employee retention at the company. The attrition rate reduces as the CGI increases.
*/

SELECT Job_Level, Innovation_Opportunities, Leadership_Opportunities,
count(*) as Total_employee,
sum(case when Attrition = 'Left' then 1 else 0 end) as Leavers,
round(sum(case when Attrition = 'Left' then 1 else 0 end) * 100 / count(*), 1) as Attrition_Rate
FROM Emp_attrition_Techcrush
GROUP BY Job_Level, Innovation_Opportunities, Leadership_Opportunities
ORDER BY Job_Level, Innovation_Opportunities DESC;

/* The attrition rate is directly proportiopnal to the job level regardless of the career development opportunities.
Perhaps job satisfaction and retention were determined more by other factors such as income, performance rating and so on.
*/


-- Part B: Demographic factors vs Attrition

SELECT Education_Level, Job_Level, count(*) as Total_employee,
sum(case when Attrition = 'Left' then 1 else 0 end) as Leavers,
sum(case when Attrition = 'Left' then 1 else 0 end) * 100 / count(*) as Attrition_Rate
FROM Emp_attrition_Techcrush
GROUP BY Education_Level, Job_Level
ORDER BY Education_Level, Attrition_Rate DESC;

/* The influence of education level combined with job level on attrition rate.
*/

Select age,  count(*) as Total_employee,
sum(case when Attrition = 'Left' then 1 else 0 end) as Leavers,
sum(case when Attrition = 'Left' then 1 else 0 end) * 100 / count(*) as Attrition_Rate
FROM Emp_attrition_Techcrush
GROUP BY age
ORDER BY age, Attrition_Rate DESC;

/* The distribution of attrition rate across the age groups in the company does not show any significant difference.
Hence age does not seem to be a strong factor influencing attrition.
*/

SELECT Marital_Status, Number_of_Dependents, avg(Monthly_Income) as Avg_Salary,
sum(case when Attrition = 'Left' then 1 else 0 end) as Leavers,
sum(case when Attrition = 'Left' then 1 else 0 end) * 100 / count(*) as Attrition_Rate
FROM Emp_attrition_Techcrush
GROUP BY Marital_Status, Number_of_Dependents
ORDER BY Marital_status, Attrition_Rate DESC;

/* There is no significant difference among the salaries of the single, married or divorced employees of the company so this
does not influence employee retention strongly. However there are huge differences in the attrition rate among the three
categories of the marital status. This signify a strong influence on the employee decision of staying or leaving.
*/