

-- 06_PostgreSQL_Analysis.sql

---------- Section 1 — Executive Business KPIs ------------

-- Q1. How is RetailMart performing overall in terms of Orders, Sales, Cost, Profit, and Profit Margin?

 SELECT count(DISTINCT order_id) AS  total_orders,
        sum(sales) AS total_sales,
 		sum(cost) AS total_cost,
 		sum(profit) AS total_profit,
		round(sum(profit)/sum(sales)*100,2) AS overall_profit_margin
 FROM sales_view;

-- Q2. Analyze the Sales and Profit contribution of each product category to identify RetailMart's top-performing categories.

SELECT category,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
 FROM sales_view 
 GROUP BY category
 ORDER BY total_sales DESC ;


-- Q3. Analyze the  Profit contribution of each brand to identify RetailMart's highest-performing brands.

SELECT brand, 
         sum(profit) AS total_profit
FROM sales_view
GROUP BY brand
ORDER BY total_profit DESC ;



-------- Section 2 — Customer Performance Analytics -----------

-- Q4 Who are the Top 10 customers by total profit?

 SELECT customer_name,
               sum(profit) AS total_profit
 FROM orders_products_customers_view
 GROUP BY customer_name
 ORDER BY total_profit DESC
 LIMIT 10 ;


-- Q5. Analyze the Revenue and Profit contribution of each customer segment.

SELECT segment,
              sum(sales) AS total_revenue,
   			  sum(profit) AS total_profit
 FROM orders_products_customers_view
 GROUP BY segment
 ORDER BY total_revenue DESC;	


-- Q6. Analyze Revenue performance across cities and regions to identify RetailMart's highest-performing markets.

 SELECT city, region,
                sum(sales) AS total_revenue
					  
 FROM orders_products_customers_view
 GROUP BY city, region
 ORDER BY total_revenue DESC;
 

-------- Section 3 — Operational Performance ---------

-- Q7. Which products experience the highest number of customer returns?
SELECT  product_name,
                  count(return_id) AS total_customer_returns
FROM returns_analysis_view
GROUP BY product_name
ORDER BY total_customer_returns DESC;

-- Q8. What are the most common reasons for product returns?

SELECT reason,
           count(return_id) AS total_returns_by_reasons
FROM returns_analysis_view
GROUP BY reason
ORDER BY total_returns_by_reasons DESC; 

-- Q9. Which products require immediate replenishment based on current inventory levels?

SELECT product_name
FROM inventory_status_view
WHERE stock < reorder_level;


--------- Section 4 — Advanced SQL Analytics ------------

-- Q10. Rank products by Profit within each product category.

SELECT category,
       product_name, 
           sum(profit) AS total_profit,
		   DENSE_RANK()OVER(PARTITION BY category ORDER BY  sum(profit) DESC ) AS ranks
FROM orders_products_customers_view
GROUP BY category, product_name ; 
				

-- Q11. Identify the highest-selling product in each product category based on the total quantity sold.

WITH high_selling_products AS (
           SELECT category,
                  product_name, 
                     sum(quantity) AS units_sold,
		             DENSE_RANK()OVER(PARTITION BY category ORDER BY  sum(quantity)  DESC ) AS ranks
			FROM orders_products_customers_view
			GROUP BY category, product_name)
SELECT category,product_name,units_sold,ranks
FROM high_selling_products
WHERE ranks = 1
ORDER BY units_sold DESC;

-- Q12. Analyze cumulative Sales performance over time.

SELECT EXTRACT(YEAR FROM order_date) AS sales_year,
       TO_CHAR(order_date, 'Month') AS month_name,
       EXTRACT(MONTH FROM order_date) AS month_no,
       SUM(sales) AS total_sales,
       SUM(SUM(sales)) OVER (ORDER BY EXTRACT(YEAR FROM order_date),
	                                 EXTRACT(MONTH FROM order_date)) AS running_total_sales
FROM orders_products_customers_view
GROUP BY EXTRACT(YEAR FROM order_date),EXTRACT(MONTH FROM order_date), TO_CHAR(order_date, 'Month')
ORDER BY sales_year,month_no;


----------- Section 5 — Strategic Business Insights ------------

-- Q13. Which customers generate above-average Sales compared to the overall customer base?

WITH customer_sales AS (
		SELECT customer_name,
			   SUM(sales) AS total_sales
		FROM orders_products_customers_view
		GROUP BY customer_name
		)
SELECT customer_name, total_sales
FROM customer_sales
WHERE total_sales > (SELECT AVG(total_sales) FROM customer_sales)
ORDER BY total_sales DESC;


-- Q14. Identify the Top  profitable product categories and their overall Profit contribution.

WITH profitable_products AS (
                   SELECT category,
				             sum(profit) AS overall_profit
				  FROM orders_products_customers_view
				  GROUP BY category
				  ORDER BY overall_profit DESC
                  )
SELECT category , overall_profit
FROM profitable_products;

-- Q15. Prepare an Executive Business Performance Report summarizing RetailMart's key operational and financial KPIs.

SELECT 
     COUNT(DISTINCT customer_id) AS total_customers,
	 count(DISTINCT order_id) AS total_orders,
	 sum(quantity) AS total_products_sold,
	 sum(sales) AS total_sales,
	 sum(cost) AS total_cost,
	 sum(profit) AS total_profit,
	round(sum(profit)/sum(sales)*100,2) AS overall_profit_margin,
	round(avg(discount),2) AS average_discount,
	round( SUM(sales) / COUNT(DISTINCT order_id),2) AS average_order_value

FROM orders_products_customers_view;

-- Q16 — Calculate monthly total sales and compare each month's sales with the previous month's sales.

SELECT EXTRACT(YEAR FROM order_date) AS sales_year,
       TO_CHAR(order_date, 'Month') AS month_name,
       EXTRACT(MONTH FROM order_date) AS month_no,
       SUM(sales) AS monthly_sales,
       LAG(SUM(sales)) OVER (ORDER BY 
	                            EXTRACT(YEAR FROM order_date),
	                            EXTRACT(MONTH FROM order_date)) AS previous_month_sales
FROM sales_view
GROUP BY EXTRACT(YEAR FROM order_date),TO_CHAR(order_date, 'Month'),EXTRACT(MONTH FROM order_date)
ORDER BY sales_year,month_no;


-- Q17 — Calculate monthly total profit and display the following month's profit beside the current month's profit.

SELECT EXTRACT(YEAR FROM order_date) AS profit_year,
       TO_CHAR(order_date, 'Month') AS month_name, 
       EXTRACT(MONTH FROM order_date) AS month_no,
       SUM(profit) AS monthly_profit,
       LEAD(SUM(profit)) OVER (ORDER BY 
	                              EXTRACT(YEAR FROM order_date),
								  EXTRACT(MONTH FROM order_date)) AS  next_month_profit
FROM sales_view
GROUP BY EXTRACT(MONTH FROM order_date), EXTRACT(YEAR FROM order_date),TO_CHAR(order_date,'Month')
ORDER BY profit_year,month_no;