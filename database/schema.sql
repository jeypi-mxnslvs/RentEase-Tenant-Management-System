-- =========================================================
-- RentEase Tenant Management System - Database Schema
-- Database Name: apartment
-- =========================================================

CREATE DATABASE IF NOT EXISTS `apartment` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `apartment`;

-- --------------------------------------------------------
-- Table structure for `building`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `building` (
    `building_id` INT AUTO_INCREMENT,
    `name` VARCHAR(255) UNIQUE NOT NULL,
    `latitude` DECIMAL(12,10) NULL,
    `longitude` DECIMAL(13,10) NULL,
    `street` VARCHAR(255) NULL,
    `barangay` VARCHAR(255) NULL,
    `city` VARCHAR(255) NULL,
    `province` VARCHAR(255) NULL,
    `postal_code` VARCHAR(20) NULL,
    `country` VARCHAR(100) NULL,
    `number_of_floors` VARCHAR(255) NOT NULL,
    `building_is_active` TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (`building_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `room`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `room` (
    `room_id` INT AUTO_INCREMENT,
    `building_id` INT NOT NULL,
    `floor_number` INT NOT NULL,
    `room_amount` DECIMAL(10,2) NOT NULL,
    `room_number` VARCHAR(255) NOT NULL,
    `capacity` INT NOT NULL,
    `room_status` VARCHAR(255) NOT NULL DEFAULT 'Available',
    PRIMARY KEY (`room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `user`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `user` (
    `user_id` INT AUTO_INCREMENT,
    `room_id` INT NULL,
    `building_id` INT NULL,
    `desired_room` INT NULL,
    `role` VARCHAR(255) NOT NULL,
    `date_registered` DATE NOT NULL,
    `account_status` VARCHAR(255) NOT NULL DEFAULT 'Active',
    `payment_priviledge` VARCHAR(255) NOT NULL DEFAULT 'Disabled',
    `tenant_priviledge` VARCHAR(255) NOT NULL DEFAULT 'Disabled',
    `deletion_approval` VARCHAR(255) NULL,
    PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `personal_info`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `personal_info` (
    `info_id` INT AUTO_INCREMENT,
    `user_id` INT NOT NULL,
    `first_name` VARCHAR(255) NOT NULL,
    `last_name` VARCHAR(255) NOT NULL,
    `middle_name` VARCHAR(255) NULL,
    `suffix` VARCHAR(255) NULL,
    `birthdate` DATE NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `gender` VARCHAR(255) NULL,
    `address` VARCHAR(100) NOT NULL,
    `phone_number` VARCHAR(100) NOT NULL,
    `img` TEXT NULL,
    PRIMARY KEY (`info_id`),
    KEY `fk_personal_info_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `credential`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `credential` (
    `credential_id` INT AUTO_INCREMENT,
    `user_id` INT NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`credential_id`),
    KEY `fk_credential_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `settings`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `settings` (
    `setting_key` VARCHAR(100) NOT NULL,
    `setting_value` TEXT NULL,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `system_settings`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `system_settings` (
    `key_name` VARCHAR(100) NOT NULL,
    `key_value` TEXT NULL,
    PRIMARY KEY (`key_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `notification`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `notification` (
    `notif_id` INT AUTO_INCREMENT,
    `user_id` INT NOT NULL,
    `notif_title` VARCHAR(255) NOT NULL,
    `notif_text` TEXT NOT NULL,
    `date_created` DATETIME NOT NULL,
    `notif_status` VARCHAR(255) NOT NULL DEFAULT 'unread',
    PRIMARY KEY (`notif_id`),
    KEY `fk_notification_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `maintenance_request`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `maintenance_request` (
    `maintenance_request_id` INT AUTO_INCREMENT,
    `room_id` INT NOT NULL,
    `issue_type` VARCHAR(255) NOT NULL,
    `description` TEXT NOT NULL,
    `date_requested` DATE NOT NULL,
    PRIMARY KEY (`maintenance_request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `status_request`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `status_request` (
    `status_request_id` INT AUTO_INCREMENT,
    `maintenance_request_id` INT NOT NULL,
    `update_message` VARCHAR(255) NOT NULL,
    `updated_at` DATE NULL,
    PRIMARY KEY (`status_request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `contract`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `contract` (
    `contract_id` INT AUTO_INCREMENT,
    `user_id` INT NULL,
    `start_date` DATE NOT NULL,
    `end_date` DATE NOT NULL,
    `terms` TEXT NOT NULL,
    `duration` VARCHAR(255) NOT NULL,
    `contract_status` VARCHAR(255) NOT NULL DEFAULT 'Active',
    `update_status` VARCHAR(255) NOT NULL DEFAULT 'Approved',
    PRIMARY KEY (`contract_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `payment`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `payment` (
    `payment_id` INT AUTO_INCREMENT,
    `contract_id` INT NOT NULL,
    `paid_on` DATETIME NULL,
    `due_date` DATE NULL,
    `payment_method` VARCHAR(255) NULL,
    PRIMARY KEY (`payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `rent_payment`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `rent_payment` (
    `rent_payment_id` INT AUTO_INCREMENT,
    `payment_id` INT NOT NULL,
    `expected_amount_due` DECIMAL(10,2) NULL,
    `tenant_payment` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    `balance` DECIMAL(10,2) NULL,
    PRIMARY KEY (`rent_payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `utility_payment`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `utility_payment` (
    `utility_payment_id` INT AUTO_INCREMENT,
    `payment_id` INT NOT NULL,
    `utility_type_id` INT NOT NULL,
    `amount` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (`utility_payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `payment_status`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `payment_status` (
    `status_id` INT AUTO_INCREMENT,
    `payment_id` INT NOT NULL,
    `status` VARCHAR(50) NOT NULL,
    `status_date` DATE NOT NULL,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `utility_type`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `utility_type` (
    `utility_type_id` INT AUTO_INCREMENT,
    `building_id` INT NOT NULL,
    `utility_name` VARCHAR(100) UNIQUE NOT NULL,
    PRIMARY KEY (`utility_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `otp`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `otp` (
    `otp_id` INT AUTO_INCREMENT,
    `user_id` INT NOT NULL,
    `otp_code` VARCHAR(255) NOT NULL,
    `used` TINYINT(1) DEFAULT 0,
    `expires_at` DATETIME NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`otp_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `guest_pass`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `guest_pass` (
    `guest_pass_id` INT AUTO_INCREMENT,
    `user_id` INT NOT NULL,
    `qr_token` VARCHAR(255) NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`guest_pass_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `guest_logs`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `guest_logs` (
    `guest_log_id` INT AUTO_INCREMENT,
    `id` INT NULL,
    `user_id` INT NULL,
    `name` VARCHAR(255) NULL,
    `guest_pass_id` INT NOT NULL,
    `date` VARCHAR(100) NOT NULL,
    `time_in` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `time_out` TIMESTAMP NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`guest_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `rules`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `rules` (
    `rules_id` INT AUTO_INCREMENT,
    `building_id` INT NOT NULL,
    `title` VARCHAR(100) NOT NULL,
    `rules_description` TEXT NOT NULL,
    `rules_status` VARCHAR(255) NOT NULL DEFAULT 'Active',
    PRIMARY KEY (`rules_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table structure for `change_log`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `change_log` (
    `log_id` INT AUTO_INCREMENT,
    `table_name` VARCHAR(100) NOT NULL,
    `action_type` VARCHAR(50) NOT NULL,
    `record_id` INT NOT NULL,
    `changed_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================================
-- Views
-- =========================================================

-- View: userall
CREATE OR REPLACE VIEW `userall` AS
SELECT 
    b.user_id,
    b.room_id,
    b.role,
    b.date_registered,
    b.account_status,
    b.desired_room,
    b.payment_priviledge,
    b.building_id,
    b.tenant_priviledge,
    b.deletion_approval,
    a.first_name,
    a.last_name,
    a.middle_name,
    a.suffix,
    a.birthdate,
    a.email,
    a.gender,
    a.address,
    a.phone_number,
    a.img,
    c.password
FROM `user` b
LEFT JOIN `personal_info` a ON a.user_id = b.user_id
LEFT JOIN `credential` c ON c.user_id = b.user_id;

-- View: payment_summary
CREATE OR REPLACE VIEW `payment_summary` AS
SELECT
    COUNT(CASE WHEN paid_on > due_date THEN 1 END) AS paymentlatetime,
    COUNT(CASE WHEN paid_on <= due_date THEN 1 END) AS paymentontime
FROM `payment`
WHERE YEAR(due_date) = YEAR(CURDATE()) AND MONTH(due_date) = MONTH(CURDATE());

-- View: total_amount
CREATE OR REPLACE VIEW `total_amount` AS
SELECT
    SUM(rp.tenant_payment) AS total_amount
FROM `payment` p
JOIN `rent_payment` rp ON p.payment_id = rp.payment_id
JOIN `payment_status` ps ON p.payment_id = ps.payment_id
WHERE YEAR(p.due_date) = YEAR(CURDATE()) 
  AND MONTH(p.due_date) = MONTH(CURDATE()) 
  AND ps.status IN ('PAID', 'LATE');

-- =========================================================
-- Stored Procedures & Triggers
-- =========================================================

DELIMITER //

CREATE PROCEDURE IF NOT EXISTS `GetEmployeeDetails`(
    IN contract_id_in INT, 
    IN amount_due_in DECIMAL(10,2), 
    IN paid_on_in DATE, 
    IN due_date_in DATE, 
    IN payment_method_in VARCHAR(30), 
    IN payment_id_in INT, 
    IN status_in VARCHAR(30), 
    IN status_date_in DATE
)
BEGIN
    INSERT INTO `payment`(`contract_id`, `paid_on`, `due_date`, `payment_method`) 
    VALUES(contract_id_in, paid_on_in, due_date_in, payment_method_in);
    
    INSERT INTO `payment_status`(`payment_id`, `status`, `status_date`) 
    VALUES(payment_id_in, status_in, status_date_in);
END //

CREATE TRIGGER `log_insert_maintenance`
AFTER INSERT ON `maintenance_request`
FOR EACH ROW
BEGIN
    INSERT INTO `change_log` (`table_name`, `action_type`, `record_id`)
    VALUES ('maintenance_request', 'INSERT', NEW.maintenance_request_id);
END //

CREATE TRIGGER `log_update_maintenance`
AFTER UPDATE ON `maintenance_request`
FOR EACH ROW
BEGIN
    INSERT INTO `change_log` (`table_name`, `action_type`, `record_id`)
    VALUES ('maintenance_request', 'UPDATE', OLD.maintenance_request_id);
END //

CREATE TRIGGER `log_insert_guest_logs`
AFTER INSERT ON `guest_logs`
FOR EACH ROW
BEGIN
    INSERT INTO `change_log` (`table_name`, `action_type`, `record_id`)
    VALUES ('guest_logs', 'INSERT', NEW.guest_log_id);
END //

CREATE TRIGGER `log_update_guest_logs`
AFTER UPDATE ON `guest_logs`
FOR EACH ROW
BEGIN
    INSERT INTO `change_log` (`table_name`, `action_type`, `record_id`)
    VALUES ('guest_logs', 'UPDATE', OLD.guest_log_id);
END //

DELIMITER ;
