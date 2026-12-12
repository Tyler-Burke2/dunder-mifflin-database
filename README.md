# Dunder Mifflin Database

A MySQL database for the Dunder Mifflin Paper Company, built as my
ITM 220 portfolio project at BYU-Idaho, with a Streamlit web app
for interacting with the data.

## Database Design
10 normalized tables: branches, departments, employees, customers,
product_categories, products, suppliers, sales, purchases, and payments.
Sales connect customers, products, and employees; payments track
settlement of each sale.

![Database ERD](portfolio_erd.png)

## Streamlit App
- Add a new customer through a form
- List all customers to verify the insert
- Search sales by customer company name using an inner join

## Portfolio Queries
Seven queries demonstrating functions, inner and outer joins,
conditional logic, aggregate + GROUP BY, subqueries, and window
functions — see portfolio_queries.sql.

## Tech Stack
MySQL, SQL, Python, Streamlit
