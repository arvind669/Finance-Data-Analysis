USE Bank_Loan_Analysis;
CREATE TABLE Finance(id INT,member_id INT,loan_amnt INT,funded_amnt INT,funded_amnt_inv FLOAT,
term VARCHAR(25),int_rate FLOAT,installment FLOAT,grade TEXT,sub_grade TEXT,emp_title VARCHAR(50),emp_length TEXT,
home_ownership TEXT,annual_inc INT,verification_status TEXT,issue_d VARCHAR(50),loan_status TEXT,
pymnt_plan TEXT,purpose TEXT,title VARCHAR(50),zip_code TEXT,addr_state TEXT,dti FLOAT);

SELECT * FROM finance LIMIT 1000;
-- 1. find the value of loan_status  where charged off.
SELECT * FROM finance WHERE loan_status="Charged Off" limit 1000;
-- 2. find the value of which type of loan purpose. like small business
SELECT * FROM finance WHERE purpose="other" limit 1000;
SELECT * FROM finance WHERE purpose="car" limit 1000;
SELECT * FROM finance WHERE purpose="small_business" limit 1000;
-- 3. How many loans are assigned to each grade,and waht is the average loan amount of each?
SELECT grade,COUNT(*) AS loanCount,AVG(loan_amnt) AS average_loan_amnt FROM finance GROUP BY grade ORDER BY grade;
SELECT * FROM finance WHERE grade="B" limit 1000;
-- 4. What is the total loan amount and the total funded amount issued by the bank?
SELECT SUM(loan_amnt) AS total_loan_amnt,SUM( funded_amnt) AS total_funded_amnt FROM Finance LIMIT 1000;

-- 5. What is the average intrest rate across all loans,formatted as a persentage?
SELECT AVG(int_rate)*100 AS avg_int_rate_persentage FROM finance;
-- 6. What is the average annual income of borrowers category by thier home ownership status(e.g.,RENT,MORTGAGE,OWN)?
SELECT AVG(annual_inc) AS avg_annual_income,home_ownership FROM finance 
GROUP BY home_ownership ORDER BY home_ownership;
-- 7. List the top 5 states (addr_state) with the highest number of loan applications.
SELECT addr_state,COUNT(*) AS total_state FROM Finance GROUP BY addr_state ORDER BY total_state DESC LIMIT 5;																																					
-- 8. What is the count and persentage of loans that are 'Fully Paid' vs 'Charged Off'?
select loan_status, count(*) as Count, (1043/1254*100) as percentsge from finance group by loan_status;

select count(*) as total_loan_count,
sum(CASE WHEN loan_status="Fully Paid" THEN 1 ELSE 0 END)/COUNT(*) * 100 as FullyPaidPercentage,
sum(CASE WHEN loan_status="Charged Off" THEN 1 ELSE 0 END)/COUNT(*) * 100 as FullyPaidPercentage
from finance;

-- 9. Which month and year saw the highest total loan amount issued?
SELECT count(str_to_date(issue_d, "%d-%m-%y")) FROM Finance;
SELECT MAX(str_to_date(issue_d,"%d-%m-%y")),SUM(funded_amnt) AS total_funded_amount FROM Finance 
GROUP BY issue_d ORDER BY total_funded_amount DESC;
-- 10. Installment Comparison by Team?
-- Compare the average monthly installment and average loan amount between 36-month and 60-month loan terms.
SELECT 
    term,
    ROUND(AVG(loan_amnt), 2) AS average_loan_amount,
    ROUND(AVG(installment), 2)/100 AS average_monthly_installment
FROM Finance
GROUP BY term;