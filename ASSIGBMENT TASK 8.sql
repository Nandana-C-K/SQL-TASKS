-- Tasks
-- Part A: Exploring the Store
-- 1. You have just connected to the server. List all the databases available on it.
USE ROUTE_MART;
SHOW DATABASES;
-- 2. After running the setup, check which tables exist inside route_mart.
SHOW TABLES FROM ROUTE_MART;
-- 3. Check the structure of the products table: its column names, data types and which column is the key.
DESCRIBE ROUTE_MART.PRODUCTS;
SHOW KEYS FROM ROUTE_MART.PRODUCTS WHERE KEY_NAME ='PRIMARY';
-- 4. Check the structure of the orders table and find out which columns cannot be left empty.
SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = 'ROUTE_MART' AND TABLE_NAME ='ORDERS' AND IS_NULLABLE = 'NO';
-- 5. Display the complete products table.
SELECT * FROM ROUTE_MART.PRODUCTS;
-- 6. Show only the product name, brand and price of every product.
SELECT PRODUCT_NAME, BRAND, PRICE FROM ROUTE_MART.PRODUCTS;
-- 7. Show each product's name along with the price it would have after a flat ₹100 discount.
SELECT PRODUCT_NAME, PRICE, PRICE-100 AS 'DISCOUNTED PRICE' FROM ROUTE_MART.PRODUCTS;
-- 8. Show the customer name, city and amount for every order.
SELECT CUSTOMER_NAME, CITY, AMOUNT FROM ROUTE_MART.ORDERS;
-- Part B: Finding the Right Records
-- 9. List all products in the Electronics category.
SELECT * FROM ROUTE_MART.PRODUCTS WHERE CATEGORY= 'ELECTRONICS';
-- 10. Find the products that cost less than ₹500.
SELECT * FROM ROUTE_MART.PRODUCTS WHERE PRICE<500;
-- 11. Find Logitech products that cost more than ₹1,000.
SELECT * FROM ROUTE_MART.PRODUCTS WHERE BRAND = 'LOGITECH' AND PRICE>1000;
-- 12. Show products that belong to either the Clothing or Home category.
SELECT * FROM ROUTE_MART.PRODUCTS WHERE CATEGORY IN ('CLOTHING','HOME');
-- 13. Show every product except those in Grocery.
SELECT * FROM ROUTE_MART.PRODUCTS  WHERE CATEGORY <> 'GROCERY';
-- 14. Find Electronics products that are rated above 4.2 and have fewer than 100 units in stock.
SELECT * FROM ROUTE_MART.PRODUCTS WHERE CATEGORY = 'ELECTRONICS' AND RATING >4.2 AND STOCK <100;
-- 15. Show products priced between ₹500 and ₹2,000.
SELECT * FROM ROUTE_MART.PRODUCTS WHERE PRICE BETWEEN 500 AND 2000;
-- 16. Show products made by Logitech, Puma, Prestige or Philips.
SELECT * FROM ROUTE_MART.PRODUCTS WHERE BRAND IN ('LOGITECH', 'PUMA', 'PRESTIGE', 'PHILIPS');
-- 17. Find delivered orders from Kochi or Chennai where the amount is above ₹1,500.
SELECT * FROM ROUTE_MART.ORDERS WHERE STATUS = 'DELIVERED' AND CITY IN ('KOCHI', 'CHENNAI') AND AMOUNT >1500;
-- 18. Find orders paid by UPI or Card with an amount between ₹1,000 and ₹3,000.
SELECT * FROM ROUTE_MART.ORDERS WHERE PAYMENT_MODE IN ('UPI', 'CARD') AND AMOUNT BETWEEN 1000 AND 3000;
-- 19. Show all orders that were not delivered.
SELECT * FROM ROUTE_MART.ORDERS WHERE STATUS <> 'DELIVERED';
-- 20. Show orders placed between 1 February 2025 and 31 March 2025.
SELECT * FROM ROUTE_MART.ORDERS WHERE ORDER_DATE BETWEEN '2025-02-01' AND '2025-03-31'; 
-- 21. Show the orders placed by Arun Kumar, Meera Nair or Neha Sharma.
SELECT * FROM ROUTE_MART.ORDERS WHERE CUSTOMER_NAME IN ('ARUN KUMAR', 'MEERA NAIR' 'NEHA SHARMA');
-- 22. Find orders that were neither cancelled nor returned, with a quantity of at least 2, and not from Kochi.
SELECT * FROM ROUTE_MART.ORDERS WHERE STATUS NOT IN ('CANCELLED', 'RETURNED') AND QUANTITY >=2 AND CITY <>'KOCHI';
-- Part C: Sorting and Top Lists
-- 23. Show all products from the most expensive to the cheapest.
SELECT * FROM ROUTE_MART.PRODUCTS ORDER BY PRICE DESC;
-- 24. Show products arranged by category from A to Z, and within each category, the highest rated first.
SELECT * FROM ROUTE_MART.PRODUCTS ORDER BY CATEGORY ASC , RATING DESC;
-- 25. Show the 5 most expensive products.
SELECT * FROM ROUTE_MART.PRODUCTS ORDER BY PRICE DESC LIMIT 5 ;
-- 26. Show the 3 cheapest Electronics products.
SELECT * FROM ROUTE_MART.PRODUCTS WHERE CATEGORY = 'ELECTRONICS' ORDER BY PRICE ASC LIMIT 3;

