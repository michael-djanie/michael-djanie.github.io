--Counting the rows

SELECT COUNT(*)
FROM factors;

SELECT COUNT(*)
FROM product;

SELECT COUNT(*)
FROM sales;

--Checking the tables

SELECT * 
FROM sales
LIMIT 10;

SELECT *
FROM product
LIMIT 10;

SELECT *
FROM factors
LIMIT 10;

--Products by category

SELECT productcategory, 
       COUNT(*) AS product_count
FROM product
GROUP BY productcategory;


--INFLATION AND GDP--

--Q1. Which category drops most when inflation rises? 
--I'm comparing sales volume by category and identifying inflation as low vs high to help my classification

SELECT p.productcategory,
       COUNT(CASE WHEN f.inflationrate < 3 THEN 1 END) AS low_inflation_sales,
       COUNT(CASE WHEN f.inflationrate >= 3 THEN 1 END) AS high_inflation_sales,
       COUNT(CASE WHEN f.inflationrate >= 3 THEN 1 END)
         - COUNT(CASE WHEN f.inflationrate < 3 THEN 1 END) AS sales_change
FROM sales s
JOIN product p ON s.productid = p.productid
JOIN factors f ON s.salesdate = f.salesdate
GROUP BY p.productcategory
ORDER BY sales_change;

-- Laptops are the most sensitive to inflation, down by 17 sales when inflation was high, but electronics sales rise. 
-- I recommend that we order fewer laptops when inflation is rising above 3%, 
-- and sell the electronics already in stock first.

--INFLATION AND GDP--

--Question 2: How much cash is tied up in stock during low-GDP months?
--GDP is recorded by day, but the question asks about months. 
--So we first work out the average for each month, then use it. 

WITH monthly_gdp AS (
    SELECT factors_year, factors_month, AVG(gdp) AS avg_gdp
    FROM factors
    GROUP BY factors_year, factors_month
)
SELECT 
	   CASE WHEN m.avg_gdp < (SELECT AVG(gdp) FROM factors) THEN 'Low GDP' 
	   ELSE 'High GDP'
       END AS gdp_level,
       COUNT(DISTINCT (m.factors_year, m.factors_month)) AS months,
       SUM(s.inventoryquantity) AS units_in_stock,
       ROUND(SUM(s.inventoryquantity * s.productcost), 2) AS cash_tied_up
FROM sales s
JOIN monthly_gdp m
  ON s.sales_year = m.factors_year
 AND s.sales_month = m.factors_month
GROUP BY gdp_level
ORDER BY gdp_level;


--PROMOTIONS AND DEMAND--

--Question 3: Do promotions lift sales, or waste budget?
--I compared the volume of non-promoted products with promoted ones 
--Used average sales per product instead.

SELECT p.promotions,
       COUNT(DISTINCT p.productid) AS products,
       COUNT(s.salesid) AS sales_volume,
       ROUND(COUNT(s.salesid) * 1.0 / COUNT(DISTINCT p.productid), 2) AS sales_per_product
FROM product p
JOIN sales s ON p.productid = s.productid
GROUP BY p.promotions
ORDER BY p.promotions;


--PROMOTIONS AND DEMAND--
-- Q4. Are promotions running in slow seasons?
-- Seasonal factor below 1 = slow season, 1 or above = peak

SELECT CASE WHEN f.seasonalfactor < 1 THEN 'Slow season'
            ELSE 'Peak season' END AS season,
       COUNT(CASE WHEN p.promotions = 'Yes' THEN 1 END) AS promoted_sales,
       COUNT(CASE WHEN p.promotions = 'No' THEN 1 END) AS non_promoted_sales,
       ROUND(100.0 * COUNT(CASE WHEN p.promotions = 'Yes' THEN 1 END)
             / COUNT(*), 1) AS promo_share_pct
FROM sales s
JOIN product p ON s.productid = p.productid
JOIN factors f ON s.salesdate = f.salesdate
GROUP BY season
ORDER BY season;

----PROMOTIONS AND DEMAND--

-- Q5. Which categories sell steadily without promotions?
-- Sales per product, promoted vs not, by category

SELECT p.productcategory,
       COUNT(DISTINCT p.productid) AS products,
       COUNT(s.salesid) AS sales,
       ROUND(COUNT(s.salesid) * 1.0 / COUNT(DISTINCT p.productid), 2) AS sales_per_product
FROM product p
JOIN sales s 
ON p.productid = s.productid
WHERE p.promotions = 'No'
GROUP BY p.productcategory
ORDER BY sales_per_product DESC;


-- INVENTORY AND OVERSTOCK--
-- Q6. Which products sit heavily in stock with little to no sales?

SELECT s.productid,
       p.productcategory,
       COUNT(s.salesid) AS sales_volume,
       ROUND(AVG(s.inventoryquantity), 0) AS avg_stock,
       ROUND(AVG(s.inventoryquantity * s.productcost), 2) AS avg_stock_value
FROM sales s
JOIN product p 
ON s.productid = p.productid
GROUP BY s.productid, p.productcategory
HAVING COUNT(s.salesid) = 1
ORDER BY avg_stock_value DESC
LIMIT 10;

-- INVENTORY AND OVERSTOCK--
-- Q7. Which months hold the most unsold stock?

SELECT 
	sales_month,
	TO_CHAR(MIN(salesdate), 'Month') AS month_name,
	SUM(inventoryquantity) AS units_in_stock,
	SUM(inventoryquantity*productcost) AS cash_tied_up
FROM sales
GROUP BY sales_month
ORDER BY units_in_stock DESC
LIMIT 5;


-- INVENTORY AND OVERSTOCK--
-- Q8. Which categories take up the most warehouse space?

SELECT p.productcategory,
       SUM(s.inventoryquantity) AS units_in_stock,
       ROUND(100.0 * SUM(s.inventoryquantity)
             / SUM(SUM(s.inventoryquantity)) OVER (), 1) AS share_of_stock_pct
FROM sales s
JOIN product p ON s.productid = p.productid
GROUP BY p.productcategory
ORDER BY units_in_stock DESC;


--PROFIT MARGIN AND COST
-- Q9. Which expensive categories tie up the most cash when unsold?
-- Expensive = product cost above the overall average

SELECT p.productcategory,
       ROUND(AVG(s.productcost), 2) AS avg_cost,
       SUM(s.inventoryquantity) AS units_in_stock,
       ROUND(SUM(s.inventoryquantity * s.productcost), 2) AS cash_tied_up
FROM sales s
JOIN product p 
ON s.productid = p.productid
WHERE s.productcost > (SELECT AVG(productcost) FROM sales)
GROUP BY p.productcategory
ORDER BY cash_tied_up DESC;

----------











