CREATE DATABASE sheemaryacollections;
USE sheemaryacollections;
CREATE TABLE customer(
customerID INT PRIMARY KEY AUTO_INCREMENT,
firstname VARCHAR (255) NOT NULL ,
lastname VARCHAR (255) NOT NULL ,
phone VARCHAR(20) UNIQUE,
town VARCHAR (255));

INSERT INTO customer(firstname,lastname,phone,town)
VALUES('mary','kamau','0796715515','nairobi'),
      ('ian','ndirangu','0712345678','kutus'),
      ('ethan','mugo','0798765432','kitale'),
      ('francis','kamau','0723456789','nairobi');
      
CREATE TABLE products (
    productID INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

INSERT INTO products (product_name, price)
VALUES ('Single Woolen Duvet', 2000.00),
       ('Fluffy Carpet', 2800.00),
       ('Plain White Pillow', 800.00),
       ('Towel', 1350.00);
       

CREATE TABLE orders (
    orderID INT PRIMARY KEY AUTO_INCREMENT,
    customerID INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customerID) REFERENCES customer(customerID)
);

INSERT INTO orders (customerID, order_date)
VALUES (1, '2025-09-17'),
       (2, '2025-09-17'),
       (1, '2025-09-18');
       
       
CREATE TABLE orderdetails (
    orderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    orderID INT NOT NULL,
    productID INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    FOREIGN KEY (orderID) REFERENCES orders(orderID),
    FOREIGN KEY (productID) REFERENCES products(productID)
);


INSERT INTO orderdetails (orderID, productID, quantity)
VALUES 
    (1, 1, 2),   
    (1, 4, 1), 
    (2, 2, 1),
    (3, 3, 4); 
