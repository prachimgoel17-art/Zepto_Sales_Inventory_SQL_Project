drop table if exists zepto;

create table zepto_v2(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
OutOfStock BOOLEAN,
quantity INTEGER
)

#data exploration

SELECT COUNT(*) FROM zepto_v2;

SELECT * FROM zepto_v2;
SHOW TABLES;
SELECT * FROM zepto_v2;
SELECT COUNT(*) FROM zepto_v2;

SELECT * FROM zepto_v2
WHERE name IS NULL or category IS NULL or
mrp IS NULL or
discountPercent IS NULL or
availableQuantity IS NULL or
discountedSellingPrice IS NULL or
weightInGms IS NULL or
outOfStock IS NULL or
quantity IS NULL;

SELECT DISTINCT category FROM  zepto_v2 ORDER BY category;
SELECT DISTINCT name FROM  zepto_v2 ORDER BY name;
SELECT outOfStock, COUNT(*) FROM  zepto_v2 GROUP BY outOfStock;

SELECT name, COUNT(*) as "no of pro" FROM zepto_v2 GROUP BY name
HAVING COUNT(quantity) >=1 ORDER BY count(quantity) DESC; 


# data cleaning product with 0 mrp
SELECT * FROM zepto_v2
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto_v2
WHERE mrp = 0 or discountedSellingPrice = 0;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM zepto_v2
WHERE mrp = 0 OR discountedSellingPrice = 0;
SET SQL_SAFE_UPDATES = 1;

SELECT COUNT(*)
FROM zepto_v2
WHERE mrp = 0 OR discountedSellingPrice = 0;

#convert paisa to rupees

UPDATE zepto_v2 
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;
SET SQL_SAFE_UPDATES = 0;
UPDATE zepto_v2 
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

SELECT  mrp, discountedSellingPrice FROM zepto_v2;
Select * from zepto_v2;


#Real world based problem 
#1.Find top 10 best value product based on DiscountPercentage
SELECT DISTINCT name,mrp,discountPercent
FROM zepto_v2
ORDER BY discountPercent DESC
LIMIT 10;

#2.What are the product with high mrp but out of stock
SELECT DISTINCT name, mrp
FROM zepto_v2 
WHERE outOfStock = TRUE and mrp >100
ORDER BY mrp DESC;

SELECT outOfStock, mrp, COUNT(*)
FROM zepto_v2
GROUP BY outOfStock, mrp
ORDER BY mrp DESC
LIMIT 20;

#3.Calculate estimated revenue for each category
SELECT category,
SUM(discountedSellingPrice * availableQuantity) as total_revenue
FROM zepto_v2
GROUP BY category
ORDER BY total_revenue;

#4.find all the product where mrp is greater than 500 and discount is less
#than 10%

select name, mrp
from zepto_v2 
where mrp > 500 and discountPercent < 10
order by mrp desc, discountPercent desc limit 10;

#5.identify the top 5 categories offering the highest average discount percentage
select category, 
round(avg(discountPercent),2) as avg_dis
from zepto_v2 group by category 
order by avg_dis desc
limit 5;
select * from zepto_v2;
#6.find the price per gram for product above 100gm an dsort by best values.
SELECT DISTINCT
    name,
    weightInGms,
    discountedSellingPrice,
    ROUND(discountedSellingPrice / weightInGms, 2) AS price_per_gm
FROM zepto_v2
WHERE weightInGms > 100
ORDER BY price_per_gm ASC;

#7.group the product into category like low, medium, bulk
select distinct name, weightInGms,
Case when weightInGms < 1000 then 'Low'
     when weightINGms < 5000 then 'Medium'
	 else 'Bulk'
     end as weight_category
from zepto_v2;
 
 #8.what is the total inventory weight per category
 select category,
 sum(weightInGms * availableQuantity) as total_weight
 from zepto_v2
 group by category
 order by total_weight;
 
 
 #Project ends here....