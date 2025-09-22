create database churn;
use churn;

create table churn (
customerID  varchar(100) Primary key,
Gender varchar(20),
SeniorCitizen INT,
Partner varchar(100),
Dependents varchar(50),
Tenure INT,
PhoneService varchar(50),
MultipleLines varchar(200),
InternetService varchar(50),
OnlineSecurity varchar(50),
OnlineBackup varchar(50),
DeviceProtection varchar(50),
TechSupport varchar(50),
StreamingTV varchar(50),
StreamingMovies varchar(50),
Contract varchar(50),
PaperlessBilling varchar(50),
PaymentMethod varchar(50),
MonthlyCharges DECIMAL(10,4),
TotalCharges DECIMAL(10,4),
numAdminTickets INT,
numTechTickets INT,
Churn_Flag varchar(50)
);


-- 1 -- Retrieve all customer details who have churned
select * from churn
where Churn_Flag = "Yes"; 


-- 2 -- Find the total number of customers grouped by gender
select Gender , COUNT(*) as total_customers
from churn
group by Gender;


-- 3 -- List customers who have tenure greater than 24 month and on a two - year contract
select customerID , Tenure , Contract
from churn
where Tenure > 24 AND Contract = 'Two Year'; 

-- 4 -- Find the average Monthly Charges for Churned vs Non churned Customer
select Churn_flag, avg(MonthlyCharges) AS avg_monthly_charges
from churn
group by Churn_flag;

-- 5 -- Count how many Customer use fiber optic Internet Service an have churned
select count(*) as churned_fiber_customers
from churn
where InternetService = "fiber optic" and Churn_flag = "Yes"; 


-- 6 -- Find top 5 Customers who paid the highest Total charges
select customerID as Customers , TotalCharges
from churn
order by TotalCharges 
DESC
LIMIT 5;

-- 7 -- Find churnrate (%) for each contact type
select
Contract ,
round(100.0*sum(case when Churn_Flag="Yes" then 1 else 0 end)/ count(*),2) as churn_rate_present
from 
churn
group by
Contract;


-- 8 -- Check if senior citizens are more likely to churn compared to non-senior Citizens
SELECT SeniorCitizen,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn_Flag= 'Yes' THEN 1 ELSE 0 END) AS
churned_customers,
ROUND(
100.0 * SUM(CASE WHEN Churn_Flag = 'Yes' THEN 1 ELSE 0 END)/
COUNT(*),2) AS 
churn_rate_percent
 FROM churn 
group by  
seniorcitizen;

-- 9 -- Find the most common Payment Method among Churned customers
select
PaymentMethod,
count(*) AS churned_count
from
churn
where Churn_Flag ="Yes"
group by PaymentMethod
order by churned_count
desc
limit 1;

-- 10--Find correlation between number of tech tickets and churn.


SELECT numTechTickets,
COUNT(*) AS total_customers,
sum(CASE WHEN Churn_Flag = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(100.0 * sum(case when Churn_Flag = 'yes' then 1 else 0 end) / count(*),2) as Churn_rate_percentage
from churn
group by numTechTickets
order by numTechtickets;



