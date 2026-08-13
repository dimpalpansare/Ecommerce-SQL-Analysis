CREATE DATABASE Ecommerce_Project;
USE Ecommerce_Project;
CREATE table Ecommerce_data
(
	Index_ID INT PRIMARY KEY,
	product VARCHAR(255),
    category VARCHAR(50),	
    sub_category VARCHAR(50),
    brand	VARCHAR(50),
    sale_price DECIMAL(10,2),
    market_price INT,
    Product_Type	VARCHAR(50),
    rating	DECIMAL(10,2),
    Product_description TEXT
);
SELECT * FROM ecommerce_data;
CREATE table Product_info(Index_ID INT PRIMARY KEY,
	product VARCHAR(255),
    category VARCHAR(50),	
    sub_category VARCHAR(50),
    brand	VARCHAR(50),
    Product_Type	VARCHAR(50),
    Product_description TEXT
);
INSERT INTO Product_info (Index_ID ,product ,category ,	sub_category ,brand	,Product_Type,Product_description )
SELECT
	Index_ID ,
	product ,
    category ,	
    sub_category ,
    brand,
    Product_Type,
    Product_description
    FROM ecommerce_data;
SELECT *FROM Product_info;
CREATE table Pricing (Index_ID INT PRIMARY KEY,
	sale_price DECIMAL(10,2),
    market_price INT,
    rating	DECIMAL(10,2)
);
INSERT INTO Pricing (Index_ID, sale_price , market_price, rating)
SELECT
	Index_ID ,
	sale_price ,
    market_price ,
    rating
    FROM ecommerce_data;
    SELECT *FROM Pricing;
    
    -- 🛒 E-commerce SQL Project Questions
-- Q1 Display all product records.
SELECT *FROM Product_info;
-- Q2 Display all products whose rating is greater than 4.
SELECT * FROM ecommerce_data
WHERE rating>4;
-- Q3 -- Q3 Display all products belonging to the Beauty & Hygiene category.
SELECT *
FROM ecommerce_data
WHERE category='beauty & Hygiene';
-- Q4 Display the top 10 highest-rated products.
SELECT * FROM ecommerce_data
ORDER BY  rating  DESC
Limit 10;
-- Q5 Count the total number of products in each Brand.
SELECT brand,
count(brand) as total_count_brand
FROM ecommerce_data
group by brand;
-- Q6 Find the average Sale Price for each Sub-category.
SELECT sub_category,
       AVG(sale_price) AS avg_sale_price
FROM ecommerce_data
GROUP BY sub_category;
-- Q7 Find the average Rating for each Brand.
SELECT Brand,
avg(rating) as avg_rating
FROM ecommerce_data
GROUP BY BRAND;
-- Q8 Display the top 5 products with the highest Market Price.
SELECT * FROM ecommerce_data
order by market_price DESC
LIMIT 5;
-- Q9 Display Sub-categories having more than 5 products using GROUP BY and HAVING..
SELECT
    sub_category,
    COUNT(*) AS Total_Products
FROM ecommerce_data
GROUP BY sub_category
HAVING COUNT(*) > 5;

-- Q10 Create a new column called Discount by calculating: Market Price − Sale Price
SELECT
Index_ID,
Sale_Price,
Market_Price,
(Market_Price - Sale_Price) AS Discount
FROM ecommerce_data;
-- Q11 Create a new column called Price_Category using CASE:

/*Sale Price < 500 → Budget
Sale Price between 500 and 2000 → Mid Range
Sale Price > 2000 → Premium*/
SELECT
Index_ID,
Sale_Price,
CASE
WHEN Sale_Price < 500 THEN 'Budget'
WHEN Sale_Price BETWEEN 500 AND 2000 THEN 'Mid Range'
ELSE 'Premium'
END AS Price_Category
FROM ecommerce_data;
-- Q12 Display products whose Sale Price is greater than the average Sale Price of all products using a Subquery.
SELECT *
FROM ecommerce_data
WHERE Sale_Price >
(
SELECT AVG(Sale_Price)
FROM ecommerce_data
);
SELECT DISTINCT Product
FROM ecommerce_data;