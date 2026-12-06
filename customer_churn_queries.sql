create database telecom_data;
use telecom_data;

-- 1. What is the overall business and customer health?
create view churn_summary as
select count(*) as total_customers ,
sum(Churn_flag) as churned_customers,
count(*)-sum(Churn_flag) as retained_customers,
round(100*sum(Churn_flag)/count(*),2) as churn_rate_percentage,
sum(Total_Charges) as total_revenue,
avg(Monthly_Charges) as avg_monthly_charges,
avg(Tenure_Months) as avg_customer_tenure
from customer_churn;

-- 2. Who are the top 5 highest-value customers?
create view top_5_customer_value as
select Customer_ID, Customer_Name, Customer_Value
from customer_churn
order by Customer_value desc limit 5;

-- 3. Which states generate the highest revenue and have the highest churn?
create view highest_revenue_state_and_highest_churned_state as
select state , sum(Total_Charges) as highest_revenue, sum(Churn_Flag)
from customer_churn
group by state
order by highest_revenue desc;

-- 4. Which payment methods are most used, and what is their churn rate?
create view most_used_payment_method as
select Payment_Method, 
round(100*sum(Churn_Flag)/count(*),2) as churn_rate
from customer_churn
group by Payment_Method
order by churn_rate desc;

-- 5. How many customers use each payment method?
create view customers_payment_method as
select Payment_Method, count(*) as total_customers
from customer_churn
group by Payment_Method
order by total_customers desc;

-- 6. Which subscription plans perform best?
create view best_subscription as
select Subscription_Type, 
Count(*) AS Total_Customers,
Round(Sum(Total_Charges), 2) AS Total_Revenue
from customer_churn
group by Subscription_Type
order by Total_Revenue desc;

-- 7. Are senior customers more likely to churn than adult customers?
create view senior_flag_churn_analysis as
select Senior_flag,
sum(Churn_Flag) as churned_customers,
round(100.0 * SUM(Churn_Flag)/ COUNT(*),2) AS Churn_Rate_Percentage
from customer_churn
group by Senior_flag
order by Churn_Rate_Percentage desc;

-- 8. Which internet service has the highest churn?
create view highest_churn_internet_service as
select Internet_Service, sum(Churn_Flag) as churned_customers,
round(100.0 * SUM(Churn_Flag)/ COUNT(*),2) AS Churn_Rate_Percentage
from customer_churn
group by Internet_Service
order by Churn_Rate_Percentage desc;

-- 9. What is the churn rate by tenure group?
create view churn_rate_by_tenure_group as
select Tenure_group, sum(Churn_Flag) as churned_customers,
round(100.0 * SUM(Churn_Flag)/ COUNT(*),2) AS Churn_Rate_Percentage
from customer_churn
group by Tenure_group
order by Churn_Rate_Percentage desc;

-- 10. What is the average customer value by subscription type?
create view avg_customer_value_by_subscription as
select Subscription_Type, avg(Customer_Value) as avg_customer_value
from customer_churn
group by Subscription_Type
order by avg_customer_value desc;

-- 11. What are the average monthly charges by contract type?
create view avg_monthly_charges_by_contract_type as
select Contract_Type, avg(Monthly_Charges) as avg_monthly_charges
from customer_churn
group by Contract_Type
order by avg_monthly_charges desc;

-- 12. How do customer retention and churn vary among new, short-term, and long-term customers based on their 
-- tenure history?
create view customer_churn_retention_analysis as
select Tenure_group, count(*) as total_customers, sum(Churn_Flag) as Churned_customers,
count(*)-sum(Churn_Flag) as Retained_customers,
round(100.0 * SUM(Churn_Flag)/ COUNT(*),2) AS Churn_Rate_Percentage
from customer_churn
group by Tenure_group
order by Churn_Rate_Percentage desc;

