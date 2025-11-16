-- Coding Challenge — SQLite Analytics
-- Tool used: VS Code + SQLTools (SQLite driver)
-- All queries tested on bais_sqlite_lab.db

-- Task 1 - Top 5 Customers by Total Spend

SELECT
    c.first_name, c.last_name, SUM(oi.quantity * oi.unit_price) AS Total_spend
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.id
JOIN order_items AS oi ON oi.order_id = o.id
GROUP BY c.id
ORDER BY total_spend DESC
LIMIT 5;

-- Task 2 - Total Revenue by Product Category

SELECT
    p.category, SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items AS oi
JOIN products AS p ON p.id = oi.product_id
JOIN orders AS o ON o.id = oi.order_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- TASK 3 — Employees Earning Above Their Department Average

SELECT
    e.first_name,
    e.last_name,
    d.name AS department_name,
    e.salary AS employee_salary,
    AVG(e2.salary) AS department_average
FROM employees AS e
JOIN departments AS d ON d.id = e.department_id
JOIN employees AS e2 ON e2.department_id = e.department_id   
GROUP BY
    e.id,
    e.first_name,
    e.last_name,
    d.name,
    e.salary
HAVING
    e.salary > AVG(e2.salary)              
ORDER BY
    department_name ASC,
    employee_salary DESC;

-- TASK 4 — Cities with the Most Loyal Customers

SELECT city, COUNT(*) AS gold_customer_count
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY city
HAVING COUNT(*) > 0
ORDER BY
    gold_customer_count DESC,
    city ASC;


 