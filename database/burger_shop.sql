CREATE DATABASE IF NOT EXISTS burger_shop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE burger_shop;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS order_items; DROP TABLE IF EXISTS orders; DROP TABLE IF EXISTS products; DROP TABLE IF EXISTS categories; DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(120) NOT NULL,email VARCHAR(190) NOT NULL UNIQUE,phone VARCHAR(40),password VARCHAR(255) NOT NULL,role ENUM('admin','customer') NOT NULL DEFAULT 'customer',is_active TINYINT(1) NOT NULL DEFAULT 1,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;
CREATE TABLE categories(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(100) NOT NULL,image VARCHAR(190) NOT NULL,sort_order INT DEFAULT 0) ENGINE=InnoDB;
CREATE TABLE products(id INT AUTO_INCREMENT PRIMARY KEY,category_id INT NOT NULL,name VARCHAR(150) NOT NULL,description TEXT,price DECIMAL(10,2) NOT NULL,image VARCHAR(190) NOT NULL,is_active TINYINT(1) DEFAULT 1,is_featured TINYINT(1) DEFAULT 0,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(category_id) REFERENCES categories(id)) ENGINE=InnoDB;
CREATE TABLE orders(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT NOT NULL,order_number VARCHAR(40) NOT NULL UNIQUE,total DECIMAL(10,2) NOT NULL,delivery_fee DECIMAL(10,2) DEFAULT 0,status ENUM('placed','confirmed','preparing','out_for_delivery','completed','cancelled') DEFAULT 'placed',payment_method ENUM('demo','cash') DEFAULT 'demo',payment_status ENUM('pending','paid','failed') DEFAULT 'pending',address TEXT NOT NULL,city VARCHAR(100) NOT NULL,phone VARCHAR(40) NOT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(user_id) REFERENCES users(id)) ENGINE=InnoDB;
CREATE TABLE order_items(id INT AUTO_INCREMENT PRIMARY KEY,order_id INT NOT NULL,product_id INT NULL,product_name VARCHAR(150) NOT NULL,unit_price DECIMAL(10,2) NOT NULL,quantity INT NOT NULL,FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE,FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL) ENGINE=InnoDB;
INSERT INTO users(name,email,phone,password,role) VALUES
('BurgerShop Administrator','admin@burgershop.test','+1 555 0100','$2y$12$U4AE5wZu7qaD1gDhoXq1B.GtXYRQXeoOc2KsFPx2FfcNVpDobiC1S','admin'),
('Olivia Carter','olivia@example.com','+1 555 0101','$2y$12$U4AE5wZu7qaD1gDhoXq1B.GtXYRQXeoOc2KsFPx2FfcNVpDobiC1S','customer'),
('Noah Williams','noah@example.com','+1 555 0102','$2y$12$U4AE5wZu7qaD1gDhoXq1B.GtXYRQXeoOc2KsFPx2FfcNVpDobiC1S','customer'),
('Emma Johnson','emma@example.com','+1 555 0103','$2y$12$U4AE5wZu7qaD1gDhoXq1B.GtXYRQXeoOc2KsFPx2FfcNVpDobiC1S','customer'),
('Liam Brown','liam@example.com','+1 555 0104','$2y$12$U4AE5wZu7qaD1gDhoXq1B.GtXYRQXeoOc2KsFPx2FfcNVpDobiC1S','customer');
INSERT INTO categories(name,image,sort_order) VALUES('Burgers','category-01.png',1),('Sandwiches','category-02.png',2),('Chicken','category-03.png',3),('Sides','category-04.png',4);
INSERT INTO products(category_id,name,description,price,image,is_featured) VALUES
(1,'Classic Smash Burger','Two smashed beef patties, cheddar, pickles, onion and our signature sauce.',11.90,'today-01.png',1),
(1,'Double Cheese Burger','Double beef, melted American cheese, lettuce and house sauce.',14.50,'today-02.png',1),
(1,'BBQ Bacon Burger','Smoky BBQ glaze, crispy bacon, cheddar and caramelized onions.',15.90,'today-03.png',1),
(2,'Crispy Chicken Sandwich','Golden crispy chicken, fresh lettuce and creamy ranch.',12.50,'today-04.png',0),
(2,'Spicy Chicken Stack','Crispy chicken with spicy mayo and crunchy slaw.',13.20,'today-02.png',0),
(3,'Hot Wings','Juicy wings tossed in our bold house hot sauce.',10.90,'special-02.jpg',1),
(3,'Chicken Tenders','Crispy golden tenders served with dipping sauce.',9.50,'today-03.png',0),
(4,'Loaded Fries','Crispy fries topped with cheese sauce and herbs.',7.50,'today-01.png',1),
(4,'Classic French Fries','Golden, crispy fries with sea salt.',4.50,'today-04.png',0),
(4,'Onion Rings','Crunchy battered onion rings with house dip.',5.90,'special-03.jpg',0),
(1,'Mushroom Swiss Burger','Beef patty, sautéed mushrooms and Swiss cheese.',14.90,'today-03.png',0),
(2,'Grilled Club Sandwich','Grilled chicken, tomato, lettuce and melted cheese.',11.50,'today-01.png',0);

INSERT INTO orders(user_id,order_number,total,delivery_fee,status,payment_method,payment_status,address,city,phone,created_at) VALUES
(2,'BS-DEMO-1001',29.90,3.50,'completed','demo','paid','18 Market Street','Springfield','+1 555 0101',DATE_SUB(NOW(),INTERVAL 3 DAY)),
(3,'BS-DEMO-1002',18.00,3.50,'preparing','cash','pending','42 Lake Avenue','Springfield','+1 555 0102',DATE_SUB(NOW(),INTERVAL 1 DAY)),
(4,'BS-DEMO-1003',23.40,3.50,'confirmed','demo','paid','7 Garden Road','Springfield','+1 555 0103',NOW());
INSERT INTO order_items(order_id,product_id,product_name,unit_price,quantity) VALUES
(1,1,'Classic Smash Burger',11.90,2),(1,9,'Classic French Fries',4.50,1),
(2,4,'Crispy Chicken Sandwich',12.50,1),(2,9,'Classic French Fries',4.50,1),
(3,2,'Double Cheese Burger',14.50,1),(3,10,'Onion Rings',5.90,1);
