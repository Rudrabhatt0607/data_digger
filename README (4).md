# Project: Data Digger

## Objective
"Data Digger" is a practical SQL project to manage a MySQL database for an E-Commerce store. It covers basic CRUD operations, filtering clauses, sorting, aggregate functions, and relational database concepts like primary keys and foreign keys.

---

## Project Scope & Tables

The project uses 4 relational tables:

1. **Customers**
   - `CustomerID`: Primary key, auto increment
   - `Name`: Customer name
   - `Email`: Customer email address
   - `Address`: Customer address

2. **Orders**
   - `OrderID`: Primary key, auto increment
   - `CustomerID`: Foreign key referencing `Customers(CustomerID)`
   - `OrderDate`: Date of the order
   - `TotalAmount`: Total order amount

3. **Products**
   - `ProductID`: Primary key, auto increment
   - `ProductName`: Name of the product
   - `Price`: Product price
   - `Stock`: Product stock quantity

4. **OrderDetails**
   - `OrderDetailID`: Primary key, auto increment
   - `OrderID`: Foreign key referencing `Orders(OrderID)`
   - `ProductID`: Foreign key referencing `Products(ProductID)`
   - `Quantity`: Number of items ordered
   - `SubTotal`: Subtotal amount for the item

---

## Assumptions

As per the project instructions, the following assumptions were made:
1. MySQL database is used to create and run the project.
2. Prices and order amounts are considered in INR (₹).
3. `ON DELETE CASCADE` is added to foreign keys so child records are cleaned up properly when a parent record is deleted.
4. Dynamic date function (`CURDATE() - INTERVAL X DAY`) is used for order dates so that the 30-day query always works properly when tested.
5. One sample product has `Stock = 0` to demonstrate the delete operation for out-of-stock products.
6. Sample customer data includes a record with name `'Alice'` to test the exact name search query.

---

## Queries Implemented

### 1. Customers Table Queries
- **Insert sample data:** Added 6 sample customers to the table.
- **Retrieve all customers:** `SELECT * FROM Customers;`
- **Update address:** Updated address of customer with ID 1.
- **Delete customer:** Deleted customer with ID 5.
- **Find by name:** Displayed all customers whose name is `'Alice'`.

### 2. Orders Table Queries
- **Insert sample data:** Added 6 sample orders with different dates.
- **Orders by customer:** Retrieved all orders placed by CustomerID 1.
- **Update total amount:** Updated `TotalAmount` for OrderID 1.
- **Delete order:** Deleted order using its OrderID.
- **Orders in last 30 days:** Filtered orders using `OrderDate >= CURDATE() - INTERVAL 30 DAY`.
- **Aggregate functions:** Calculated `MAX()`, `MIN()`, and `AVG()` of `TotalAmount`.

### 3. Products Table Queries
- **Insert sample data:** Added 6 products with varying prices and stock.
- **Sort by price:** Retrieved all products sorted using `ORDER BY Price DESC`.
- **Update price:** Updated the price of a specific product.
- **Delete out of stock:** Deleted items where `Stock = 0`.
- **Price range filter:** Retrieved products where `Price BETWEEN 500 AND 2000`.
- **Highest and lowest price:** Found maximum and minimum price using `MAX()` and `MIN()`.

### 4. OrderDetails Table Queries
- **Insert sample data:** Added 6 order detail records linking orders to products.
- **Details by order:** Retrieved all order detail rows for OrderID 1.
- **Total revenue:** Calculated total revenue using `SUM(SubTotal)`.
- **Top 3 most ordered products:** Grouped by product and ordered by quantity descending with `LIMIT 3`.
- **Count product sales:** Counted how many times ProductID 1 was sold using `COUNT(*)`.

---

## How to Run

1. Open MySQL Workbench, MySQL Command Line.
2. Run the script file:
   ```sql
   source data_digger.sql;
   ```
   Or open `data_digger.sql` and click execute.
3. The script will create the database `data_digger`, create the tables, insert the sample data, and run all the required queries.

## Project Video

The following video explains the Data Digger project and demonstrates how to run the SQL script, create the database and tables, insert sample data, and execute the CRUD, filtering, sorting, and aggregate queries:

[Watch the Data Digger project video](https://drive.google.com/file/d/1cah__ZM-pFHmUkRJckNfE3ie2WQwY7wo/view?usp=sharing)