-- Route Upskill Academy | SQL Assignment: Route Mart Retail Database Page 3
-- 27. Show the 5 products with the highest stock, along with their names and stock.
SELECT PRODUCT_NAME, STOCK FROM ROUTE_MART.PRODUCTS ORDER BY STOCK DESC LIMIT 5;
-- 28. Show the 5 most recent orders.
SELECT * FROM ROUTE_MART.ORDERS ORDER BY ORDER_DATE DESC LIMIT 5;
-- 29. Show the 3 largest delivered orders by amount.
SELECT * FROM ROUTE_MART.ORDERS WHERE STATUS ='DELIVERED' ORDER BY AMOUNT DESC LIMIT 3;
-- Part D: Business Numbers
-- 30. How many products does the store sell?
SELECT COUNT(*) AS 'TOTAL PRODUCTS' FROM ROUTE_MART.PRODUCTS;
-- 31. How many orders have been placed so far?
SELECT COUNT(*) AS 'TOTAL ORDERS' FROM ROUTE_MART.ORDERS;
-- 32. What is the total amount earned from delivered orders?
SELECT SUM(AMOUNT) AS ' TOTAL EARNED' FROM ROUTE_MART.ORDERS WHERE STATUS ='DELIVERED';
-- 33. What is the average price of products in the Home category?
SELECT AVG(PRICE) AS 'AVERAGE PRICE' FROM ROUTE_MART.PRODUCTS WHERE CATEGORY = 'HOME';
-- 34. What are the highest and lowest prices in the Clothing category?
SELECT MAX(price) AS highest_price, MIN(price) AS lowest_price FROM route_mart.products WHERE category = 'Clothing';
-- 35. How many units are in stock across all products?
SELECT SUM(STOCK) AS 'TOTAL STOCK' FROM ROUTE_MART.PRODUCTS;
-- 36. What is the average rating of Electronics products?
SELECT AVG(RATING) AS 'AVERAGE RATING' FROM ROUTE_MART.PRODUCTS WHERE CATEGORY = 'ELECTRONICS';
-- 37. For orders from Bengaluru, find how many there are and the total amount.
SELECT COUNT(*) AS 'TOTAL AMOUNT' FROM ROUTE_MART.ORDERS WHERE CITY = 'BANGALURU';
-- 38. How many units were ordered in total through UPI payments?
SELECT SUM(QUANTITY) AS'TOTAL UNITS' FROM ROUTE_MART.ORDERS WHERE PAYMENT_MODE = ' UPI ';
-- Part E: Summaries and Reports
-- 39. Show how many products are in each category.
SELECT CATEGORY, COUNT(*) AS TOTAL_PRODUCTS FROM ROUTE_MART.PRODUCTS GROUP BY CATEGORY;
-- 40. Show the average product price in each category.
SELECT CATEGORY, AVG(PRICE) AS AVERAGE_PRICE FROM ROUTE_MART.PRODUCTS GROUP BY CATEGORY;
-- 41. Show the highest and lowest priced product in each category.
SELECT CATEGORY, MAX(PRICE) AS 'HIGHEST PRICE', MIN(PRICE) AS 'LOWEST PRICE' FROM ROUTE_MART.PRODUCTS GROUP BY CATEGORY;
-- 42. Show the total stock available in each category.
SELECT CATEGORY, SUM(STOCK) AS 'TOTAL STOCK' FROM  ROUTE_MART.PRODUCTS GROUP BY CATEGORY;
-- 43. Show how many orders came from each city.
SELECT CITY, COUNT(*) AS 'TOTAL ORDERS' FROM ROUTE_MART.ORDERS GROUP BY CITY;
-- 44. Show the total amount of delivered orders for each city.
SELECT CITY, SUM(AMOUNT) AS'TOTAL AMOUNT' FROM ROUTE_MART.ORDERS WHERE STATUS = 'DELIVERED' GROUP BY CITY;
-- 45. For each payment mode, show the number of orders and the total amount.
SELECT PAYMENT_MODE, COUNT(*) AS TOTAL_ORDERS, SUM(AMOUNT) AS TOTAL_AMOUNT FROM ROUTE_MART.ORDERS GROUP BY PAYMENT_MODE;
-- 46. Show how many orders are in each status (delivered, shipped, cancelled, returned). 
SELECT STATUS, COUNT(*) AS TOTAL_ORDERS FROM ROUTE_MART.ORDERS GROUP BY STATUS;
-- 47. Show each customer's total spending, with the biggest spender first.
SELECT CUSTOMER_NAME, SUM(AMOUNT) AS TOTAL_SPENDING FROM ROUTE_MART.ORDERS GROUP BY CUSTOMER_NAME ORDER BY TOTAL_SPENDING DESC;
-- 48. Show the 3 cities with the most delivered orders, highest first.
SELECT CITY, COUNT(*) AS TOTAL_ORDERS FROM ROUTE_MART.ORDERS WHERE STATUS = 'DELIVERED' GROUP BY CITY ORDER BY TOTAL_ORDERS DESC LIMIT 3;
-- 49. For each category, show the total units sold in delivered orders, from highest to lowest.
SELECT CATEGORY, SUM(QUANTITY) AS TOTAL_UNITS FROM ROUTE_MART.ORDERS WHERE STATUS = 'DELIVERED' GROUP BY CATEGORY ORDER BY TOTAL_UNITS DESC;
-- 50. Considering only Kochi and Trivandrum orders, show the total amount for each payment mode.
SELECT PAYMENT_MODE, SUM(AMOUNT) AS TOTAL_AMOUNT FROM ROUTE_MART.ORDERS WHERE CITY IN ('Kochi', 'Trivandrum') GROUP BY PAYMENT_MODE;