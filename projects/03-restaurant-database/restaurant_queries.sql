-- =============================================================
-- Restaurant Database: Schema + Analysis Queries (MySQL)
-- Author: Sidharth Sreedhar
-- Tables: restaurants, chefs, foods, works (chef <-> restaurant),
--         serves (restaurant <-> food, with date sold)
-- =============================================================

CREATE DATABASE IF NOT EXISTS restaurant;
USE restaurant;

CREATE TABLE restaurants (restID INT PRIMARY KEY, name VARCHAR(100), location VARCHAR(100));
CREATE TABLE chefs       (chefID INT PRIMARY KEY, name VARCHAR(100), specialty VARCHAR(50));
CREATE TABLE foods       (foodID INT PRIMARY KEY, name VARCHAR(100), type VARCHAR(50), price DECIMAL(6,2));
CREATE TABLE works (
  chefID INT, restID INT,
  PRIMARY KEY (chefID, restID),
  FOREIGN KEY (chefID) REFERENCES chefs(chefID),
  FOREIGN KEY (restID) REFERENCES restaurants(restID)
);
CREATE TABLE serves (
  restID INT, foodID INT, date_sold DATE,
  PRIMARY KEY (restID, foodID, date_sold),
  FOREIGN KEY (restID) REFERENCES restaurants(restID),
  FOREIGN KEY (foodID) REFERENCES foods(foodID)
);
-- Load the CSVs in /data (MySQL Workbench: Table Data Import Wizard)

-- Q1: Average price of foods at each restaurant
SELECT r.name AS restaurant, ROUND(AVG(f.price), 2) AS avg_price
FROM restaurants r
JOIN serves s ON r.restID = s.restID
JOIN foods  f ON s.foodID = f.foodID
GROUP BY r.restID, r.name;

-- Q2: Most expensive item at each restaurant
SELECT r.name AS restaurant, MAX(f.price) AS max_price
FROM restaurants r
JOIN serves s ON r.restID = s.restID
JOIN foods  f ON s.foodID = f.foodID
GROUP BY r.restID, r.name;

-- Q3: Menu variety, the number of distinct food types per restaurant
SELECT r.name AS restaurant, COUNT(DISTINCT f.type) AS food_type_count
FROM restaurants r
JOIN serves s ON r.restID = s.restID
JOIN foods  f ON s.foodID = f.foodID
GROUP BY r.restID, r.name;

-- Q4: Average price of the foods each chef's restaurants serve
SELECT c.name AS chef, ROUND(AVG(f.price), 2) AS avg_price
FROM chefs c
JOIN works  w ON c.chefID = w.chefID
JOIN serves s ON w.restID = s.restID
JOIN foods  f ON s.foodID = f.foodID
GROUP BY c.chefID, c.name;

-- Q5: Restaurant(s) with the highest average food price.
-- Uses a subquery so every tied restaurant is returned, not just the first row.
SELECT r.name AS restaurant, ROUND(AVG(f.price), 2) AS avg_price
FROM restaurants r
JOIN serves s ON r.restID = s.restID
JOIN foods  f ON s.foodID = f.foodID
GROUP BY r.restID, r.name
HAVING AVG(f.price) = (
  SELECT MAX(avg_p) FROM (
    SELECT AVG(f2.price) AS avg_p
    FROM serves s2 JOIN foods f2 ON s2.foodID = f2.foodID
    GROUP BY s2.restID
  ) t
);
