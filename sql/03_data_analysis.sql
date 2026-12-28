-- 10 products with most generated revenue

SELECT product_id,product,SUM(total) AS total_revenue
FROM cart_products
GROUP BY product_id,product
ORDER BY total_revenue DESC
LIMIT 10;



-- which cart generated the total value

SELECT cart_id,SUM(total) AS total_revenue
FROM cart_products
GROUP BY cart_id
ORDER BY total_revenue DESC
LIMIT 10;


-- 10 products with the highest quantities sold.

SELECT product_id,product, SUM(Quantity) as total_quantity_sold
FROM cart_products
GROUP BY product_id,product
ORDER BY total_quantity_sold DESC
LIMIT 10;


-- check the average cart value

WITH avg_cart AS 
	(
	
		SELECT cart_id, SUM(total) AS total_value
		FROM cart_products
		GROUP BY cart_id
		
	)

		SELECT ROUND(AVG(total_value)) as avg_cart_value
		FROM avg_cart
		
		;

-- which user generated the highest total spending

SELECT user_id ,SUM(Total) AS total_spending
FROM cart_products
GROUP BY user_id
ORDER BY total_spending DESC
LIMIT 5;


--total revenue before discounts compared with revenue after discounts

SELECT SUM(total) AS total_revenue, SUM(Discounted_total) AS total_discounted_revenue
FROM cart_products ;

-- Which five products received the highest total discount amounts


WITH discount_cte AS 
	(
		SELECT product_id,product,ROUND(SUM(Total - Discounted_Total),2) AS total_discount_amount
		FROM cart_products
		GROUP BY product_id,product
 
	)
		SELECT product_id,product,total_discount_amount,
		RANK() OVER(ORDER BY total_discount_amount DESC) AS Ranking
		FROM discount_cte
		ORDER BY Ranking
		LIMIT 5
	;

