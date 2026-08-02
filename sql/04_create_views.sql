
-- RetailMart Sales Analytics
----- create_views.sql


--=-- 1. Customer Orders View---

CREATE OR REPLACE VIEW customer_orders_view AS
SELECT
    o.order_id, o.order_date, o.quantity, o.discount, o.payment_method,

    c.customer_id, c.customer_name, c.gender, c.age, c.city, c.state, c.region, c.segment

FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;


----- 2. Sales View-----

CREATE OR REPLACE VIEW sales_view AS
SELECT

    o.order_id, o.order_date, o.quantity, o.discount,

    p.product_id, p.product_name, p.category, p.sub_category, p.brand,

    p.cost_price, p.selling_price,

    ROUND( p.selling_price * (1 - o.discount / 100.0),2) AS discounted_price,

    ROUND( o.quantity * p.selling_price * (1 - o.discount / 100.0), 2) AS sales,

    ROUND( o.quantity * p.cost_price, 2) AS cost,

    ROUND((o.quantity * p.selling_price * (1 - o.discount / 100.0)) -(o.quantity * p.cost_price), 2 ) AS profit

FROM orders o
JOIN products p ON o.product_id = p.product_id;


---- 3. Orders Products Customers View----

CREATE OR REPLACE VIEW ORDERS_PRODUCTS_CUSTOMERS_VIEW AS
SELECT
	O.ORDER_ID, O.ORDER_DATE, O.QUANTITY, O.DISCOUNT, O.PAYMENT_METHOD,
	
	C.CUSTOMER_ID, C.CUSTOMER_NAME, C.GENDER, C.AGE, C.CITY, C.STATE, C.REGION, C.SEGMENT,
	
	P.PRODUCT_ID, P.PRODUCT_NAME, P.CATEGORY, P.SUB_CATEGORY, P.BRAND, P.COST_PRICE, P.SELLING_PRICE,
	
	ROUND(P.SELLING_PRICE * (1 - O.DISCOUNT / 100.0), 2) AS DISCOUNTED_PRICE,
	
	ROUND( O.QUANTITY * P.SELLING_PRICE * (1 - O.DISCOUNT / 100.0), 2) AS SALES,
	
	ROUND(O.QUANTITY * P.COST_PRICE, 2) AS COST,
	ROUND(( O.QUANTITY * P.SELLING_PRICE * (1 - O.DISCOUNT / 100.0)) - (O.QUANTITY * P.COST_PRICE), 2) AS PROFIT
	
FROM
	ORDERS O
	JOIN CUSTOMERS C ON O.CUSTOMER_ID = C.CUSTOMER_ID
	JOIN PRODUCTS P ON O.PRODUCT_ID = P.PRODUCT_ID;


---- 4. Returns Analysis View----

CREATE OR REPLACE VIEW returns_analysis_view AS

SELECT
    r.return_id, r.return_date, r.reason,

    o.order_id, o.order_date, o.quantity, o.discount,

    p.product_name, p.category, p.brand,

    c.customer_name, c.city, c.region

FROM returns r 

JOIN orders o ON r.order_id = o.order_id

JOIN customers c ON o.customer_id = c.customer_id

JOIN products p ON o.product_id = p.product_id;


---- 5. Inventory Status View-----

CREATE OR REPLACE VIEW inventory_status_view AS

SELECT  i.product_id,

    p.product_name, p.category, p.sub_category, p.brand,

    i.warehouse, i.stock, i.reorder_level,

    CASE
        WHEN i.stock < i.reorder_level THEN 'Reorder Required'

        WHEN i.stock = i.reorder_level THEN 'At Reorder Level'

        ELSE 'Stock Available' END AS inventory_status

FROM inventory i

JOIN products p
ON i.product_id = p.product_id;