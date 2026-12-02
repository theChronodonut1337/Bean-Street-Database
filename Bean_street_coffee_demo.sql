PRAGMA foreign_keys = ON;

-- SETUP: Create the six tables

CREATE TABLE Branches (
    branch_id INTEGER PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    city VARCHAR(80) NOT NULL,
    phone VARCHAR(20)
);

CREATE TABLE Employees (
    employee_id INTEGER PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES Branches(branch_id),
    full_name VARCHAR(80) NOT NULL
);

CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    full_name VARCHAR(80) NOT NULL,
    phone VARCHAR(20)
);

CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    category VARCHAR(40) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES Branches(branch_id),
    employee_id INTEGER NOT NULL REFERENCES Employees(employee_id),
    customer_id INTEGER REFERENCES Customers(customer_id),
    ordered_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE OrderItems (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES Orders(order_id),
    product_id INTEGER NOT NULL REFERENCES Products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0)
);

-- SETUP: Add sample records

INSERT INTO Branches VALUES
(1, 'Bean Street Makati', 'Makati', '02-8000-1010'),
(2, 'Bean Street Pasig', 'Pasig', '02-8000-2020');

INSERT INTO Employees VALUES
(1, 1, 'Mia Cruz');

INSERT INTO Customers VALUES
(1, 'Alex Reyes', '09170000001');

INSERT INTO Products VALUES
(1, 'Cafe Latte', 'Drink', 130.00),
(2, 'Banana Bread', 'Pastry', 85.00);

INSERT INTO Orders
(order_id, branch_id, employee_id, customer_id, ordered_at)
VALUES
(1, 1, 1, 1, '2026-11-28 09:30:00');

INSERT INTO OrderItems VALUES
(1, 1, 1, 2, 130.00),
(2, 1, 2, 1, 85.00);

-- END OF SETUP


-- 1. CREATE: Add Iced Mocha

INSERT INTO Products (product_id, name, category, price)
VALUES (99, 'Iced Mocha', 'Drink', 145.00);


-- 2. READ: Display Iced Mocha

SELECT product_id, name, category, price
FROM Products
WHERE product_id = 99;


-- 3. UPDATE: Change the price to 150.00

UPDATE Products
SET price = 150.00
WHERE product_id = 99;

-- Check the updated price
SELECT product_id, name, price
FROM Products
WHERE product_id = 99;


-- 4. DELETE: Remove the demo product

DELETE FROM Products
WHERE product_id = 99;

-- An empty result confirms the product was deleted
SELECT product_id, name
FROM Products
WHERE product_id = 99;