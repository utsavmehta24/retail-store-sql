# SQL Learning Project - Retail Store Database

A comprehensive SQL learning project featuring a retail store database with progressive difficulty levels. Perfect for beginners to intermediate SQL learners.

## 📋 Project Overview

This project provides hands-on practice with SQL through a realistic retail store database scenario. It covers fundamental to advanced SQL concepts including:

- Basic SELECT queries
- Filtering and formatting data
- Aggregate functions
- JOIN operations
- Subqueries
- Set operations (UNION, INTERSECT, EXCEPT)

## 🗄️ Database Schema

The `retail_store` database includes the following tables:

- **customers** - Customer information (ID, name, email, phone)
- **products** - Product catalog (ID, name, category, price, stock)
- **orders** - Order records (ID, customer, date, status, total)
- **order_items** - Line items for each order
- **payments** - Payment transactions
- **product_reviews** - Customer product reviews and ratings

## 🚀 Getting Started

### Prerequisites

- MySQL Server 8.0 or higher
- MySQL Workbench 8 (recommended) or any MySQL client

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/utsavmehta24/retail-store-sql.git
   cd retail-store-sql
   ```

2. **Create the database schema**
   ```sql
   -- Run this file first
   source 01_create_schema.sql
   ```

3. **Insert sample data**
   ```sql
   -- Run this file second
   source DataInsertionQueries.sql
   ```

4. **Run the learning modules** (in order)
   - `level_01_basics.sql` - Basic SELECT, WHERE, ORDER BY, LIMIT
   - `level_02_filtering_formatting.sql` - NULL handling, CONCAT, DATE_FORMAT
   - `level_03_aggregations.sql` - COUNT, SUM, AVG, GROUP BY, HAVING
   - `level_04_joins.sql` - INNER JOIN, LEFT JOIN, RIGHT JOIN
   - `level_05_subqueries.sql` - Subqueries in SELECT, WHERE, FROM
   - `level_06_set_operations.sql` - UNION, INTERSECT, EXCEPT

## 📖 How to Use

### Using MySQL Workbench

1. Open MySQL Workbench 8
2. Connect to your MySQL server
3. Go to **File → Open SQL Script**
4. Select the desired SQL file
5. Click the **Execute** button (⚡) or press `Ctrl+Shift+Enter`

### Using MySQL Command Line

```bash
mysql -u your_username -p < 01_create_schema.sql
mysql -u your_username -p < DataInsertionQueries.sql
mysql -u your_username -p < level_01_basics.sql
# Continue with other levels...
```

## 🔄 Reset Database

To start over from scratch:

```sql
DROP DATABASE IF EXISTS retail_store;
```

Then re-run the schema and data insertion scripts.

## 📚 Learning Path

### Level 1: Basics
- SELECT statements
- WHERE clause filtering
- DISTINCT values
- ORDER BY sorting
- LIMIT clause

### Level 2: Filtering & Formatting
- NULL handling (IS NULL, IS NOT NULL)
- Column aliases
- String functions (CONCAT, COALESCE)
- Date formatting (DATE_FORMAT)
- Complex WHERE conditions

### Level 3: Aggregations
- Aggregate functions (COUNT, SUM, AVG, MIN, MAX)
- GROUP BY clause
- HAVING clause
- Statistical analysis

### Level 4: Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Multiple table joins
- Join conditions

### Level 5: Subqueries
- Subqueries in SELECT
- Subqueries in WHERE
- Subqueries in FROM
- Correlated subqueries

### Level 6: Set Operations
- UNION and UNION ALL
- INTERSECT
- EXCEPT/MINUS
- Combining result sets

## 🎯 Learning Objectives

By completing this project, you will:

- ✅ Understand relational database design
- ✅ Write efficient SQL queries
- ✅ Master data filtering and sorting
- ✅ Perform complex joins across multiple tables
- ✅ Use aggregate functions for data analysis
- ✅ Work with subqueries and nested queries
- ✅ Combine data using set operations

## 🤝 Contributing

Contributions are welcome! Feel free to:

- Report bugs
- Suggest new query examples
- Improve documentation
- Add more learning levels

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

Utsav Mehta - [@utsavmehta24](https://github.com/utsavmehta24)

## 🙏 Acknowledgments

- Inspired by real-world retail database scenarios
- Designed for progressive SQL learning
- Community feedback and contributions

---

⭐ If you find this project helpful, please consider giving it a star!
