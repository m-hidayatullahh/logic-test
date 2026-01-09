-- ================================================
-- PROGRAMMER TEST - DATABASE SCHEMA
-- ================================================

CREATE DATABASE IF NOT EXISTS test_programmer;
USE test_programmer;

-- Drop tables jika sudah ada
DROP TABLE IF EXISTS Building;
DROP TABLE IF EXISTS City;
DROP TABLE IF EXISTS Country;

-- Tabel Country
CREATE TABLE Country (
    CountryID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL
);

-- Tabel City
CREATE TABLE City (
    CityID INT PRIMARY KEY,
    CountryID INT NOT NULL,
    Name VARCHAR(50) NOT NULL,
    Population INT NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES Country(CountryID)
);

-- Tabel Building
CREATE TABLE Building (
    BuildingID INT PRIMARY KEY,
    CityID INT NOT NULL,
    Name VARCHAR(50) NOT NULL,
    Floors INT NOT NULL,
    FOREIGN KEY (CityID) REFERENCES City(CityID)
);

-- Insert data Country
INSERT INTO Country (CountryID, Name) VALUES
(1, 'Indonesia'),
(2, 'Malaysia'),
(3, 'Singapura');

-- Insert data City
INSERT INTO City (CityID, CountryID, Name, Population) VALUES
(1, 1, 'Jakarta', 1000),
(2, 1, 'Bandung', 400),
(3, 1, 'Medan', 200),
(4, 2, 'Kuala Lumpur', 600),
(5, 2, 'Penang', 300),
(6, 2, 'Johor Bahru', 200),
(7, 3, 'Singapura', 400);

-- Insert data Building
INSERT INTO Building (BuildingID, CityID, Name, Floors) VALUES
(1, 1, 'Bidakara', 30),
(2, 1, 'Mulia Tower', 40),
(3, 2, 'Cihampelas Apart', 20),
(4, 4, 'Petronas', 70),
(5, 5, 'Standard Chartered', 35),
(6, 7, 'Marina Bays', 50),
(7, 7, 'Allianz Tower', 60);

-- Verifikasi data
SELECT '=== Country Table ===' as Info;
SELECT * FROM Country;

SELECT '=== City Table ===' as Info;
SELECT * FROM City;

SELECT '=== Building Table ===' as Info;
SELECT * FROM Building;