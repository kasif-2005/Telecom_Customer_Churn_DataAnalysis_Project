create table churn(
customerID 	varchar(100),
gender	varchar(100),
SeniorCitizen	int,
Partner	varchar(50),
Dependents	varchar(50),
tenure	int,
PhoneService	varchar(50),
MultipleLines	varchar(50),
InternetService	varchar(50),
OnlineSecurity	varchar(50),
OnlineBackup	varchar(50),
DeviceProtection	varchar(50),
TechSupport	varchar(50),
StreamingTV	varchar(50),
StreamingMovies	varchar(50),
Contract	varchar(100),
PaperlessBilling	varchar(50),
PaymentMethod	varchar(50),
MonthlyCharges	numeric(10,5),
TotalCharges	numeric(10,5),
Churn varchar(50)
);

select * from churn;

Count the total number of customers.

-- Find the number of male and female customers.

select gender, count(customerID) as Total_Customers from churn
group by gender;

-- Find how many customers have churned.

select Churn, count(customerID) as Total_Customers from churn
group by Churn;

-- List all unique payment methods.

select distinct(PaymentMethod) as Unique_Payment_Methods from churn;

-- Calculate the average monthly charges.

select round(avg(MonthlyCharges),2) as AVG_Monthly_Charges from churn;

-- Find churn rate by gender.

select gender, Churn,  count(customerID) as Total_Customers from churn
group by gender, Churn;

-- Compare the average tenure of customers who churned vs those who didn’t.

select Churn, round(avg(tenure),2) as AVG_Tenure from churn
group by Churn;

-- Find the top 5 customers with the highest total charges.

select customerID, sum(TotalCharges) as Total_Charges from churn
group by customerID
order by sum(TotalCharges) desc
Limit 5;

-- Compare the average monthly charges by contract type.

select Contract, round(avg(MonthlyCharges),2) as AVG_Monthly_Charges from churn
group by Contract;

-- Show the distribution of Internet Service type among churned customers.

select InternetService, count(*) as Total_Churned from churn
where Churn = 'Yes'
group by InternetService;

-- Find churn rate by tenure group (0–1 year, 1–2 years, 2–4 years, 4+ years).

select 
case
when tenure between 0 and 12 then '0-1 Years'
when tenure between 13 and 24 then '1-2 Years'
when tenure between 25 and 36 then '2-3 Years'
else '4+ Years'
end as Tenure_Group,
round(sum(case when Churn = 'Yes' then 1 else 0 end) * 100.0/count(*),2) as Churn_Rate
from churn
group by Tenure_Group
order by Churn_Rate desc;

-- Analyze the relationship between SeniorCitizen status and churn rate.

select SeniorCitizen, Churn,  count(customerID) as Total_Customers from churn
group by SeniorCitizen, Churn;

-- Identify the most popular payment method among customers who churned.

select PaymentMethod, count(*) as Total from churn
where Churn = 'Yes'
group by PaymentMethod
order by Total desc 
limit 1;

-- Compare average monthly charges between customers with and without dependents.

select Dependents, round(avg(MonthlyCharges),2) as AVG_Monthly_Charges from churn
group by Dependents;

-- Find if customers with multiple services are less likely to churn.

SELECT
  CASE
    WHEN (OnlineSecurity='Yes' OR OnlineBackup='Yes' OR DeviceProtection='Yes' OR TechSupport='Yes') THEN 'Multiple Services'
    ELSE 'Few Services'
  END AS service_category,
  round(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY service_category;

-- Calculate churn rate by contract type.

select Contract, 
round(sum(case when Churn='Yes' then 1 else 0 end)*100/count(*),2) as Churn_Rate
from churn
group by Contract;

-- Find the percentage of customers using paperless billing.

select
round(sum(case when PaperlessBilling='Yes' then 1 else 0 end)*100/count(*),2) as Percent_PaperLessBilling
from churn;

-- Show the average total charges for each payment method.

select PaymentMethod,round(sum(TotalCharges),2) as Total_Charges from churn
group by PaymentMethod
order by sum(TotalCharges) desc;

-- Find which Internet Service type generates the highest average revenue.

select InternetService, round(avg(MonthlyCharges),2) as AVG_Monthly_Charges from churn
group by InternetService
order by avg(MonthlyCharges) desc
limit 1;

-- Determine the top 5 tenure values with the highest churn rate.

select distinct(Churn), tenure from churn
where Churn='Yes'
order by tenure desc 
limit 5;

-- Compare churn rates between customers with and without partners.

select partner,
round(sum(case when Churn='Yes' then 1 else 0 end)*100/count(*),2) as Churn_Rate
from churn
group by partner;

-- Find average monthly charges for customers with and without tech support.

select TechSupport, round(avg(MonthlyCharges),2) as AVG_Monthly_Charges from churn
group by TechSupport;

-- Determine how many customers have multiple lines.

select MultipleLines, count(customerId) as Total_Customer from churn
group by MultipleLines;

-- Find churn rate for customers with and without online security.

select OnlineSecurity,
round(sum(case when Churn='Yes' then 1 else 0 end)*100/count(*),2) as Churn_Rate
from churn
group by OnlineSecurity;

-- Identify the top 3 factors (e.g., contract, payment method, tenure) correlated with churn.

--Contract Correlation With Churn Rate:
select Contract, 
round(sum(case when Churn='Yes' then 1 else 0 end)*100/count(*),2) as Churn_Rate
from churn
group by Contract
order by Churn_Rate desc;

--PaymentMethod Correlation With Churn Rate:
select PaymentMethod,
round(sum(case when Churn='Yes' then 1 else 0 end)*100/count(*),2) as Churn_Rate
from churn
group by PaymentMethod
order by Churn_Rate desc;

--Tenure Correlation With Churn Rate:
select 
case
when tenure between 0 and 12 then '0-1 Years'
when tenure between 13 and 24 then '1-2 Years'
when tenure between 25 and 36 then '2-3 Years'
else '4+ Years'
end as Tenure_Group,
round(sum(case when Churn = 'Yes' then 1 else 0 end) * 100.0/count(*),2) as Churn_Rate
from churn
group by Tenure_Group
order by Churn_Rate desc;

-- Calculate the average tenure by payment method.

select PaymentMethod, round(avg(tenure),2) as AVG_Tenure from churn
group by PaymentMethod
order by avg(tenure) desc;

-- Find the proportion of senior citizens in the total customer base.

select 
round(sum(case when SeniorCitizen=1 then 1 else 0 end)*100/count(*),2) as Senior_citizen_Rate
from churn;

-- Compare churn rate between fiber optic and DSL users.

select InternetService,
round(sum(case when Churn='Yes' then 1 else 0 end)*100/count(*),2) as Churn_Rate
from churn
where InternetService in ('Fiber optic','DSL')
group by InternetService

-- Find customers who have the highest total charges but did not churn.

select customerID, round(sum(TotalCharges),2) as Toal_Charges, Churn from churn
where Churn = 'No'
group by customerID, Churn
order by sum(TotalCharges) desc;

-- Determine the number of customers who have both streaming TV and streaming movies.

select StreamingMovies, StreamingTV, count(customerID) as Total_Customer from churn
where StreamingMovies = 'Yes' and StreamingTV = 'Yes'
group by StreamingMovies, StreamingTV
order by count(customerID) desc 
