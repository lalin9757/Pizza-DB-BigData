-- Drop tables if they already exist to start with a clean slate.
-- This is useful for development and testing.

DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS pizzas;
DROP TABLE IF EXISTS pizza_types;

-- Create the 'orders' table to store order information.
-- 'order_id' is the primary key to uniquely identify each order.
-- The 'date' and 'time' columns store when the order was placed.

CREATE TABLE orders (
    order_id INT NOT NULL AUTO_INCREMENT,
    `date` DATE NOT NULL,
    `time` TIME NOT NULL,
    PRIMARY KEY (order_id)
);

-- Create the 'pizza_types' table to store details about each kind of pizza.
-- 'pizza_type_id' is a string identifier for the pizza type.
-- 'name', 'category', and 'ingredients' provide descriptive information.

CREATE TABLE pizza_types (
    pizza_type_id VARCHAR(50) NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    category VARCHAR(50) NOT NULL,
    ingredients TEXT NOT NULL,
    PRIMARY KEY (pizza_type_id)
);

CREATE TABLE pizzas (
    pizza_id VARCHAR(50) NOT NULL,
    pizza_type_id VARCHAR(50) NOT NULL,
    `size` VARCHAR(5) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (pizza_id),
    FOREIGN KEY (pizza_type_id) REFERENCES pizza_types(pizza_type_id)
);

-- Create the 'order_details' table to store the contents of each order.
-- This is a junction table connecting 'orders' and 'pizzas'.
-- 'order_details_id' is the primary key for this table.
-- Foreign keys on 'order_id' and 'pizza_id' link to the respective tables.

CREATE TABLE order_details (
    order_details_id INT NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL,
    pizza_id VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_details_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);