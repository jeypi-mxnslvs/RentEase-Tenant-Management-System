# RentEase Database Setup

This directory contains the database initialization schema for RentEase.

## Database Details
- **Default Database Name:** `apartment`
- **Engine:** `InnoDB`
- **Charset:** `utf8mb4`

## Import Instructions

### Option 1: Using phpMyAdmin
1. Open phpMyAdmin (e.g. at `http://localhost/phpmyadmin`).
2. Click on the **Import** tab.
3. Choose the `schema.sql` file from this folder.
4. Click **Go** / **Import**.

### Option 2: Using MySQL Command Line
Run the following command in your terminal:
```bash
mysql -u root -p < database/schema.sql
```
*(Leave password blank or enter your MySQL root password when prompted)*

## Default Database Configuration
The application connects using settings defined in `pages/includes/config.php` (copy from `pages/includes/config.example.php`).
