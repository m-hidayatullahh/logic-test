# Programmer Test - Bangga Solution

Solusi lengkap untuk test programmer dari Bangga Solution. Repository ini berisi implementasi database SQL dan logic programming sesuai dengan soal yang diberikan.

## 📋 Daftar Isi

- [Struktur Project](#struktur-project)
- [Soal 1: Database & SQL Queries](#soal-1-database--sql-queries)
- [Soal 2: Logic Programming](#soal-2-logic-programming)
- [Cara Menjalankan](#cara-menjalankan)
- [Teknologi yang Digunakan](#teknologi-yang-digunakan)

## 📁 Struktur Project
```
programmer-test-bangga-solution/
├── database/
│   ├── schema.sql          # Database schema & data
│   └── queries.sql         # SQL queries untuk semua soal
├── logic-programming/
│   ├── php/
│   │   └── all_patterns.php    # Solusi pattern (PHP)
│   └── javascript/
│       └── all_patterns.js     # Solusi pattern (JavaScript)
├── screenshots/
│   └── (hasil output program)
├── README.md
└── .gitignore
```

## 🗄️ Soal 1: Database & SQL Queries

### Database Schema

**Tabel Country**
- CountryID (PK)
- Name

**Tabel City**
- CityID (PK)
- CountryID (FK)
- Name
- Population

**Tabel Building**
- BuildingID (PK)
- CityID (FK)
- Name
- Floors

### Query Solutions

#### a) Kota dengan populasi > 500
```sql
SELECT * FROM City WHERE Population > 500;
```

**Output:**
| CityID | CountryID | Name | Population |
|--------|-----------|------|------------|
| 1 | 1 | Jakarta | 1000 |
| 4 | 2 | Kuala Lumpur | 600 |

#### b) Kota yang tidak memiliki gedung
```sql
SELECT c.* FROM City c
LEFT JOIN Building b ON c.CityID = b.CityID
WHERE b.BuildingID IS NULL;
```

**Output:**
| CityID | CountryID | Name | Population |
|--------|-----------|------|------------|
| 3 | 1 | Medan | 200 |
| 6 | 2 | Johor Bahru | 200 |

#### c) Negara dengan kota populasi < 500
```sql
SELECT DISTINCT co.* FROM Country co
INNER JOIN City ci ON co.CountryID = ci.CountryID
WHERE ci.Population < 500;
```

**Output:**
| CountryID | Name |
|-----------|------|
| 1 | Indonesia |
| 2 | Malaysia |
| 3 | Singapura |

#### d) Gedung di Indonesia dan Malaysia
```sql
SELECT b.*, ci.Name as CityName, co.Name as CountryName 
FROM Building b
INNER JOIN City ci ON b.CityID = ci.CityID
INNER JOIN Country co ON ci.CountryID = co.CountryID
WHERE co.Name IN ('Indonesia', 'Malaysia');
```

**Output: 5 gedung** (Bidakara, Mulia Tower, Cihampelas Apart, Petronas, Standard Chartered)

#### e) Gedung di Indonesia & Malaysia dengan lantai > 40
```sql
SELECT b.*, ci.Name as CityName, co.Name as CountryName 
FROM Building b
INNER JOIN City ci ON b.CityID = ci.CityID
INNER JOIN Country co ON ci.CountryID = co.CountryID
WHERE co.Name IN ('Indonesia', 'Malaysia')
AND b.Floors > 40;
```

**Output: 1 gedung** (Petronas - 70 lantai)

## 🔢 Soal 2: Logic Programming

### Pattern A: Bintang Segitiga
```
*
**
***
****
*****
```

### Pattern B: Angka Descending
```
5 4 3 2 1
5 4 3 2
5 4 3
5 4
5
```

### Pattern C: Angka Ganjil
```
1
1 3
1 3 5
1 3 5 7
1 3 5 7 9
```

### Pattern D: Diamond Pattern
```
3 2 1
3 2
3
3 2
3 2 1
```

### Pattern E: Bilangan Prima
```
2 3 5 7 11
```

## 🚀 Cara Menjalankan

### Database (MySQL)

1. **Import schema:**
```bash
mysql -u root -p < database/schema.sql
```

2. **Jalankan queries:**
```bash
mysql -u root -p test_programmer < database/queries.sql
```

Atau via **phpMyAdmin**:
- Buka phpMyAdmin
- Import file `database/schema.sql`
- Jalankan queries dari `database/queries.sql`

### Logic Programming

**PHP:**
```bash
cd logic-programming/php
php all_patterns.php
```

**JavaScript:**
```bash
cd logic-programming/javascript
node all_patterns.js
```

## 🛠️ Teknologi yang Digunakan

- **Database**: MySQL 8.0+
- **Programming Languages**: 
  - PHP 8.0+
  - JavaScript (Node.js 14+)
- **Version Control**: Git & GitHub

## 📝 Catatan

- Semua query telah ditest dan menghasilkan output yang sesuai dengan soal
- Logic programming menggunakan loop (for/while) sesuai requirements
- Code sudah dilengkapi dengan comments untuk memudahkan pemahaman

## 👨‍💻 Author

**Dayat**
- Fullstack Developer
- Laravel | Vue.js | Oracle Database

---

© 2026 - Programmer Test Solution
```

**7. `screenshots/.gitkeep`**
```
# Placeholder untuk folder screenshots