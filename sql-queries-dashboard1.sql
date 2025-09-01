/*CREATE TABLE financial_loan (
    id BIGINT PRIMARY KEY,
    address_state VARCHAR(10),
    application_type VARCHAR(50),
    emp_length VARCHAR(20),
    emp_title VARCHAR(255),
    grade CHAR(1),
    home_ownership VARCHAR(20),
    issue_date DATE,
    last_credit_pull_date DATE,
    last_payment_date DATE,
    loan_status VARCHAR(50),
    next_payment_date DATE,
    member_id BIGINT,
    purpose VARCHAR(100),
    sub_grade VARCHAR(5),
    term VARCHAR(20),
    verification_status VARCHAR(50),
    annual_income NUMERIC,
    dti NUMERIC,
    installment NUMERIC,
    int_rate NUMERIC,
    loan_amount INT,
    total_acc INT,
    total_payment NUMERIC
);

select * from financial_loan;

COPY financial_loan
FROM 'C:\Program Files\PostgreSQL\17\financial_loan.csv'
DELIMITER ','
CSV HEADER;
---if date related error occures then use set datestyle
SET datestyle = 'DMY';*/

select * from financial_loan;
 --kpi's dashboard1
--1.--total loan application
select count(id) as total_loan_application from financial_loan;

--2.MTD(month-to-data) COUNT OF TOATL LOAN APPLICATION
SELECT COUNT(id) AS MTD_total_loan_applications
FROM financial_loan
WHERE EXTRACT(MONTH FROM issue_date) = 12
AND EXTRACT(YEAR FROM issue_date) = 2021;

--3.PMTD(previous-month-to-data)
SELECT COUNT(id) AS MTD_total_loan_applications
FROM financial_loan
WHERE EXTRACT(MONTH FROM issue_date) = 11
AND EXTRACT(YEAR FROM issue_date) = 2021;

--4.total funded amount to customer
select sum(loan_amount) as total_funded_amount from financial_loan;

--5.MTD TOATL FUNDED AMOUNT
select sum(loan_amount) as total_funded_amount from financial_loan
WHERE EXTRACT(MONTH FROM issue_date) = 12
AND EXTRACT(YEAR FROM issue_date) = 2021;

--6.PMTD TOATL FUNDED AMOUNT
select sum(loan_amount) as total_funded_amount from financial_loan
WHERE EXTRACT(MONTH FROM issue_date) = 11
AND EXTRACT(YEAR FROM issue_date) = 2021;

--7.TOTAL AMOUNT RECEIVED
select sum(total_payment) as TOTAL_AMOUNT_PAYMENT from financial_loan

--8.MTD(TOTAL AMOUNT RECEIVED)
select sum(total_payment) as TOTAL_AMOUNT_PAYMENT from financial_loan
WHERE  EXTRACT(MONTH FROM issue_date) = 12
AND EXTRACT(YEAR FROM issue_date) = 2021;

--8.PMTD(PREVIOUS TOTAL AMOUNT RECEIVED)
select sum(total_payment) as PREVIOUS_TOTAL_AMOUNT_PAYMENT from financial_loan
WHERE  EXTRACT(MONTH FROM issue_date) = 11
AND EXTRACT(YEAR FROM issue_date) = 2021;

--9.AVG INTEREST RATE
SELECT cast(AVG(int_rate)*100 as numeric(5,2)) as avg_rate from financial_loan;

--10.MTD(AVG INTEREST RATE)
SELECT cast(AVG(int_rate)*100 as numeric(5,2)) as avg_rate from financial_loan
WHERE  EXTRACT(MONTH FROM issue_date) = 12
AND EXTRACT(YEAR FROM issue_date) = 2021;

--11.PMTD(PRVIOUS AVG INTEREST RATE)
SELECT cast(AVG(int_rate)*100 as numeric(5,2)) as avg_rate from financial_loan
WHERE  EXTRACT(MONTH FROM issue_date) = 11
AND EXTRACT(YEAR FROM issue_date) = 2021;

--12.average debt-to-income(DTI)
select cast(avg(dti)*100 as numeric(5,2)) as avg_dti from financial_loan;

