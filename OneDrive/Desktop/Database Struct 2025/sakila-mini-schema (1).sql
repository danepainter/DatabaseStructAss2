-- ============================
--  SAKILA_MINI (6 tables)
--  Denormalized & Remapped
-- ============================

DROP SCHEMA IF EXISTS sakila_mini;
CREATE SCHEMA sakila_mini;
USE sakila_mini;

-- 1) FILM (language & category inlined)
CREATE TABLE film (
  film_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(128) NOT NULL,
  description TEXT,
  release_year YEAR,
  rating ENUM('G','PG','PG-13','R','NC-17') DEFAULT 'G',
  rental_duration TINYINT UNSIGNED NOT NULL DEFAULT 3,
  rental_rate DECIMAL(4,2) NOT NULL DEFAULT 2.99,
  length SMALLINT UNSIGNED,
  replacement_cost DECIMAL(5,2) NOT NULL DEFAULT 19.99,
  language VARCHAR(20) NOT NULL,
  category VARCHAR(25) NOT NULL,
  #last_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_film_title (title),
  KEY idx_film_category (category),
  KEY idx_film_language (language)
);

-- 2) STORE (include city/country for reporting)
CREATE TABLE store (
  store_id TINYINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  store_name VARCHAR(50) NOT NULL,
  city VARCHAR(50),
  country VARCHAR(50),
  #last_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 3) STAFF
CREATE TABLE staff (
  staff_id SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(45) NOT NULL,
  last_name  VARCHAR(45) NOT NULL,
  store_id TINYINT UNSIGNED NOT NULL,
  active TINYINT(1) NOT NULL DEFAULT 1,
  -- last_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_staff_store_id (store_id),
  CONSTRAINT fk_staff_store_mini FOREIGN KEY (store_id)
    REFERENCES store(store_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 4) CUSTOMER (inline address/city/country)
CREATE TABLE customer (
  customer_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  store_id TINYINT UNSIGNED NOT NULL,
  first_name VARCHAR(45) NOT NULL,
  last_name  VARCHAR(45) NOT NULL,
  email VARCHAR(50),
  address VARCHAR(50),
  city VARCHAR(50),
  country VARCHAR(50),
  active TINYINT(1) NOT NULL DEFAULT 1,
  create_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  # last_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_customer_store_id (store_id),
  KEY idx_customer_last_name (last_name),
  CONSTRAINT fk_customer_store_mini FOREIGN KEY (store_id)
    REFERENCES store(store_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 5) RENTAL (store_id & film_id directly; no inventory)
CREATE TABLE rental (
  rental_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  rental_date DATETIME NOT NULL,
  customer_id INT UNSIGNED NOT NULL,
  film_id INT UNSIGNED NOT NULL,
  store_id TINYINT UNSIGNED NOT NULL,
  return_date DATETIME DEFAULT NULL,
  staff_id SMALLINT UNSIGNED NOT NULL,
  # last_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_rental_customer (customer_id),
  KEY idx_rental_film (film_id),
  KEY idx_rental_store (store_id),
  KEY idx_rental_staff (staff_id),
  CONSTRAINT fk_rental_customer_mini FOREIGN KEY (customer_id)
    REFERENCES customer(customer_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_rental_film_mini FOREIGN KEY (film_id)
    REFERENCES film(film_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_rental_store_mini FOREIGN KEY (store_id)
    REFERENCES store(store_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_rental_staff_mini FOREIGN KEY (staff_id)
    REFERENCES staff(staff_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 6) PAYMENT (tie to rental only)
CREATE TABLE payment (
  payment_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  rental_id INT UNSIGNED NOT NULL,
  amount DECIMAL(5,2) NOT NULL,
  payment_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  # last_update TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_payment_rental (rental_id),
  CONSTRAINT fk_payment_rental_mini FOREIGN KEY (rental_id)
    REFERENCES rental(rental_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ============================
-- Sample Data (remapped)
-- ============================

-- Stores (from address->city/country mapping)
INSERT INTO store (store_name, city, country) VALUES
('Store 1','New York','USA'),
('Store 2','Los Angeles','USA'),
('Store 3','Toronto','Canada'),
('Store 4','London','UK'),
('Store 5','Tokyo','Japan'),
('Store 6','Osaka','Japan');

-- Staff (keep original names & store assignment)
INSERT INTO staff (first_name,last_name,store_id,active) VALUES
('Mike','Hillyer',1,1),
('Jon','Stephens',2,1),
('Anna','Smith',3,1),
('Ken','Tanaka',4,1),
('Priya','Sharma',5,1),
('Carlos','Gomez',2,1),
('Emma','Brown',6,1),
('Hans','Muller',6,1),
('Liam','Wilson',5,1),
('Sophie','Lee',4,1);

-- Films (language/category inlined; category from film_category)
INSERT INTO film
(title, description, release_year, rating, rental_duration, rental_rate, length, replacement_cost, language, category)
VALUES
('ACADEMY DINOSAUR','Epic dinosaur documentary',2006,'PG',6,0.99,86,20.99,'English','Action'),
('ACE GOLDFINGER','Spy thriller',2006,'PG-13',3,2.99,120,19.99,'English','Comedy'),
('ADAPTATION HOLES','Comedy-drama',2006,'R',5,2.99,95,17.99,'English','Drama'),
('ALIEN INVASION','Sci-fi blockbuster',2010,'PG-13',7,3.99,140,21.99,'English','Sci-Fi'),
('FUNNY BONES','Stand-up comedy special',2018,'G',4,1.99,75,15.99,'French','Comedy'),
('MIDNIGHT HORROR','Haunted mansion mystery',2015,'R',5,2.49,100,18.99,'English','Horror'),
('LOVE STORY','Romantic classic',2000,'PG',3,1.99,110,14.99,'French','Romance'),
('BATTLE HEROES','Action adventure',2020,'PG-13',6,3.99,150,25.99,'English','Action'),
('GALAXY QUEST','Space odyssey',2005,'PG',6,2.99,130,22.99,'English','Sci-Fi'),
('DARK CASTLE','Medieval fantasy',2012,'PG-13',5,3.49,145,23.99,'English','Fantasy'),
('LAUGH OUT LOUD','Comedy collection',2019,'G',3,1.99,90,16.99,'French','Comedy'),
('TERROR NIGHT','Slasher film',2008,'R',4,2.99,105,19.99,'English','Horror'),
('HISTORICAL TALES','Documentary',2011,'PG',7,1.99,160,24.99,'English','Documentary'),
('MAGICAL QUEST','Fantasy epic',2014,'PG-13',6,3.49,170,26.99,'English','Fantasy'),
('ANIMATED DREAMS','Animated feature',2017,'G',5,2.49,80,18.99,'French','Animation'),
('MUSICAL JOY','Broadway hits',2016,'PG',3,2.99,95,20.99,'English','Musical'),
('SPY SHADOWS','Thriller espionage',2021,'PG-13',6,4.99,150,27.99,'English','Thriller'),
('DESERT JOURNEY','Adventure saga',2013,'PG-13',5,3.49,140,23.99,'English','Adventure'),
('CRIME CITY','Gritty drama',2009,'R',4,2.99,125,19.99,'English','Drama'),
('OCEAN LIFE','Nature documentary',2018,'G',7,2.49,85,17.99,'English','Documentary');

-- Customers (inline address/city/country via address->city->country mapping)
INSERT INTO customer (store_id, first_name, last_name, email, address, city, country, active) VALUES
(1,'Mary','Smith','mary@example.com','789 Lakeshore Dr','Chicago','USA',1),
(1,'Patricia','Johnson','patricia@example.com','123 Main St','New York','USA',1),
(2,'Robert','Brown','robert@example.com','456 Hollywood Blvd','Los Angeles','USA',1),
(3,'Linda','Taylor','linda@example.com','99 Queen St','Toronto','Canada',1),
(2,'James','Anderson','james@example.com','500 Broadway','Houston','USA',1),
(3,'Wei','Chen','wei@example.com','200 Unter den Linden','Berlin','Germany',1),
(4,'Hiroshi','Kobayashi','hiroshi@example.com','300 Shibuya Crossing','Tokyo','Japan',1),
(4,'Priya','Sharma','priya@example.com','700 Marine Drive','Mumbai','India',1),
(5,'Carlos','Mendez','carlos@example.com','77 Robson St','Vancouver','Canada',1),
(5,'Sofia','Lopez','sofia@example.com','1 Oxford St','London','UK',1),
(6,'Emma','Dupont','emma@example.com','100 Champs Elysees','Paris','France',1),
(6,'Hans','Fischer','hans@example.com','99 Marienplatz','Munich','Germany',1),
(1,'Raj','Patel','raj@example.com','600 Collins St','Melbourne','Australia',1),
(2,'Amira','Ali','amira@example.com','12 Table Mountain Rd','Cape Town','South Africa',1),
(3,'Lucas','Silva','lucas@example.com','400 Osaka Center','Osaka','Japan',1),
(4,'Olivia','Nguyen','olivia@example.com','500 George St','Sydney','Australia',1),
(5,'David','Kim','david@example.com','800 Connaught Place','Delhi','India',1),
(6,'Sarah','Johnson','sarah@example.com','13 Piazza Navona','Berlin','Germany',1),
(1,'Ethan','Wright','ethan@example.com','14 Gran Via','Munich','Germany',1),
(2,'Mia','Clark','mia@example.com','50 Deansgate','Manchester','UK',1);

-- Rentals (map inventory->(film_id,store_id) for inventory_id 1..20)
-- inventory_id:  1:(1,1)  2:(1,2)  3:(2,1)  4:(2,3)  5:(3,2)
--                6:(4,3)  7:(5,4)  8:(6,1)  9:(7,2) 10:(8,4)
--               11:(9,1) 12:(10,2) 13:(11,3) 14:(12,4) 15:(13,5)
--               16:(14,6) 17:(15,1) 18:(16,2) 19:(17,3) 20:(18,4)

INSERT INTO rental (rental_date, customer_id, film_id, store_id, return_date, staff_id) VALUES
(NOW(),  1,  1,1, NOW()+INTERVAL 2 DAY, 1),
(NOW(),  2,  1,2, NOW()+INTERVAL 1 DAY, 1),
(NOW(),  3,  2,1, NOW()+INTERVAL 3 DAY, 2),
(NOW(),  4,  2,3, NOW()+INTERVAL 5 DAY, 3),
(NOW(),  5,  3,2, NOW()+INTERVAL 2 DAY, 3),
(NOW(),  6,  4,3, NOW()+INTERVAL 4 DAY, 2),
(NOW(),  7,  5,4, NOW()+INTERVAL 1 DAY, 4),
(NOW(),  8,  6,1, NOW()+INTERVAL 6 DAY, 4),
(NOW(),  9,  7,2, NOW()+INTERVAL 3 DAY, 5),
(NOW(), 10,  8,4, NOW()+INTERVAL 5 DAY, 6),
(NOW(), 11,  9,1, NOW()+INTERVAL 2 DAY, 7),
(NOW(), 12, 10,2, NOW()+INTERVAL 3 DAY, 8),
(NOW(), 13, 11,3, NOW()+INTERVAL 4 DAY, 9),
(NOW(), 14, 12,4, NOW()+INTERVAL 1 DAY,10),
(NOW(), 15, 13,5, NOW()+INTERVAL 5 DAY, 1),
(NOW(), 16, 14,6, NOW()+INTERVAL 6 DAY, 2),
(NOW(), 17, 15,1, NOW()+INTERVAL 2 DAY, 3),
(NOW(), 18, 16,2, NOW()+INTERVAL 4 DAY, 4),
(NOW(), 19, 17,3, NOW()+INTERVAL 3 DAY, 5),
(NOW(), 20, 18,4, NOW()+INTERVAL 5 DAY, 6);

-- Payments (against rentals only; amounts preserved)
INSERT INTO payment (rental_id, amount, payment_date) VALUES
(1, 2.99, NOW()),  (2, 0.99, NOW()),  (3, 2.99, NOW()),  (4, 3.99, NOW()),
(5, 1.99, NOW()),  (6, 2.49, NOW()),  (7, 3.49, NOW()),  (8, 4.99, NOW()),
(9, 2.99, NOW()), (10, 3.49, NOW()), (11, 1.99, NOW()), (12, 2.99, NOW()),
(13, 3.99, NOW()),(14, 4.49, NOW()),(15, 2.99, NOW()),(16, 3.49, NOW()),
(17, 2.49, NOW()),(18, 4.49, NOW()),(19, 1.99, NOW()),(20, 3.49, NOW());

-- ============================
-- Helpful integrity trigger from prior step (optional)
-- ============================
DELIMITER $$
CREATE TRIGGER trg_rental_return_check
BEFORE UPDATE ON rental
FOR EACH ROW
BEGIN
  IF NEW.return_date < NEW.rental_date THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Return date cannot be before rental date';
  END IF;
END $$
DELIMITER ;