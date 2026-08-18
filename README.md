# RentEase – Tenant Management System

[![PHP](https://img.shields.io/badge/PHP-7.4%2B-777BB4?style=flat-square&logo=php&logoColor=white)](https://www.php.net/)
[![MySQL](https://img.shields.io/badge/MySQL-5.7%2B-4479A1?style=flat-square&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3-7952B3?style=flat-square&logo=bootstrap&logoColor=white)](https://getbootstrap.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)

A comprehensive, web-based property and tenant management system designed to streamline rental operations, lease tracking, payment accounting, maintenance workflows, and guest management for property owners and tenants.

---

## 📌 Table of Contents
- [Overview](#-overview)
- [Team & Contributions](#-team--contributions)
- [Key Features](#-key-features)
- [Project Directory Structure](#-project-directory-structure)
- [Tech Stack](#-tech-stack)
- [Getting Started](#-getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation & Setup](#installation--setup)
  - [Database Configuration](#database-configuration)
  - [Email / SMTP Configuration](#email--smtp-configuration)
- [User Roles & Permissions](#-user-roles--permissions)
- [License](#-license)

---

## 👥 Team & Contributions

This project was developed collaboratively as a team project.

### My Role: UI / Frontend Developer
- **Landing Page & Branding:** Designed and implemented the responsive landing page, navigation, and map integration.
- **Portal Interfaces:** Structured and styled responsive dashboard interfaces for Landlord and Tenant modules.
- **UI/UX Design:** Implemented modal workflows, status indicators, and notification badges using Bootstrap and custom CSS.
- **Frontend Interactivity:** Integrated client-side validations, charts, and table interactions.

---

## 🏢 Overview

**RentEase** simplifies rental property management by connecting building owners, landlords, and tenants on a single unified platform. 

- **Property Owners & Landlords** can track occupancy rates, manage contracts, log utility billing, resolve maintenance requests, send notifications, and generate downloadable PDF reports.
- **Tenants** can review lease agreements, check real-time payment history, request room maintenance, and generate digital QR guest passes.

---

## ✨ Key Features

### 🛡️ Building Owner & Landlord Panel
- **Analytics & Dashboard:** Live metrics on tenant count, active leases, overdue balances, and revenue.
- **Tenant Management:** Full CRUD operations for tenant records, approval workflows, and archiving.
- **Lease & Contract Tracking:** Automated contract expiration checks and status updates.
- **Billing & Utility Management:** Track rent collections, partial payments, and utility assignments.
- **Maintenance Ticketing:** Receive and update status on tenant repair requests.
- **Digital Guest Pass & QR Scanner:** Scan and verify guest passes with timestamp logging.
- **Reports & PDF Export:** Export financial summaries, tenant directories, and guest logs to PDF.
- **Automated Notifications:** Send SMS/Email notifications and daily rent reminders.

### 👤 Tenant Portal
- **Lease Status:** View contract duration, terms, and renewal options.
- **Payment History:** Real-time visibility into past and upcoming dues.
- **Maintenance Requests:** Submit issue tickets with priority levels and descriptions.
- **Guest Registration:** Generate digital QR guest passes and download PDF passes.
- **Profile & Security:** Manage personal profile details with OTP-secured password management.

---

## 📂 Project Directory Structure

```text
RentEase/
├── assets/                          # Landing page public assets
│   ├── css/                         # Landing page styles
│   ├── images/                      # Branding, logos, and banners
│   └── js/                          # Landing page scripts
├── database/                        # Database scripts & schema
│   ├── schema.sql                   # Full database tables, views, triggers & procedures
│   └── README.md                    # Database import instructions
├── pages/                           # Application core
│   ├── buildingowner/               # Owner dashboard & management modules
│   ├── landlord/                    # Landlord management & report modules
│   ├── tenant/                      # Tenant dashboard & self-service modules
│   ├── includes/                    # Shared includes & backend helpers
│   │   ├── config.php               # Local environment configuration (DB & SMTP)
│   │   ├── config.example.php       # Configuration template
│   │   ├── database.php             # Database connection handler (PDO & MySQLi)
│   │   ├── mailer.php               # Reusable PHPMailer configuration helper
│   │   └── update_expired_contract.php # Expiration maintenance script
│   ├── css/                         # Portal stylesheets
│   ├── js/                          # Portal scripts & chart logic
│   ├── images/                      # UI icons, help guides & profile placeholders
│   ├── index.php                    # Portal router & daily maintenance trigger
│   ├── login.php                    # User authentication
│   ├── signup.php                   # Tenant registration
│   ├── signuplandlord.php           # Landlord registration
│   └── reset_password.php           # Password recovery
├── composer.json                    # Composer dependencies (PHPMailer, Dompdf)
├── index.php                        # Main landing page
├── .gitignore                       # Git ignore rules
└── README.md                        # Project documentation
```

---

## 🛠️ Tech Stack

- **Backend:** PHP 7.4+
- **Database:** MySQL 5.7+ / MariaDB
- **Frontend:** HTML5, CSS3, JavaScript (ES6+), Bootstrap 5.3, RemixIcon, FontAwesome
- **Mapping:** Leaflet.js / OpenStreetMap
- **PDF & QR Engine:** Dompdf, PHP QR Code
- **Mailing:** PHPMailer (SMTP with TLS/SSL)

---

## 🚀 Getting Started

### Prerequisites
- **Web Server:** [XAMPP](https://www.apachefriends.org/), WampServer, or LAMP stack (Apache + PHP 7.4+ + MySQL)
- **Composer** *(Optional for installing external PHP packages)*

### Installation & Setup

1. **Clone the Repository**
   ```bash
   git clone https://github.com/your-username/RentEase.git
   ```

2. **Move to Server Root**
   Move the project folder into your web server's document root:
   - **XAMPP (Windows):** `C:/xampp/htdocs/RentEase`
   - **XAMPP (Linux):** `/opt/lampp/htdocs/RentEase`
   - **Apache (Linux):** `/var/www/html/RentEase`

3. **Import the Database**
   - Open **phpMyAdmin** (`http://localhost/phpmyadmin`).
   - Create a database named `apartment`.
   - Import [`database/schema.sql`](database/schema.sql).

4. **Configure Environment**
   - Copy `pages/includes/config.example.php` to `pages/includes/config.php`:
     ```bash
     cp pages/includes/config.example.php pages/includes/config.php
     ```
   - Update your database and email credentials in `pages/includes/config.php`:
     ```php
     // Database Settings
     define('DB_SERVER', 'localhost');
     define('DB_USER', 'root');
     define('DB_PASS', '');
     define('DB_NAME', 'apartment');

     // SMTP Settings (Optional, for notifications & OTP)
     define('SMTP_HOST', 'smtp.gmail.com');
     define('SMTP_USER', 'your_email@gmail.com');
     define('SMTP_PASS', 'your_gmail_app_password');
     define('SMTP_PORT', 587);
     ```

5. **Launch the System**
   - Start Apache and MySQL from your XAMPP/WAMP control panel.
   - Open your browser and navigate to:
     ```
     http://localhost/RentEase
     ```

---

## 👥 User Roles & Permissions

| Role | Description |
| :--- | :--- |
| **Building Owner** | System Administrator with full access to buildings, rooms, landlords, rules, and global analytics. |
| **Landlord** | Manages assigned tenants, records rent payments, issues notices, and processes maintenance. |
| **Tenant** | Manages personal lease information, views payments, creates maintenance requests, and generates guest passes. |

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
