-- ================================================
-- PROGRAMMER TEST - QUERY SOLUTIONS
-- ================================================

USE test_programmer;

-- ================================================
-- SOAL 1.a: Munculkan kota dengan populasi > 500
-- ================================================
SELECT '=== SOAL 1.a: Kota dengan populasi > 500 ===' as Info;

SELECT * FROM City 
WHERE Population > 500;

-- Expected Output:
-- CityID | CountryID | Name         | Population
-- 1      | 1         | Jakarta      | 1000
-- 4      | 2         | Kuala Lumpur | 600


-- ================================================
-- SOAL 1.b: Munculkan kota yang tidak punya gedung
-- ================================================
SELECT '=== SOAL 1.b: Kota tanpa gedung ===' as Info;

SELECT c.* FROM City c
LEFT JOIN Building b ON c.CityID = b.CityID
WHERE b.BuildingID IS NULL;

-- Expected Output:
-- CityID | CountryID | Name        | Population
-- 3      | 1         | Medan       | 200
-- 6      | 2         | Johor Bahru | 200


-- ================================================
-- SOAL 1.c: Munculkan negara yang punya kota dengan populasi < 500
-- ================================================
SELECT '=== SOAL 1.c: Negara dengan kota populasi < 500 ===' as Info;

SELECT DISTINCT co.* FROM Country co
INNER JOIN City ci ON co.CountryID = ci.CountryID
WHERE ci.Population < 500;

-- Expected Output:
-- CountryID | Name
-- 1         | Indonesia
-- 2         | Malaysia
-- 3         | Singapura


-- ================================================
-- SOAL 1.d: Munculkan gedung di Indonesia dan Malaysia
-- ================================================
SELECT '=== SOAL 1.d: Gedung di Indonesia & Malaysia ===' as Info;

SELECT 
    b.BuildingID,
    b.Name as BuildingName,
    b.Floors,
    ci.Name as CityName,
    co.Name as CountryName
FROM Building b
INNER JOIN City ci ON b.CityID = ci.CityID
INNER JOIN Country co ON ci.CountryID = co.CountryID
WHERE co.Name IN ('Indonesia', 'Malaysia');

-- Expected Output:
-- BuildingID | BuildingName       | Floors | CityName      | CountryName
-- 1          | Bidakara           | 30     | Jakarta       | Indonesia
-- 2          | Mulia Tower        | 40     | Jakarta       | Indonesia
-- 3          | Cihampelas Apart   | 20     | Bandung       | Indonesia
-- 4          | Petronas           | 70     | Kuala Lumpur  | Malaysia
-- 5          | Standard Chartered | 35     | Penang        | Malaysia


-- ================================================
-- SOAL 1.e: Gedung di Indonesia & Malaysia dengan lantai > 40
-- ================================================
SELECT '=== SOAL 1.e: Gedung di Indonesia & Malaysia, lantai > 40 ===' as Info;

SELECT 
    b.BuildingID,
    b.Name as BuildingName,
    b.Floors,
    ci.Name as CityName,
    co.Name as CountryName
FROM Building b
INNER JOIN City ci ON b.CityID = ci.CityID
INNER JOIN Country co ON ci.CountryID = co.CountryID
WHERE co.Name IN ('Indonesia', 'Malaysia')
AND b.Floors > 40;

-- Expected Output:
-- BuildingID | BuildingName | Floors | CityName     | CountryName
-- 4          | Petronas     | 70     | Kuala Lumpur | Malaysia