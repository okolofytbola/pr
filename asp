CREATE DATABASE HANDTOOLS;
GO

USE HANDTOOLS;
GO

CREATE TABLE permission (
    perm_id INT PRIMARY KEY IDENTITY(1,1),
    perm_name VARCHAR(50) NOT NULL UNIQUE
	
);
GO

CREATE TABLE employees (
    emp_id INT PRIMARY KEY IDENTITY(1,1),
    emp_login VARCHAR(30) NOT NULL UNIQUE,
    emp_pwd VARCHAR(255) NOT NULL,
    emp_perm INT NOT NULL,
    FOREIGN KEY (emp_perm) REFERENCES permission(perm_id)
);
GO

CREATE TABLE sections (
    sec_id INT PRIMARY KEY IDENTITY(1,1),
    sec_name VARCHAR(50) NOT NULL,
    sec_parent INT
);
GO

CREATE TABLE items (
    item_id INT PRIMARY KEY IDENTITY(1,1),
    item_name VARCHAR(100) NOT NULL,
    item_desc VARCHAR(500),
    item_price DECIMAL(10,2) NOT NULL,
    item_sec INT NOT NULL,
    item_stock INT NOT NULL DEFAULT 0,
    item_min_stock INT NOT NULL DEFAULT 5,
    FOREIGN KEY (item_sec) REFERENCES sections(sec_id)
);
GO

CREATE TABLE shopping (
    shop_id INT PRIMARY KEY IDENTITY(1,1),
    shop_emp INT NOT NULL,
    shop_date DATETIME NOT NULL DEFAULT GETDATE(),
    shop_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (shop_emp) REFERENCES employees(emp_id)
);
GO

CREATE TABLE shopping_details (
    detail_id INT PRIMARY KEY IDENTITY(1,1),
    detail_shop INT NOT NULL,
    detail_item INT NOT NULL,
    detail_qty INT NOT NULL DEFAULT 1,
    detail_price DECIMAL(10,2) NOT NULL,
    detail_added DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (detail_shop) REFERENCES shopping(shop_id),
    FOREIGN KEY (detail_item) REFERENCES items(item_id)
);
GO

CREATE TABLE order_headers (
    header_id INT PRIMARY KEY IDENTITY(1,1),
    header_emp INT NOT NULL,
    header_date DATETIME NOT NULL DEFAULT GETDATE(),
    header_sum DECIMAL(12,2) NOT NULL,
    header_delivery DATE,
    FOREIGN KEY (header_emp) REFERENCES employees(emp_id)
);
GO

CREATE TABLE order_lines (
    line_id INT PRIMARY KEY IDENTITY(1,1),
    line_header INT NOT NULL,
    line_item INT NOT NULL,
    line_qty INT NOT NULL,
    line_price DECIMAL(10,2) NOT NULL,
    line_discount DECIMAL(10,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (line_header) REFERENCES order_headers(header_id),
    FOREIGN KEY (line_item) REFERENCES items(item_id)
);
GO
