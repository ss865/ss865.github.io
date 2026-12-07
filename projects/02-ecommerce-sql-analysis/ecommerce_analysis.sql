CREATE DATABASE ecommerce;
USE ecommerce;





-- Merchants PK
ALTER TABLE merchants
  MODIFY mid INT NOT NULL,
  ADD CONSTRAINT PK_merchants PRIMARY KEY (mid);

-- Customers PK
ALTER TABLE customers
  MODIFY cid INT NOT NULL,
  ADD CONSTRAINT PK_customers PRIMARY KEY (cid);

-- Products PK
ALTER TABLE products
  MODIFY pid INT NOT NULL,
  ADD CONSTRAINT PK_products PRIMARY KEY (pid);

-- Orders PK
ALTER TABLE place
  MODIFY oid INT NOT NULL,
  ADD CONSTRAINT PK_place PRIMARY KEY (oid);

-- Sell PK
ALTER TABLE sell
  MODIFY mid INT NOT NULL,
  MODIFY pid INT NOT NULL,
  ADD CONSTRAINT PK_sell PRIMARY KEY (mid, pid);

-- Contain PK
ALTER TABLE contain
  MODIFY oid INT NOT NULL,
  MODIFY pid INT NOT NULL,
  ADD CONSTRAINT PK_contain PRIMARY KEY (oid, pid);
  
-- sell FK
ALTER TABLE sell
  ADD CONSTRAINT FK_sell_mid
    FOREIGN KEY (mid) REFERENCES merchants(mid)
    ON UPDATE CASCADE ON DELETE CASCADE,
  ADD CONSTRAINT FK_sell_pid
    FOREIGN KEY (pid) REFERENCES products(pid)
    ON UPDATE CASCADE ON DELETE RESTRICT;

-- place FK
ALTER TABLE place
  ADD CONSTRAINT FK_place_cid
    FOREIGN KEY (cid) REFERENCES customers(cid)
    ON UPDATE CASCADE ON DELETE RESTRICT;

-- contain FK
ALTER TABLE contain
  ADD CONSTRAINT FK_contain_oid
    FOREIGN KEY (oid) REFERENCES place(oid)
    ON UPDATE CASCADE ON DELETE CASCADE,
  ADD CONSTRAINT FK_contain_pid
    FOREIGN KEY (pid) REFERENCES products(pid)
    ON UPDATE CASCADE ON DELETE RESTRICT;


-- Q1: List names and sellers of products that are no longer available (quantity=0)
SELECT p.description AS product_name, m.name AS seller
FROM products p
JOIN sell s ON p.pid = s.pid
JOIN merchants m ON s.mid = m.mid
WHERE s.quantity_available = 0;

-- Q2: List names and descriptions of products that are not sold
SELECT p.description AS product_name, p.category
FROM products p
LEFT JOIN sell s ON p.pid = s.pid
WHERE s.pid IS NULL;

-- Q3: How many customers bought SATA drives but not any routers
SELECT COUNT(DISTINCT c.cid) AS num_customers
FROM customers c
JOIN place pl ON c.cid = pl.cid
JOIN contain co ON pl.oid = co.oid
JOIN products p ON co.pid = p.pid
WHERE p.description LIKE '%SATA%'
AND c.cid NOT IN (
        SELECT DISTINCT c2.cid
        FROM customers c2
        JOIN place pl2 ON c2.cid = pl2.cid
        JOIN contain co2 ON pl2.oid = co2.oid
        JOIN products p2 ON co2.pid = p2.pid
        WHERE p2.description LIKE '%Router%'
    );

-- Q4: HP 20% sale on all its Networking products
SELECT 
    m.name AS company,
    p.description AS product_name,
    p.category,
    s.price AS original_price, ROUND(s.price * 0.8, 2) AS discounted_price
FROM merchants m
JOIN sell s ON m.mid = s.mid
JOIN products p ON s.pid = p.pid
WHERE m.name = 'HP' AND p.category = 'Networking';

-- Q5: What did Uriel Whitney order from Acer
SELECT 
    c.fullname AS customer_name,
    m.name AS company,
    p.description AS product_name,
    s.price
FROM customers c
JOIN place pl ON c.cid = pl.cid
JOIN contain co ON pl.oid = co.oid
JOIN products p ON co.pid = p.pid
JOIN sell s ON p.pid = s.pid
JOIN merchants m ON s.mid = m.mid
WHERE c.fullname = 'Uriel Whitney';

-- Q6: List the annual total sales for each company (sort the results along the company and the year attributes).
SELECT 
    m.name AS company,
    YEAR(pl.order_date) AS year,
    SUM(s.price) AS total_sales
FROM merchants m
JOIN sell s ON m.mid = s.mid
JOIN contain co ON s.pid = co.pid
JOIN place pl ON co.oid = pl.oid
GROUP BY m.name, YEAR(pl.order_date)
ORDER BY m.name, year;

-- Q7: Company with the highest annual revenue and in what year
SELECT 
    company,
    year,
    total_sales
FROM (
    SELECT 
        m.name AS company,
        YEAR(pl.order_date) AS year,
        SUM(s.price) AS total_sales,
        RANK() OVER (ORDER BY SUM(s.price) DESC) AS rank_pos
    FROM merchants m
    JOIN sell s ON m.mid = s.mid
    JOIN contain co ON s.pid = co.pid
    JOIN place pl ON co.oid = pl.oid
    GROUP BY m.name, YEAR(pl.order_date)
) ranked
Where rank_pos = 1;

-- Q8: On average, what was the cheapest shipping method used ever
SELECT shipping_method, ROUND(AVG(shipping_cost), 2) AS avg_cost
FROM orders
GROUP BY shipping_method
ORDER BY avg_cost ASC
LIMIT 1;

-- Q9: Best sold ($) category for each company
WITH category_totals AS (
    SELECT
        m.name AS company,
        p.category AS category,
        SUM(s.price) AS total_revenue
    FROM merchants m
    JOIN sell s ON m.mid = s.mid
    JOIN products p ON s.pid = p.pid
    GROUP BY m.name, p.category
)
SELECT company, category AS best_selling_category, total_revenue
FROM (
    SELECT
        company,
        category,
        total_revenue,
        ROW_NUMBER() OVER (PARTITION BY company ORDER BY total_revenue DESC) AS rn
    FROM category_totals
) ranked
WHERE rn = 1
ORDER BY company;

-- Q10: For each company find out which customers have spent the most and the least amounts.
WITH customer_spending AS (
    SELECT 
        m.name AS company,
        c.fullname AS customer,
        SUM(s.price) AS total_spent
    FROM merchants m
    JOIN sell s ON m.mid = s.mid
    JOIN contain co ON s.pid = co.pid
    JOIN place pl ON co.oid = pl.oid
    JOIN customers c ON pl.cid = c.cid
    GROUP BY m.name, c.fullname
)
SELECT 
    cs1.company,
    cs1.customer AS top_customer,
    cs1.total_spent AS max_spent,
    cs2.customer AS low_customer,
    cs2.total_spent AS min_spent
FROM customer_spending cs1
JOIN customer_spending cs2 ON cs1.company = cs2.company
WHERE 
    cs1.total_spent = (
        SELECT MAX(total_spent)
        FROM customer_spending cs3
        WHERE cs3.company = cs1.company
    ) AND 
    cs2.total_spent = (
        SELECT MIN(total_spent)
        FROM customer_spending cs4
        WHERE cs4.company = cs1.company
    );
