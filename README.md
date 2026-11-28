# Zoomit SQL Database Analysis

## Project Overview

This project demonstrates practical SQL Server skills through database exploration, data manipulation, relationship analysis, and reporting queries using a database named `Zoomit.ir`.

The project focuses on extracting meaningful information from a content management database, working with related tables, and preparing reports based on content, authors, categories, tags, videos, and comments.

## Technologies

- Microsoft SQL Server
- T-SQL (Transact-SQL)
- SQL Server Management Studio (SSMS)

## Database Structure

The SQL scripts interact with tables including:

- Contents
- Authors
- Users
- Categories
- ContentTypes
- Comments
- Tags
- Videos
- Media
- ContentMedia
- Table_1
- Table_2

## Project Contents

### 1. Basic SQL Queries

30 numbered queries covering:

- SELECT statements
- Column selection
- WHERE conditions
- AND / OR operators
- LIKE filtering
- DISTINCT values
- ORDER BY
- INSERT operations
- UPDATE operations
- DELETE operations

### 2. Data Relationships and Corrections

The script also includes operations to correct content-category and content-tag relationships.

### 3. Analytical Reports

**Report 1 — Published News by Author**

Retrieves published news articles written by a specific author during the last month.

**Report 2 — Today's Samsung Smartphone Videos**

Retrieves videos associated with Samsung-tagged content in the Smartphones category, published on the current date.

**Report 3 — News and Comments Analysis**

Retrieves news articles in selected technology categories with a reading time under 10 minutes, including their associated comments.

## Key SQL Concepts Demonstrated

- INNER JOIN
- LEFT JOIN
- Multiple-table relationships
- Date filtering using GETDATE()
- DATEADD()
- Conditional INSERT operations using IF NOT EXISTS
- Data modification with UPDATE and DELETE
- IDENTITY_INSERT

## How to Run

1. Restore or connect to a compatible SQL Server database.
2. Open `sql/SQLQuery1.sql` in SQL Server Management Studio.
3. Ensure the database name is `Zoomit.ir`, or update the USE statements accordingly.
4. Execute the queries individually after reviewing their effects.

## Important Notes

- This project requires an existing database with the expected schema and table structures.
- Some queries insert, update, or delete records.
- Review data-modification statements before execution.
- Do not execute these scripts against a production database without proper authorization and backups.

## Project Purpose

The purpose of this project is to demonstrate practical SQL querying, relational database operations, and report development through a real-world-style technology content database.

---

**Author:** Soheil Asefi
