# Bean Street Coffee Database (ver.1)

Bean Street Coffee is a fictional chain with six café branches. Staff sell drinks and pastries in person. Each sale belongs to a branch and a cashier.

## Created by:
- Sigfreid Dalisay
- Jakob Garcia
- Ezekiel Guinto

## Setup process
1. Open XAMPP (or download XAMPP if you don't have it already)
2. Activate Apache and MySQL in XAMPP
3. Go to `http://localhost/phpmyadmin`
4. Create a database named `bean_street_db` in phpMyAdmin
5. Import the `Bean_street_coffee_demo.sql` file and then click Go

## Tables
- Branches (`branch_id INT PK; name VARCHAR(80); city VARCHAR(80); phone VARCHAR(20)`)
- Employees (`employee_id INT PK; branch_id INT FK → Branches.branch_id; full_name VARCHAR(80)`)
- Customers (`customer_id INT PK; full_name VARCHAR(80); phone VARCHAR(20)`)
- Products (`product_id INT PK; name VARCHAR(80); category VARCHAR(40); price DECIMAL(10,2)`)
- Orders (`order_id INT PK, branch_id INT FK, employee_id INT FK, customer_id INT FK (optional), ordered_at DATETIME`)
- OrderItems (`order_item_id INT PK, order_id INT FK, product_id INT FK, quantity INT, unit_price DECIMAL(10,2)`)
