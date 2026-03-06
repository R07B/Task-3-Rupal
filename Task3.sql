1. Monthly Performance Analysis:
   SELECT
       YEAR(order_date) AS Year,
       MONTH(order_date) AS Month,
       SUM(Sales) AS Monthly_sales,
       SUM(Profit) AS Monthly_profit
  FROM orders
  GROUP BY Year,Month
  ORDER BY Year,Month;

2. Growth rate calculation:
SELECT
     t1.Month,
     t1.Monthly_sales,
     (t1.Monthly_sales - t2.Monthly_sales)/ t2.Monthly_sales * 100 AS growth_percentage
   FROM
     (SELECT MONTH(order_date) AS Month,
        SUM(sales) AS Monthly_sales
     FROM orders
     GROUP BY Month) t1
  JOIN
     (SELECT Month(order_date) AS Month,
        SUM(sales) AS Monthly_sales
     FROM orders
     GROUP BY Month) t2
  ON t1.Month = t2.Month + 1;

3. Using case:
SELECT
     order_id,
     sales,
     CASE
        WHEN sales>1000 THEN 'high value'
        WHEN sales BETWEEN 500 AND 1000 THEN 'medium value'
        ELSE 'low value'
     END AS Order_type
   FROM orders;

4. Underperforming regions:
SELECT c.market,
      SUM(o.profit) AS Total_profit
   FROM orders o
   JOIN customers c
   ON o.customer_id = c.customer_id
   GROUP BY c.market
   HAVING Total_profit < 10000;