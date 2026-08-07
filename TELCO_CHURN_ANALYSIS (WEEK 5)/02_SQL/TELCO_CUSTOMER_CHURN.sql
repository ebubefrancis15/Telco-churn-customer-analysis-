USE Telco;
SELECT *
FROM telco_churn
LIMIT 10;
SELECT COUNT(*)
FROM telco_churn;
SELECT Max(TotalCharges)
FROM telco_churn;
SELECT COUNT(*) AS customer_churned
FROM telco_churn
WHERE Churn = 'Yes';
SELECT AVG(MonthlyCharges)
FROM telco_churn;

-- DO SENIOR CITIZENS CHURN MORE THAN NON-SENIOR CITIZENS?
SELECT
    SeniorCitizen,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers
FROM telco_churn
GROUP BY SeniorCitizen;

-- THE CHURN RATE GIVES AN ACCURATE VIEW OF WHO CHURNS MORE?
SELECT
    SeniorCitizen,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)
        *100.0/COUNT(*),2
    ) AS Churn_Rate
FROM telco_churn
GROUP BY SeniorCitizen;

-- DO CUSTOMERS WITH PARTNERS CHURN MORE THAN THOSE WITHOUT?
SELECT Partner,
COUNT(*) AS Total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_customers,
ROUND(
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS Partner_Churn_Rate
FROM telco_churn
GROUP BY Partner;

-- WHAT CONTRACT TYPE HAS THE HIGHEST CHURN?
SELECT Contract, 
COUNT(*) AS Total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_customer,
ROUND(
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS contract_type_churnrate
FROM telco_churn
GROUP BY Contract;

-- WHICH INTERNET SERVICE HAS THE HIGHEST CHURN RATE?
SELECT InternetService, 
COUNT(*) AS Total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_customer,
ROUND(
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS Internetservice_churnrate
FROM telco_churn
GROUP BY InternetService;

-- DOES TECH-SUPPORT REDUCE CHURN?
 SELECT TechSupport, 
COUNT(*) AS Total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_customer,
ROUND(
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS Techsupport_churnrate
FROM telco_churn
GROUP BY TechSupport;

-- DOES ONLINE SECURITY REDUCE CHURN?
 SELECT OnlineSecurity, 
COUNT(*) AS Total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_customer,
ROUND(
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS Onlinesecurity_churnrate
FROM telco_churn
GROUP BY OnlineSecurity;

-- DO HIGHER MONTHLY CHARGES INCREASE CHURN?
SELECT
CASE 
WHEN MonthlyCharges < 65 THEN 'lower_charges'
ELSE 'higher_charges' END AS Charge_group,
COUNT(*) AS Customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_customers,
ROUND(
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS Churn_rate
FROM telco_churn
GROUP BY Charge_group;

-- WHAT PAYMENT METHOD HAS THE HIGHEST CHURN RATE?
SELECT PaymentMethod,
COUNT(*) AS Total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_customers,
ROUND(
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS Churn_rate 
FROM telco_churn
GROUP BY PaymentMethod;

-- HIGHEST REVENUE CUSTOMER GROUP(s)?
SELECT
InternetService,
SUM(TotalCharges) AS Revenue
FROM telco_churn
GROUP BY InternetService
ORDER BY Revenue DESC;

SELECT
SeniorCitizen,
SUM(TotalCharges) AS Revenue
FROM telco_churn
GROUP BY SeniorCitizen
ORDER BY Revenue DESC;

SELECT
Dependents,
SUM(TotalCharges) AS Revenue
FROM telco_churn
GROUP BY Dependents
ORDER BY Revenue DESC;


