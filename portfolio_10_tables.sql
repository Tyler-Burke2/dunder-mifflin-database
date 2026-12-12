-- Show the 10 tables
USE TheOfficeDB;
SHOW TABLES;

-- Show there are rows in each table
SELECT 'branches' AS table_name, COUNT(*) AS rows_loaded FROM branches
UNION SELECT 'departments', COUNT(*) FROM departments
UNION SELECT 'employees', COUNT(*) FROM employees
UNION SELECT 'customers', COUNT(*) FROM customers
UNION SELECT 'product_categories', COUNT(*) FROM product_categories
UNION SELECT 'products', COUNT(*) FROM products
UNION SELECT 'suppliers', COUNT(*) FROM suppliers
UNION SELECT 'sales', COUNT(*) FROM sales
UNION SELECT 'purchases', COUNT(*) FROM purchases
UNION SELECT 'payments', COUNT(*) FROM payments;

-- Show there is data in each table
SELECT * FROM branches;
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM customers;
SELECT * FROM product_categories;
SELECT * FROM products;
SELECT * FROM suppliers;
SELECT * FROM sales;
SELECT * FROM purchases;
SELECT * FROM payments;