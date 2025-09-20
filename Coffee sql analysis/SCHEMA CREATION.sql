CREATE DATABASE COFFEE ;
USE COFFEE ;
-- CREATING CITY TABLE --
DROP TABLE IF EXISTS CITY ;
CREATE TABLE CITY (
					city_id INT PRIMARY KEY,
                    city_name VARCHAR(12),
                    population BIGINT,
                    estimated_rent INT,
                    city_rank INT
);
-- CREATING CUSTOMERS TABLE -- 
DROP TABLE IF EXISTS CUS ;
CREATE TABLE CUS (
					customer_id INT PRIMARY KEY,
                    customer_name VARCHAR(20),
                    city_id INT,
                    FOREIGN KEY (city_id) REFERENCES CITY(city_id)

);
-- CREATING PRODUCTS TABLE -- 
DROP TABLE IF EXISTS PRO ;
CREATE TABLE PRO (
					product_id INT PRIMARY KEY ,
                    product_name VARCHAR (40),
                    price INT


);
-- CREATING PRODUCTS TABLE -- 
DROP TABLE IF EXISTS SALES;
CREATE TABLE SALES (
					sale_id INT PRIMARY KEY,
                    sale_date DATE,
                    product_id INT,
                    FOREIGN KEY (product_id) REFERENCES PRO(product_id),
                    customer_id INT,
                    FOREIGN KEY (customer_id) REFERENCES CUS(customer_id),
                    total INT,
                    rating INT
);

SELECT * FROM CITY;
SELECT * FROM CUS;
SELECT * FROM PRO;
SELECT * FROM SALES;