--13.MTD(average debt-to-income(DTI))
select cast(avg(dti)*100 as numeric(5,2)) as avg_dti from financial_loan
WHERE  EXTRACT(MONTH FROM issue_date) = 12
AND EXTRACT(YEAR FROM issue_date) = 2021;

--13.PMTD(previous average debt-to-income(DTI))
select cast(avg(dti)*100 as numeric(5,2)) as avg_dti from financial_loan
WHERE  EXTRACT(MONTH FROM issue_date) = 11
AND EXTRACT(YEAR FROM issue_date) = 2021;


--14.good loan percentage
select * from financial_loan;
SELECT
(COUNT(CASE WHEN loan_status='Fully Paid' or loan_status='Current' THEN id END )*100)/COUNT(id) as good_loan_percentage
from financial_loan

--15.count of good loan application
SELECT count(id) AS GOOD_LOAN_APPLICATION_COUNT from financial_loan
 WHERE loan_status='Fully Paid' or loan_status='Current' 

--16.GOOD LOAN FUNDED AMOUNT

SELECT SUM(loan_amount) AS GOOD_LOAN_FUNDED_AMOUNT from financial_loan
 WHERE loan_status='Fully Paid' or loan_status='Current'


--17.GOOD LOAN RECIEVED AMOUNT
SELECT SUM(total_payment) AS GOOD_LOAN_TOTAL_AMOUNT from financial_loan
 WHERE loan_status='Fully Paid' or loan_status='Current'

--18.TOTAL PERCENTAGE OF BAD LOAN
select * from financial_loan;
SELECT
(COUNT(CASE WHEN loan_status='Charged Off' THEN id END )*100)/COUNT(id) as bad_loan_percentage
from financial_loan

--19.total application for bad loan
SELECT count(id) AS BAD_LOAN_APPLICATION_COUNT from financial_loan
 WHERE loan_status='Charged Off'
 
 --20.bad loan funded amount
SELECT SUM(loan_amount) AS BAD_LOAN_FUNDED_AMOUNT from financial_loan
 WHERE loan_status='Charged Off'
 
 --21.BAD LOAN AMOUNT RECEIVED
 SELECT SUM(total_payment) AS BAD_LOAN_TOTAL_AMOUNT from financial_loan
 WHERE loan_status='Charged Off'

 --22.BASED ON LOAN STATUS

 SELECT loan_status,
 count(id) as total_loan_application,
 sum(total_payment) as total_amount_recieived,
 sum(loan_amount) as total_funded_amount,
 avg(int_rate*100) as interest_rate,
 avg(dti*100) as DTI
 FROM financial_loan
 group by loan_status

--dashboard 2--
select * from financial_loan;

--23 performace of each loan monthly trend
select 
extract(month from issue_date) as monthly_details,
count(id) as total_loan_application,
sum(loan_amount) as total_funded_amount,
sum(total_payment) as total_recieved_amount
from financial_loan
group by monthly_details
order by monthly_details;

--24.regional analysis
select * from financial_loan;
select 
address_state,
count(id) as total_loan_application,
sum(loan_amount) as total_funded_amount,
sum(total_payment) as total_recieved_amount
from financial_loan
group by address_state
order by sum(loan_amount) desc;

--25.term analysis
select * from financial_loan;
select 
term,
count(id) as total_loan_application,
sum(loan_amount) as total_funded_amount,
sum(total_payment) as total_recieved_amount
from financial_loan
group by term
order by  term

--26 employee length analysis
select * from financial_loan;
select 
emp_length,
count(id) as total_loan_application,
sum(loan_amount) as total_funded_amount,
sum(total_payment) as total_recieved_amount
from financial_loan
group by emp_length
order by count(id) desc;

--27 based on purpose analysis
select * from financial_loan;
select 
purpose,
count(id) as total_loan_application,
sum(loan_amount) as total_funded_amount,
sum(total_payment) as total_recieved_amount
from financial_loan
group by purpose
order by count(id) desc;



--28 home ownership analysis
select * from financial_loan;
select 
home_ownership,
count(id) as total_loan_application,
sum(loan_amount) as total_funded_amount,
sum(total_payment) as total_recieved_amount
from financial_loan
group by home_ownership
order by count(id) desc;


--grid view(whole table view)
select * from financial_loan;
