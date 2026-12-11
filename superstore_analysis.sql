SELECT Region, 
       ROUND(SUM(Sales), 2) AS total_sales
FROM sales
GROUP BY Region
ORDER BY total_sales DESC;

SELECT `Product Name`, 
       ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY `Product Name`
ORDER BY total_profit DESC
LIMIT 5;

SELECT DATE_FORMAT(STR_TO_DATE(`Order Date`, '%m/%d/%Y'), '%Y-%m') AS `year_month`,
       ROUND(SUM(Sales), 2) AS total_sales
FROM sales
GROUP BY `year_month`
ORDER BY `year_month`;

SELECT Discount, 
       ROUND(AVG(Profit), 2) AS avg_profit,
       ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Discount
ORDER BY Discount ASC;

