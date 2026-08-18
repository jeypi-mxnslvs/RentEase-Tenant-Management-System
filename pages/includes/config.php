<?php
/**
 * RentEase - Central Configuration File
 */

// Database Configuration
if (!defined('DB_SERVER')) define('DB_SERVER', getenv('DB_SERVER') ?: 'localhost');
if (!defined('DB_USER'))   define('DB_USER', getenv('DB_USER') ?: 'root');
if (!defined('DB_PASS'))   define('DB_PASS', getenv('DB_PASS') !== false ? getenv('DB_PASS') : '');
if (!defined('DB_NAME'))   define('DB_NAME', getenv('DB_NAME') ?: 'apartment');

// SMTP / Email Configuration
if (!defined('SMTP_HOST'))       define('SMTP_HOST', getenv('SMTP_HOST') ?: 'smtp.gmail.com');
if (!defined('SMTP_USER'))       define('SMTP_USER', getenv('SMTP_USER') ?: 'your_email@gmail.com');
if (!defined('SMTP_PASS'))       define('SMTP_PASS', getenv('SMTP_PASS') ?: 'your_app_password');
if (!defined('SMTP_PORT'))       define('SMTP_PORT', (int)(getenv('SMTP_PORT') ?: 587));
if (!defined('SMTP_SECURE'))     define('SMTP_SECURE', getenv('SMTP_SECURE') ?: 'tls');
if (!defined('SMTP_FROM_EMAIL')) define('SMTP_FROM_EMAIL', getenv('SMTP_FROM_EMAIL') ?: (defined('SMTP_USER') ? SMTP_USER : 'your_email@gmail.com'));
if (!defined('SMTP_FROM_NAME'))  define('SMTP_FROM_NAME', getenv('SMTP_FROM_NAME') ?: 'RentEase Tenant Management');
