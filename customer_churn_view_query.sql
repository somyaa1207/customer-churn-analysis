-- 1. What is the overall business and customer health?
SELECT * FROM churn_summary;

-- 2. Who are the top 5 highest-value customers?
SELECT * FROM top_5_customer_value;

-- 3. Which states generate the highest revenue and have the highest number of churned customers?
SELECT * FROM highest_revenue_state_and_highest_churned_state;

-- 4. Which payment methods are most used, and what is their churn rate?
SELECT * FROM most_used_payment_method;

-- 5. How many customers use each payment method?
SELECT * FROM customers_payment_method;

-- 6. Which subscription plans perform best?
SELECT * FROM best_subscription;

-- 7. Are senior customers more likely to churn than adult customers?
SELECT * FROM senior_flag_churn_analysis;

-- 8. Which internet service has the highest churn?
SELECT * FROM highest_churn_internet_service;

-- 9. What is the churn rate by tenure group?
SELECT * FROM churn_rate_by_tenure_group;

-- 10. What is the average customer value by subscription type?
SELECT * FROM avg_customer_value_by_subscription;

-- 11. What are the average monthly charges by contract type?
SELECT * FROM avg_monthly_charges_by_contract_type;

-- 12. How do customer retention and churn vary among new, short-term, and long-term customers based on their tenure history?
SELECT * FROM customer_churn_retention_analysis;