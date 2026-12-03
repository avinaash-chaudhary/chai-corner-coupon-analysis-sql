-- Create Table Orders
CREATE TABLE orders (
  order_id    INT PRIMARY KEY,
  order_date  DATE,
  customer_id VARCHAR(10),
  outlet      VARCHAR(30),
  channel     VARCHAR(20),
  subtotal    INT,
  coupon_code VARCHAR(20),
  discount    INT,
  total       INT
);

-- Insert Values in Orders
INSERT INTO orders (order_id,order_date,customer_id,outlet,channel,subtotal,coupon_code,discount,total)
VALUES
(1,'2025-11-01','C101','Indiranagar','app',300,NULL,0,300),
(2,'2025-11-01','C102','Koramangala','walk-in',450,'WEEKEND20',90,360),
(3,'2025-11-02','C101','Indiranagar','app',200,NULL,0,200),
(4,'2025-11-03',NULL,'Koramangala','walk-in',180,NULL,0,180),
(5,'2025-11-08','C103','Indiranagar','online',600,'WEEKEND20',120,480),
(6,'2025-11-09','C102','Koramangala','app',250,'WEEKEND20',50,200),
(7,'2025-11-10','C104','Indiranagar','app',320,NULL,0,320),
(8,'2025-11-12','C101','Koramangala','online',500,'WEEKEND20',100,400),
(9,'2025-11-15','C105','Indiranagar','walk-in',400,NULL,0,400),
(10,'2025-11-16','C103','Koramangala','app',150,'WEEKEND20',30,120);

Select * from orders;

-- Create Table Coupons
CREATE TABLE coupons (
  coupon_code  VARCHAR(20),
  description  VARCHAR(100),
  discount_pct INT,
  valid_from   DATE,
  valid_to     DATE
);

-- Insert Values in Coupons
INSERT INTO coupons (coupon_code, description, discount_pct, valid_from, valid_to)
VALUES
('WEEKEND20','20% off Saturday and Sunday orders',20,'2025-11-01','2025-11-30'),
('LOYAL10','10% off for all loyalty members',10,'2025-10-01','2025-12-31');


select * from coupons;


-- Q1
SELECT outlet,
		COUNT(*) AS total_orders,
		SUM(total) AS total_revenue
FROM orders
WHERE order_date >= '2025-11-01'
	AND order_date < '2025-12-01'
GROUP BY outlet
ORDER BY total_revenue DESC;

--Q2
SELECT COUNT(*) AS orders_with_coupon,
		SUM(discount) AS total_discount_given
FROM orders
WHERE coupon_code='WEEKEND20';

--Q3
SELECT order_id, order_date
FROM orders
WHERE coupon_code='WEEKEND20'
	AND EXTRACT(DOW FROM order_date) BETWEEN 1 AND 5;

--Q4
SELECT
  CASE WHEN coupon_code IS NULL THEN 'No coupon'
       ELSE 'WEEKEND20'
  END AS group_name,
  COUNT(*)                  AS orders,
  ROUND(AVG(subtotal), 0)   AS avg_subtotal
FROM orders
GROUP BY 1;

--Q5
Metric	Why it matters	Value for Nov 2025
Coupon orders (number of WEEKEND20 orders)	Shows how popular the coupon is with customers.	5 of 10 orders (50%)
Total discount given	This is the direct cost of the coupon to the shop.	Rs 390
Average order value: coupon vs no coupon	Shows whether the coupon seems to make customers spend more.	Rs 390 vs Rs 280
Invalid coupon uses (used on a weekday)	Shows money lost by mistake and whether the billing system needs fixing.	1 order (Rs 100)
Revenue from coupon orders (after discount)	Shows how much real money the coupon orders brought in.	Rs 1,560

Most important this week: 
The coupon brought in bigger orders (Rs 390 vs Rs 280 on average) at a cost of Rs 390 in discounts, but one order used it on a weekday by mistake, so the billing check should be fixed before the owner decides to run it again.




