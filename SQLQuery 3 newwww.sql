create database customercasestudynew

use customercasestudynew

---1. Product Table


CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

select * from  product

-- 2. Users Table

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    signup_date DATE NOT NULL
);

select * from users

-- 3. User_Name Table

CREATE TABLE User_Name (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

select * from User_Name

--4. Goldusers_Signup Table

CREATE TABLE Goldusers_Signup (
    user_id INT PRIMARY KEY,
    gold_signup_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

select * from Goldusers_Signup 

--5. Sales Table 

CREATE TABLE Sales (
    sale_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    created_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

select * from Sales
----------------------------------------------------------------------------------------
----product

INSERT INTO Product (product_id, product_name, price) VALUES
(1, 'Dal Makhani', 160),
(2,'Shahi panner',170),
(3, 'Butter Chicken', 340),
(4,'Aloo Gobi',100),
(5, 'Chole Bhature', 100),
(6, 'Fish Curry', 380),
(7, 'Chicken Tikka', 300),
(8, 'Mutton Biryani', 450),
(9, 'Veg Pulao', 200),
(10, 'Mango Lassi', 80),
(11,'Gulab Jamun',100);

select * from Product

UPDATE Product
SET price = 150
WHERE product_name = 'Aloo Gobi';

--users

INSERT INTO Users (user_id, signup_date) VALUES
(1, '2014-09-02'),
(2, '2015-01-15'),
(3, '2014-04-11'),
(4, '2015-11-17'),
(10, '2016-01-02'),
(9, '2016-01-02'),
(7, '2013-04-02'),
(8, '2013-12-15'),
(5, '2015-09-08'),
(6, '2014-07-13');


---3. User_Name Table

INSERT INTO User_Name (user_id, user_name) VALUES
(1,'Anshul'),
(2,'Rohan'),
(3,'shreya'),
(4,'priya'),
(5,'Aryan'),
(6,'sara'),
(7,'sahil'),
(8,'Tanvi'),
(9,'Ritika'),
(10,'Gaurav');

-----Goldusers_signup


INSERT INTO Goldusers_Signup (user_id, gold_signup_date) VALUES
(2, '2017-05-01'),
(4, '2018-03-12'),
(5, '2018-08-20'),
(9, '2019-01-15'),
(6, '2019-06-10');


--. sales table

INSERT INTO Sales(user_id, created_date, product_id) VALUES
(1, '2017-04-19', 2),
(3, '2019-12-18', 1),
(2, '2020-07-20', 3),
(3, '2019-10-23', 2),
(1, '2018-03-19', 3),
(3, '2016-12-20', 2),
(1, '2016-11-09', 1),
(1, '2016-05-20', 3),
(2, '2017-09-24', 1),
(1, '2017-03-11', 2),
(1, '2016-03-11', 1),
(3, '2016-11-10', 1),
(3, '2017-12-07', 2),
(3, '2016-12-15', 2),
(2, '2017-11-08', 2),
(2, '2018-09-10', 3),
(4, '2019-05-01', 1),
(5, '2018-11-23', 3),
(6, '2017-06-30', 9),
(7, '2018-08-12', 8),
(8, '2019-03-19', 7),
(9, '2017-12-04', 6),
(10, '2018-09-22', 2),
(4, '2020-08-17', 1),
(5, '2017-05-12', 10),
(6, '2014-01-27', 7),
(7, '2014-04-02', 7),
(8, '2020-12-15', 8),
(9, '2017-09-08', 8);

-----------------------------------------------------------------------------------------------------------------

---------1

SELECT 
    p.product_name,
    COUNT(s.product_id) AS total_sales_count,
    SUM(p.price) AS total_revenue
FROM Sales s
JOIN Product p 
ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;


-------2

SELECT TOP 3
    p.product_name,
    COUNT(s.product_id) AS total_sales_count,
    SUM(p.price) AS total_revenue
FROM Sales s
JOIN Product p 
ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;



----------3


SELECT COUNT(*) AS gold_user_count
FROM Goldusers_Signup;

--------------with name

SELECT u.user_id, un.user_name, g.gold_signup_date
FROM Goldusers_Signup g
JOIN Users u 
ON g.user_id = u.user_id
JOIN User_Name un
ON u.user_id = un.user_id;


--------4

SELECT 
    SUM(p.price) AS total_gold_user_revenue
FROM Sales s
JOIN Product p 
ON s.product_id = p.product_id
JOIN Goldusers_Signup g
ON s.user_id = g.user_id;



--------5

SELECT 
    CASE 
        WHEN g.user_id IS NOT NULL THEN 'Gold User'
        ELSE 'Non-Gold User'
    END AS user_type,
    SUM(p.price) AS total_revenue
FROM Sales s
JOIN Product p
ON s.product_id = p.product_id
LEFT JOIN Goldusers_Signup g 
ON s.user_id = g.user_id
GROUP BY CASE 
            WHEN g.user_id IS NOT NULL THEN 'Gold User'
            ELSE 'Non-Gold User'
         END;

------6
SELECT 
    g.user_id,
    un.user_name,
    g.gold_signup_date,
    DATEDIFF(YEAR, g.gold_signup_date, GETDATE()) AS gold_membership_years,
    DATEDIFF(MONTH, g.gold_signup_date, GETDATE()) AS gold_membership_months,
    DATEDIFF(DAY, g.gold_signup_date, GETDATE()) AS gold_membership_days
FROM Goldusers_Signup g
JOIN User_Name un
ON g.user_id = un.user_id;

------7

SELECT TOP 1
    p.product_name,
    COUNT(s.product_id) AS total_orders
FROM Sales s
JOIN Product p 
ON s.product_id = p.product_id
JOIN Goldusers_Signup g 
ON s.user_id = g.user_id
GROUP BY p.product_name
ORDER BY total_orders DESC;


-----8
SELECT 
    YEAR(s.created_date) AS sale_year,
    SUM(p.price) AS total_revenue
FROM Sales s
JOIN Product p 
ON s.product_id = p.product_id
GROUP BY YEAR(s.created_date)
ORDER BY sale_year;

---9

WITH YearlyRevenue AS (
    SELECT 
        YEAR(s.created_date) AS sale_year,
        SUM(p.price) AS total_revenue
    FROM Sales s
    JOIN Product p 
	ON s.product_id = p.product_id
    GROUP BY YEAR(s.created_date)
)
SELECT 
    y1.sale_year,
    y1.total_revenue,
    LAG(y1.total_revenue) OVER (ORDER BY y1.sale_year) AS previous_year_revenue,
    CASE 
        WHEN LAG(y1.total_revenue) OVER (ORDER BY y1.sale_year) IS NULL THEN NULL
        ELSE ROUND(
            ((y1.total_revenue - LAG(y1.total_revenue) OVER (ORDER BY y1.sale_year)) 
            * 100.0) / LAG(y1.total_revenue) OVER (ORDER BY y1.sale_year), 2
        )
    END AS percent_change
FROM YearlyRevenue y1
ORDER BY y1.sale_year;
----------------
The last column (% change) is calculated as:

Percentage Change =
(Current Value?Previous Value)×100
Previous Value

-----10

SELECT 
    COUNT(g.user_id) AS gold_users,
    COUNT(u.user_id) AS total_users,
    ROUND((COUNT(g.user_id) * 100.0 / COUNT(u.user_id)), 2) AS gold_signup_percentage
FROM Users u
LEFT JOIN Goldusers_Signup g 
ON u.user_id = g.user_id;

-----11

SELECT 
    g.user_id,
    un.user_name,
    COUNT(CASE WHEN s.created_date < g.gold_signup_date THEN 1 END) AS orders_before_gold,
    COUNT(CASE WHEN s.created_date >= g.gold_signup_date THEN 1 END) AS orders_after_gold,
    COUNT(s.product_id) AS total_orders
FROM Goldusers_Signup g
JOIN Sales s 
ON g.user_id = s.user_id
JOIN User_Name un 
ON g.user_id = un.user_id
GROUP BY g.user_id, un.user_name, g.gold_signup_date
ORDER BY g.user_id;


----12

SELECT 
    u.user_id,
    un.user_name,
    SUM(p.price) AS total_spent
FROM Sales u
JOIN Product p 
ON u.product_id = p.product_id
JOIN User_Name un 
ON u.user_id = un.user_id
GROUP BY u.user_id, un.user_name
ORDER BY total_spent DESC;


-------13

SELECT 
    s.user_id,
    un.user_name,
    COUNT(s.product_id) AS visit_count
FROM Sales s
JOIN User_Name 
un ON s.user_id = un.user_id
GROUP BY s.user_id, un.user_name
ORDER BY visit_count DESC;


---------14

WITH FirstOrder AS (
    SELECT 
        s.user_id,
        un.user_name,
        s.product_id,
        p.product_name,
        s.created_date,
        ROW_NUMBER() OVER (PARTITION BY s.user_id ORDER BY s.created_date ASC) AS rn
    FROM Sales s
    JOIN User_Name un
	ON s.user_id = un.user_id
    JOIN Product p 
	ON s.product_id = p.product_id
)
SELECT 
    user_id,
    user_name,
    product_id,
    product_name,
    created_date AS first_order_date
FROM FirstOrder
WHERE rn = 1
ORDER BY user_id;

--------15

SELECT TOP 1
    s.product_id,
    p.product_name,
    COUNT(s.product_id) AS times_purchased
FROM Sales s
JOIN Product p 
ON s.product_id = p.product_id
GROUP BY s.product_id, p.product_name
ORDER BY times_purchased DESC;

-----16

WITH CustomerProductRank AS (
    SELECT 
        s.user_id,
        un.user_name,
        s.product_id,
        p.product_name,
        COUNT(*) AS times_ordered,
        ROW_NUMBER() OVER (
            PARTITION BY s.user_id 
            ORDER BY COUNT(*) DESC
        ) AS rn
    FROM Sales s
    JOIN Product
	p ON s.product_id = p.product_id
    JOIN User_Name
	un ON s.user_id = un.user_id
    GROUP BY s.user_id, un.user_name, s.product_id, p.product_name
)
SELECT 
    user_id,
    user_name,
    product_id,	
    product_name,
    times_ordered
FROM CustomerProductRank
WHERE rn = 1
ORDER BY user_id;

---17


WITH FirstGoldOrder AS (
    SELECT 
        s.user_id,
        un.user_name,
        s.product_id,
        p.product_name,
        s.created_date,
        ROW_NUMBER() OVER (
            PARTITION BY s.user_id 
            ORDER BY s.created_date ASC
        ) AS rn
    FROM Sales s
    JOIN Goldusers_Signup g 
	ON s.user_id = g.user_id
    JOIN Product p
	ON s.product_id = p.product_id
    JOIN User_Name un
	ON s.user_id = un.user_id
    WHERE s.created_date >= g.gold_signup_date
)
SELECT 
    user_id,
    user_name,
    product_id,
    product_name,
    created_date AS first_gold_order_date
FROM FirstGoldOrder
WHERE rn = 1
ORDER BY user_id;


---------18
WITH LastOrderBeforeGold AS (
    SELECT 
        g.user_id,
        un.user_name,
        s.product_id AS last_product_id,
        p.product_name AS last_product_name,
        s.created_date AS last_order_date,
        ROW_NUMBER() OVER (
            PARTITION BY g.user_id
            ORDER BY s.created_date DESC
        ) AS rn
    FROM Goldusers_Signup g
    LEFT JOIN Sales s 
        ON s.user_id = g.user_id 
        AND s.created_date < g.gold_signup_date
    LEFT JOIN Product p 
        ON s.product_id = p.product_id
    LEFT JOIN User_Name un 
        ON g.user_id = un.user_id
),
FirstOrderAfterGold AS (
    SELECT 
        g.user_id,
        s.product_id AS first_product_id,
        p.product_name AS first_product_name,
        s.created_date AS first_order_date,
        ROW_NUMBER() OVER (
            PARTITION BY g.user_id
            ORDER BY s.created_date ASC
        ) AS rn
    FROM Goldusers_Signup g
    LEFT JOIN Sales s 
        ON s.user_id = g.user_id 
        AND s.created_date >= g.gold_signup_date
    LEFT JOIN Product p 
        ON s.product_id = p.product_id
)
SELECT 
    l.user_id,
    l.user_name,
    ISNULL(l.last_product_name, 'No pre-gold order') AS last_product_name,
    l.last_order_date,
    f.first_product_name,
    f.first_order_date
FROM LastOrderBeforeGold l
LEFT JOIN FirstOrderAfterGold f 
    ON l.user_id = f.user_id 
   AND f.rn = 1
WHERE l.rn = 1 OR l.rn IS NULL
ORDER BY l.user_id;


----19

SELECT 
    g.user_id,
    un.user_name,
    COUNT(s.product_id) AS total_orders_before_gold,
    ISNULL(SUM(p.price), 0) AS total_amount_before_gold
FROM Goldusers_Signup g
LEFT JOIN Sales s 
    ON g.user_id = s.user_id 
   AND s.created_date < g.gold_signup_date
LEFT JOIN Product p 
    ON s.product_id = p.product_id
LEFT JOIN User_Name un
    ON g.user_id = un.user_id
GROUP BY g.user_id, un.user_name
ORDER BY g.user_id;

----20

SELECT
    u.user_id,
    un.user_name,
    s.product_id,
    p.product_name,
    s.created_date,
    CASE 
        WHEN g.gold_signup_date IS NOT NULL AND s.created_date >= g.gold_signup_date 
        THEN ROW_NUMBER() OVER (PARTITION BY u.user_id ORDER BY s.created_date)
        ELSE NULL
    END AS gold_transaction_rank
FROM Users u
LEFT JOIN Sales s
    ON u.user_id = s.user_id
LEFT JOIN Product p
    ON s.product_id = p.product_id
LEFT JOIN Goldusers_Signup g
    ON u.user_id = g.user_id
LEFT JOIN User_Name un
    ON u.user_id = un.user_id
ORDER BY u.user_id, s.created_date;