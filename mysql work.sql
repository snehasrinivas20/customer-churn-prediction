
CREATE DATABASE churn_db; 
USE churn_db;  

CREATE TABLE telco_churn_7k ( 
customerID VARCHAR(20) PRIMARY KEY, 
gender VARCHAR(10), 
SeniorCitizen INT, 
Partner VARCHAR(5),     Dependents 
VARCHAR(5), 
tenure INT, 
PhoneService VARCHAR(10), 
MultipleLines VARCHAR(30), 
InternetService VARCHAR(20), 
OnlineSecurity VARCHAR(30), 
OnlineBackup VARCHAR(30), 
DeviceProtection VARCHAR(30), 
TechSupport VARCHAR(30), 
StreamingTV VARCHAR(30), 
StreamingMovies VARCHAR(30), 
Contract VARCHAR(30), 
PaperlessBilling VARCHAR(10),     PaymentMethod 
VARCHAR(50), 
MonthlyCharges FLOAT, 
TotalCharges FLOAT, 
Churn VARCHAR(5) 
); 

SELECT * FROM telco_churn_7k LIMIT 10; 
SELECT COUNT(*) FROM telco_churn_7k; 
DESCRIBE telco_churn_7k; 

SELECT Churn, COUNT(*) AS Total_Customers
FROM telco_churn_7k
GROUP BY Churn; 
SELECT 
Churn, 
COUNT(*)*100.0/(SELECT COUNT(*) FROM telco_churn_7k) AS Churn_Percentage 
FROM telco_churn_7k 
GROUP BY Churn; 

SELECT gender, Churn, COUNT(*) AS Total 
FROM telco_churn_7k 
GROUP BY gender, Churn; 
SELECT SeniorCitizen, Churn, COUNT(*) AS Total_Customers 
FROM telco_churn_7k 
GROUP BY SeniorCitizen, Churn; 

SELECT Contract, Churn, COUNT(*) AS Total 
FROM telco_churn_7k 
GROUP BY Contract, Churn; 
SELECT Contract, 
COUNT(*) AS TotalCustomers, 
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS ChurnedCustomers, 
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) 
AS ChurnPercent 
FROM telco_churn_7k 
GROUP BY Contract;  
 SELECT Churn, 
AVG(MonthlyCharges) AS Avg_Monthly_Bill 
FROM telco_churn_7k 
GROUP BY Churn; 
SELECT Churn, 
AVG(tenure) AS Avg_Tenure 
FROM telco_churn_7k 
GROUP BY Churn; 


SELECT Churn, 
AVG(MonthlyCharges) AS Avg_Monthly_Bill 
FROM telco_churn_7k 
GROUP BY Churn; 
SELECT Churn, 
AVG(tenure) AS Avg_Tenure 
FROM telco_churn_7k 
GROUP BY Churn;


SELECT InternetService, Churn, COUNT(*) AS Total 
FROM telco_churn_7k 
GROUP BY InternetService, Churn; 
SELECT TechSupport, Churn, COUNT(*) AS Total 
FROM telco_churn_7k 
GROUP BY TechSupport, Churn; 

SELECT PaymentMethod,   
COUNT(*) AS TotalCustomers, 
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS ChurnedCustomers, 
ROUND( 
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) 
,2) AS ChurnRatePercent 
FROM telco_churn_7k 
GROUP BY PaymentMethod 
ORDER BY ChurnRatePercent DESC; 


CREATE VIEW High_Risk_Customers AS 
SELECT customerID, MonthlyCharges, tenure, Contract, Churn 
FROM telco_churn_7k 
WHERE MonthlyCharges > 80 
AND tenure < 12 
AND Churn = 'Yes'; 
SELECT * FROM High_Risk_Customers LIMIT 10; 

SELECT  ROUND( 
(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)),2 
) AS ChurnRate 
FROM telco_churn_7k; 


CREATE TABLE churn_alerts ( 
CustomerID VARCHAR(20), 
Churn_Probability FLOAT, 
Risk_Level VARCHAR(20) 
); 
SELECT * FROM churn_alerts; 
SELECT Risk_Level, COUNT(*) 
FROM churn_alerts 
GROUP BY Risk_Level;