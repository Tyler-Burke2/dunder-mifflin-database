USE TheOfficeDB;

-- Week 6 | Function | Formats employee names and job titles for a staff directory
SELECT CONCAT(first_name, ' ', last_name) AS employee_name,
       UPPER(job_title) AS job_title
FROM employees;

-- Week 7 | Inner Join | Shows each sale with customer, product, and salesperson names instead of IDs
SELECT s.sales_id, s.sale_date, c.company_name, p.product_name,
       CONCAT(e.first_name, ' ', e.last_name) AS salesperson,
       s.quantity_reams, s.total_amount
FROM sales s
INNER JOIN customers c ON s.customers_id = c.customers_id
INNER JOIN products p ON s.product_id = p.product_id
INNER JOIN employees e ON s.employees_id = e.employees_id;

-- Week 8 | Conditional Logic | Labels products by stock level to flag what needs reordering
SELECT product_name, stock_quantity,
       CASE
           WHEN stock_quantity >= 800 THEN 'Well Stocked'
           WHEN stock_quantity >= 350 THEN 'Moderate'
           ELSE 'Reorder Soon'
       END AS stock_status
FROM products;

-- Week 9 | Outer Join | Lists every employee and their sales, including employees with no sales
SELECT CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
       s.sales_id, s.total_amount
FROM employees e
LEFT JOIN sales s ON e.employees_id = s.employees_id;

-- Week 10 | Aggregate + GROUP BY | Totals the number of sales and revenue for each salesperson
SELECT CONCAT(e.first_name, ' ', e.last_name) AS salesperson,
       COUNT(s.sales_id) AS number_of_sales,
       SUM(s.total_amount) AS total_revenue
FROM employees e
INNER JOIN sales s ON e.employees_id = s.employees_id
GROUP BY e.employees_id, salesperson;

-- Week 11 | Subquery | Finds products priced above the average product price
SELECT product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products);

-- Week 12 | Window Function | Ranks salespeople by total revenue
SELECT CONCAT(e.first_name, ' ', e.last_name) AS salesperson,
       SUM(s.total_amount) AS total_revenue,
       RANK() OVER (ORDER BY SUM(s.total_amount) DESC) AS revenue_rank
FROM employees e
INNER JOIN sales s ON e.employees_id = s.employees_id
GROUP BY e.employees_id, salesperson;