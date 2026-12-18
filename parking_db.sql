-- Smart Parking System
-- Database: parking_db
-- Generated from the schema and sample records included with the project ZIP.
-- Import this file using phpMyAdmin.
-- IMPORTANT: Sample login passwords below are plain text because the current
-- project login code compares plain-text passwords. Use only for local testing
-- and change/remove these demo accounts before publishing or deploying.

CREATE DATABASE IF NOT EXISTS parking_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE parking_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS guest_parking_logs;
DROP TABLE IF EXISTS resident_parking_logs;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS parking_slots;
DROP TABLE IF EXISTS residents;
DROP TABLE IF EXISTS units;
DROP TABLE IF EXISTS wings;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','security') NOT NULL,
    mobile VARCHAR(15),
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE wings (
    wing_id INT AUTO_INCREMENT PRIMARY KEY,
    wing_name VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE units (
    unit_id INT AUTO_INCREMENT PRIMARY KEY,
    wing_id INT NOT NULL,
    unit_number VARCHAR(10) NOT NULL,
    floor_number INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_units_wing FOREIGN KEY (wing_id)
      REFERENCES wings(wing_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE residents (
    resident_id INT AUTO_INCREMENT PRIMARY KEY,
    unit_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    mobile VARCHAR(15),
    email VARCHAR(100),
    resident_type ENUM('owner','tenant') DEFAULT 'owner',
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_residents_unit FOREIGN KEY (unit_id)
      REFERENCES units(unit_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE vehicles (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    vehicle_number VARCHAR(20) UNIQUE NOT NULL,
    vehicle_type ENUM('2W','4W') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_vehicles_resident FOREIGN KEY (resident_id)
      REFERENCES residents(resident_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE parking_slots (
    slot_id INT AUTO_INCREMENT PRIMARY KEY,
    slot_number VARCHAR(20) UNIQUE NOT NULL,
    slot_type ENUM('resident','guest') NOT NULL,
    status ENUM('available','occupied','reserved','blocked') DEFAULT 'available',
    assigned_resident_id INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_slots_resident FOREIGN KEY (assigned_resident_id)
      REFERENCES residents(resident_id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE resident_parking_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    slot_id INT NOT NULL,
    entry_time DATETIME NOT NULL,
    exit_time DATETIME NULL,
    created_by INT,
    CONSTRAINT fk_reslogs_vehicle FOREIGN KEY (vehicle_id)
      REFERENCES vehicles(vehicle_id) ON DELETE CASCADE,
    CONSTRAINT fk_reslogs_slot FOREIGN KEY (slot_id)
      REFERENCES parking_slots(slot_id),
    CONSTRAINT fk_reslogs_user FOREIGN KEY (created_by)
      REFERENCES users(user_id)
) ENGINE=InnoDB;

CREATE TABLE guest_parking_logs (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    visitor_name VARCHAR(100) NOT NULL,
    mobile VARCHAR(15),
    visiting_unit_id INT NOT NULL,
    vehicle_number VARCHAR(20) NOT NULL,
    slot_id INT NOT NULL,
    entry_time DATETIME NOT NULL,
    exit_time DATETIME NULL,
    fine_amount DECIMAL(10,2) DEFAULT 0,
    created_by INT,
    CONSTRAINT fk_guestlogs_unit FOREIGN KEY (visiting_unit_id)
      REFERENCES units(unit_id),
    CONSTRAINT fk_guestlogs_slot FOREIGN KEY (slot_id)
      REFERENCES parking_slots(slot_id),
    CONSTRAINT fk_guestlogs_user FOREIGN KEY (created_by)
      REFERENCES users(user_id)
) ENGINE=InnoDB;

-- Demo accounts (plain-text passwords required by the current login PHP files).
INSERT INTO users (name, email, password, role, mobile, status) VALUES
('Admin', 'admin@society.com', 'admin123', 'admin', '9876543210', 'active'),
('Ramesh Patel', 'security1@society.com', 'security123', 'security', '9123456780', 'active'),
('Suresh Shah', 'security2@society.com', 'security123', 'security', '9234567890', 'active'),
('Mahesh Kumar', 'security3@society.com', 'security123', 'security', '9345678901', 'inactive');

INSERT INTO wings (wing_name) VALUES
('A Wing'), ('B Wing'), ('C Wing'), ('D Wing'), ('E Wing');

INSERT INTO units (wing_id, unit_number, floor_number) VALUES
(1,'101',1),(1,'102',1),(1,'103',1),(1,'104',1),
(1,'201',2),(1,'202',2),(1,'203',2),(1,'204',2),
(1,'301',3),(1,'302',3),(1,'303',3),(1,'304',3),
(2,'101',1),(2,'102',1),(2,'201',2),(2,'202',2),(2,'301',3),(2,'302',3),
(3,'101',1),(3,'102',1),(3,'201',2),(3,'202',2),
(4,'101',1),(4,'201',2),
(5,'101',1),(5,'102',1);

INSERT INTO residents (unit_id, name, mobile, email, resident_type, status) VALUES
(1,'Rajesh Patel','9876500001','rajesh.patel@gmail.com','owner','active'),
(2,'Mehul Shah','9876500002','mehul.shah@gmail.com','owner','active'),
(3,'Priya Desai','9876500003','priya.desai@gmail.com','tenant','active'),
(4,'Amit Joshi','9876500004','amit.joshi@gmail.com','owner','active'),
(5,'Neha Trivedi','9876500005','neha.trivedi@gmail.com','tenant','active'),
(13,'Karan Mehta','9876500006','karan.mehta@gmail.com','owner','active'),
(14,'Pooja Shah','9876500007','pooja.shah@gmail.com','tenant','active'),
(15,'Vikas Rana','9876500008','vikas.rana@gmail.com','owner','inactive'),
(19,'Sonal Patel','9876500009','sonal.patel@gmail.com','owner','active'),
(20,'Hardik Modi','9876500010','hardik.modi@gmail.com','tenant','active'),
(23,'Chirag Shah','9876500011','chirag.shah@gmail.com','owner','active'),
(25,'Bhavna Desai','9876500012','bhavna.desai@gmail.com','owner','active');

INSERT INTO vehicles (resident_id, vehicle_number, vehicle_type) VALUES
(1,'GJ01AB1234','4W'),(1,'GJ01CD5678','2W'),
(2,'GJ05EF4321','4W'),(3,'GJ01GH8765','2W'),
(4,'GJ27JK1111','4W'),(4,'GJ27LM2222','2W'),
(5,'GJ18NP3333','2W'),(6,'GJ01QR4444','4W'),
(7,'GJ05ST5555','2W'),(8,'GJ01UV6666','4W'),
(9,'GJ27WX7777','2W'),(10,'GJ18YZ8888','4W');

INSERT INTO parking_slots (slot_number, slot_type, status, assigned_resident_id) VALUES
('R-01','resident','occupied',1),
('R-02','resident','available',2),
('R-03','resident','occupied',3),
('R-04','resident','available',4),
('R-05','resident','reserved',5),
('R-06','resident','available',6),
('R-07','resident','occupied',7),
('R-08','resident','available',8),
('R-09','resident','blocked',9),
('R-10','resident','available',10),
('R-11','resident','available',NULL),
('R-12','resident','available',NULL),
('R-13','resident','available',NULL),
('R-14','resident','available',NULL),
('R-15','resident','available',NULL),
('G-01','guest','available',NULL),
('G-02','guest','occupied',NULL),
('G-03','guest','available',NULL),
('G-04','guest','available',NULL),
('G-05','guest','blocked',NULL);

INSERT INTO resident_parking_logs
(vehicle_id, slot_id, entry_time, exit_time, created_by) VALUES
(1,1,'2026-02-12 08:15:00','2026-02-12 18:30:00',2),
(2,2,'2026-02-13 09:00:00',NULL,2),
(3,3,'2026-02-11 10:20:00','2026-02-11 17:45:00',2),
(4,4,'2026-02-13 07:50:00',NULL,2),
(5,5,'2026-02-12 11:10:00','2026-02-12 15:25:00',2);

INSERT INTO guest_parking_logs
(visitor_name, mobile, visiting_unit_id, vehicle_number, slot_id,
 entry_time, exit_time, fine_amount, created_by) VALUES
('Ankit Sharma','9000011111',1,'GJ01AA1111',16,'2026-02-12 10:00:00','2026-02-12 12:30:00',0.00,2),
('Ravi Verma','9000022222',2,'GJ05BB2222',17,'2026-02-13 09:45:00',NULL,0.00,2),
('Kunal Mehta','9000033333',3,'GJ27CC3333',18,'2026-02-12 14:00:00','2026-02-12 20:30:00',200.00,2),
('Suresh Yadav','9000044444',5,'GJ18DD4444',19,'2026-02-13 08:20:00','2026-02-13 09:10:00',0.00,2),
('Vikram Singh','9000055555',1,'GJ01EE5555',20,'2026-02-13 11:30:00',NULL,0.00,2);
