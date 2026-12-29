use bindeshwari_interiors;
show tables;

CREATE USER 'abc_project'@'localhost'
IDENTIFIED BY 'Sattam@12345';

GRANT ALL PRIVILEGES
ON abc_interior_analysis.*
TO 'abc_project'@'localhost';

FLUSH PRIVILEGES;
SELECT CURRENT_USER();

GRANT ALL PRIVILEGES
ON bindeshwari_interiors.*
TO 'abc_project'@'localhost';
SHOW GRANTS FOR 'abc_project'@'localhost';

SHOW TABLES;

SELECT COUNT(*) FROM business_data;
SELECT COUNT(*) FROM top_cities;
SELECT COUNT(*) FROM furniture_data;

show tables;

DESCRIBE business_data;

DESCRIBE top_cities;

DESCRIBE furniture_data;


#Query 1: Business performance by work category
SELECT
    Work_Category,
    COUNT(DISTINCT Project_or_Order_Name) AS Total_Orders,
    SUM(Actual_Agreed_Amount_INR) AS Agreed_Order_Value,
    SUM(Total_Received_INR) AS Amount_Collected,
    SUM(Actual_Agreed_Amount_INR - Total_Received_INR)
        AS Outstanding_Amount
FROM business_data
GROUP BY Work_Category
ORDER BY Agreed_Order_Value DESC;

#Query 2: Lead-source analysis
SELECT
    Lead_Source,
    COUNT(DISTINCT Project_or_Order_Name) AS Total_Orders,
    SUM(Actual_Agreed_Amount_INR) AS Agreed_Order_Value
FROM business_data
GROUP BY Lead_Source
ORDER BY Agreed_Order_Value DESC;

#Query 3: Top five cities by population
SELECT
    city,
    state,
    population_2026,
    Population_Millions,
    population_density_people_per_km2
FROM top_cities
ORDER BY population_2026 DESC
LIMIT 5;


#Query 4: Furniture competitor price analysis
SELECT
    Product,
    COUNT(*) AS Total_Listings,
    COUNT(DISTINCT Brand_Source) AS Competitor_Count,
    MIN(Price) AS Minimum_Price,
    MAX(Price) AS Maximum_Price,
    ROUND(AVG(Price), 2) AS Average_Price
FROM furniture_data
GROUP BY Product
ORDER BY Average_Price DESC;

use bindeshwari_interiors;
show tables;

SELECT @@hostname AS Server_Name, @@version AS MySQL_Version;
status;
SHOW VARIABLES WHERE Variable_name IN ('hostname', 'port', 'version', 'datadir');
show tables;

SELECT User, Host
FROM mysql.user
WHERE User = 'abc_project';

ALTER USER 'abc_project'@'localhost'
IDENTIFIED BY 'Sattam@123';
GRANT ALL PRIVILEGES
ON bindeshwari_interiors.*
TO 'abc_project'@'localhost';

CREATE USER IF NOT EXISTS
'abc_project'@'127.0.0.1'
IDENTIFIED BY 'Sattam@123!';

GRANT SELECT
ON bindeshwari_interiors.*
TO 'abc_project'@'127.0.0.1';

SELECT User, Host
FROM mysql.user
WHERE User = 'abc_project';

RENAME USER
'abc_project'@'localhost'
TO 'bindeshwari_analyst'@'localhost',

'abc_project'@'127.0.0.1'
TO 'bindeshwari_analyst'@'127.0.0.1';

ALTER USER
'bindeshwari_analyst'@'localhost'
IDENTIFIED BY 'Sattam@123';

ALTER USER
'bindeshwari_analyst'@'127.0.0.1'
IDENTIFIED BY 'Sattam@123';