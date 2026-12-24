
-- Papa Georgios (PG) Restaurant Database
-- CS 488 Database Systems 
-- Arun Kumar Yadav 
-- Run this file top to bottom .
--   * Parent tables are created before the child tables that reference them,
--     and each table's sample data is inserted right after it is created.
--   * FOREIGN_KEY_CHECKS is never turned off, so a misplaced statement raises an error.
--   * Every foreign key has ON UPDATE CASCADE and an explicit ON DELETE rule:
--       RESTRICT = keep history/financial records, CASCADE = delete dependent detail
--       rows, SET NULL = keep the row but clear an optional link.


DROP DATABASE IF EXISTS pg_restaurant2026;
CREATE DATABASE pg_restaurant2026 DEFAULT CHARACTER SET utf8mb4;
USE pg_restaurant2026;

-- ----------------------------------------------------------------------------
-- Independent (parent) tables - no foreign keys
-- ----------------------------------------------------------------------------

CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `customers` (`customer_id`, `first_name`, `last_name`, `phone`, `email`, `address`) VALUES
  (1, 'John', 'Smith', '202-555-0101', 'john.smith@example.com', '123 Main Street'),
  (2, 'Emily', 'Johnson', '202-555-0102', 'emily.johnson@example.com', '456 Oak Avenue'),
  (3, 'Michael', 'Brown', '202-555-0103', 'michael.brown@example.com', '789 Pine Road'),
  (4, 'Sarah', 'Davis', '202-555-0104', 'sarah.davis@example.com', '321 Maple Drive'),
  (5, 'David', 'Wilson', '202-555-0105', 'david.wilson@example.com', '654 Cedar Lane');

CREATE TABLE `employees` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `date_of_birth` date NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `hire_date` date NOT NULL,
  PRIMARY KEY (`employee_id`),
  CONSTRAINT `chk_hire_after_birth` CHECK (hire_date > date_of_birth)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `employees` (`employee_id`, `first_name`, `last_name`, `date_of_birth`, `address`, `phone`, `email`, `hire_date`) VALUES
  (1, 'Robert', 'Johnson', '1985-03-15', '101 Main Street', '202-555-0111', 'robert@example.com', '2022-01-10'),
  (2, 'Maria', 'Garcia', '1990-07-20', '202 Oak Avenue', '202-555-0112', 'maria@example.com', '2023-02-15'),
  (3, 'James', 'Williams', '1995-11-08', '303 Pine Road', '202-555-0113', 'james@example.com', '2024-03-20'),
  (4, 'Sophia', 'Martinez', '1998-05-12', '404 Maple Drive', '202-555-0114', 'sophia@example.com', '2025-04-10'),
  (5, 'Daniel', 'Brown', '1993-09-25', '505 Cedar Lane', '202-555-0115', 'daniel@example.com', '2025-06-01');

CREATE TABLE `job_roles` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  `pay_type` varchar(20) NOT NULL,
  PRIMARY KEY (`role_id`),
  CONSTRAINT `uq_role_name` UNIQUE (`role_name`),
  CONSTRAINT `chk_pay_type` CHECK (pay_type IN ('Salaried','Hourly'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `job_roles` (`role_id`, `role_name`, `pay_type`) VALUES
  (1, 'Restaurant Manager', 'Salaried'),
  (2, 'Head Chef', 'Salaried'),
  (3, 'Line Cook', 'Hourly'),
  (4, 'Server', 'Hourly'),
  (5, 'Cashier', 'Hourly');

CREATE TABLE `qualifications` (
  `qualification_id` int NOT NULL AUTO_INCREMENT,
  `qualification_name` varchar(100) NOT NULL,
  `qualification_type` varchar(50) NOT NULL,
  PRIMARY KEY (`qualification_id`),
  CONSTRAINT `chk_qualification_type` CHECK (qualification_type IN ('Certification','Degree'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `qualifications` (`qualification_id`, `qualification_name`, `qualification_type`) VALUES
  (1, 'Food Handler Certification', 'Certification'),
  (2, 'Food Protection Manager Certification', 'Certification'),
  (3, 'Culinary Arts Degree', 'Degree'),
  (4, 'Hospitality Management Degree', 'Degree'),
  (5, 'Food Allergen Awareness Training', 'Certification');

CREATE TABLE `serving_sizes` (
  `size_id` int NOT NULL AUTO_INCREMENT,
  `size_name` varchar(30) NOT NULL,
  PRIMARY KEY (`size_id`),
  CONSTRAINT `uq_size_name` UNIQUE (`size_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `serving_sizes` (`size_id`, `size_name`) VALUES
  (1, 'Small'),
  (2, 'Medium'),
  (3, 'Large'),
  (4, 'Family');

CREATE TABLE `menu_categories` (
  `menu_category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,
  PRIMARY KEY (`menu_category_id`),
  CONSTRAINT `uq_menu_category_name` UNIQUE (`category_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_categories` (`menu_category_id`, `category_name`, `description`) VALUES
  (1, 'Pizza', 'Freshly prepared pizzas'),
  (2, 'Appetizers', 'Starters and small plates'),
  (3, 'Pasta', 'Italian pasta dishes'),
  (4, 'Desserts', 'Sweet dishes'),
  (5, 'Beverages', 'Hot and cold drinks');

CREATE TABLE `inventory_categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  PRIMARY KEY (`category_id`),
  CONSTRAINT `uq_inventory_category_name` UNIQUE (`category_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `inventory_categories` (`category_id`, `category_name`) VALUES
  (1, 'Produce'),
  (2, 'Dairy'),
  (3, 'Meat and Poultry'),
  (4, 'Dry Goods'),
  (5, 'Beverages');

CREATE TABLE `vendors` (
  `vendor_id` int NOT NULL AUTO_INCREMENT,
  `vendor_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`vendor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `vendors` (`vendor_id`, `vendor_name`, `phone`, `email`, `address`) VALUES
  (1, 'Fresh Farm Suppliers', '202-555-0201', 'contact@freshfarm.example.com', '100 Farm Road'),
  (2, 'Italian Food Distributors', '202-555-0202', 'sales@italianfood.example.com', '200 Market Street'),
  (3, 'Restaurant Beverage Supply', '202-555-0203', 'orders@beveragesupply.example.com', '300 Commerce Avenue');

CREATE TABLE `order_statuses` (
  `status_id` int NOT NULL AUTO_INCREMENT,
  `status_code` varchar(30) NOT NULL,
  `status_description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  CONSTRAINT `uq_status_code` UNIQUE (`status_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `order_statuses` (`status_id`, `status_code`, `status_description`) VALUES
  (1, 'PLACED', 'Order received from customer'),
  (2, 'PREPARING', 'Restaurant is preparing the order'),
  (3, 'READY', 'Order is ready for pickup or serving'),
  (4, 'COMPLETED', 'Order delivered or served'),
  (5, 'CANCELLED', 'Order cancelled');

-- ----------------------------------------------------------------------------
-- Employees: history, qualifications, scheduling, pay, supervision
-- ----------------------------------------------------------------------------

CREATE TABLE `employee_job_history` (
  `job_history_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `role_id` int NOT NULL,
  `employment_status` varchar(30) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`job_history_id`),
  CONSTRAINT `fk_job_history_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_job_history_role` FOREIGN KEY (`role_id`) REFERENCES `job_roles` (`role_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_job_status` CHECK (employment_status IN ('Active','Promoted','On Leave','Terminated')),
  CONSTRAINT `chk_job_dates` CHECK (end_date IS NULL OR end_date >= start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `employee_job_history` (`job_history_id`, `employee_id`, `role_id`, `employment_status`, `start_date`, `end_date`) VALUES
  (1, 1, 1, 'Active', '2022-01-10', NULL),
  (2, 2, 2, 'Active', '2023-02-15', NULL),
  (3, 3, 3, 'Active', '2024-03-20', NULL),
  (4, 4, 4, 'Active', '2025-04-10', NULL),
  (5, 5, 5, 'Active', '2025-06-01', NULL);

CREATE TABLE `employee_pay_history` (
  `pay_history_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `pay_rate` decimal(10,2) NOT NULL,
  `effective_from` date NOT NULL,
  `effective_to` date DEFAULT NULL,
  PRIMARY KEY (`pay_history_id`),
  CONSTRAINT `fk_pay_history_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_pay_rate` CHECK (pay_rate > 0),
  CONSTRAINT `chk_pay_dates` CHECK (effective_to IS NULL OR effective_to >= effective_from)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `employee_pay_history` (`pay_history_id`, `employee_id`, `pay_rate`, `effective_from`, `effective_to`) VALUES
  (1, 1, 65000.00, '2022-01-10', NULL),
  (2, 2, 55000.00, '2023-02-15', NULL),
  (3, 3, 18.00, '2024-03-20', NULL),
  (4, 4, 12.00, '2025-04-10', NULL),
  (5, 5, 14.00, '2025-06-01', NULL);

CREATE TABLE `employee_qualifications` (
  `employee_qualification_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `qualification_id` int NOT NULL,
  `date_obtained` date NOT NULL,
  `expiration_date` date DEFAULT NULL,
  PRIMARY KEY (`employee_qualification_id`),
  CONSTRAINT `fk_emp_qual_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_emp_qual_qualification` FOREIGN KEY (`qualification_id`) REFERENCES `qualifications` (`qualification_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_qualification_dates` CHECK (expiration_date IS NULL OR expiration_date >= date_obtained)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `employee_qualifications` (`employee_qualification_id`, `employee_id`, `qualification_id`, `date_obtained`, `expiration_date`) VALUES
  (1, 1, 4, '2019-05-20', NULL),
  (2, 1, 2, '2024-02-01', '2029-02-01'),
  (3, 2, 3, '2021-05-15', NULL),
  (4, 2, 1, '2025-05-01', '2028-05-01'),
  (5, 2, 5, '2025-06-15', '2028-06-15'),
  (6, 3, 1, '2024-01-10', '2027-01-10'),
  (7, 4, 1, '2025-03-10', '2028-03-10'),
  (8, 5, 1, '2025-05-01', '2028-05-01');

CREATE TABLE `employee_schedules` (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `shift_start` datetime NOT NULL,
  `shift_end` datetime NOT NULL,
  PRIMARY KEY (`schedule_id`),
  CONSTRAINT `fk_schedule_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_shift_hours` CHECK (shift_end > shift_start AND TIME(shift_start) >= '10:00:00' AND shift_end <= DATE_ADD(DATE(shift_start), INTERVAL 1 DAY))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `employee_schedules` (`schedule_id`, `employee_id`, `shift_start`, `shift_end`) VALUES
  (1, 1, '2026-11-28 10:00:00', '2026-11-28 18:00:00'),
  (2, 2, '2026-11-28 10:00:00', '2026-11-28 18:00:00'),
  (3, 3, '2026-11-28 11:00:00', '2026-11-28 19:00:00'),
  (4, 4, '2026-11-28 12:00:00', '2026-11-28 20:00:00'),
  (5, 5, '2026-11-28 10:00:00', '2026-11-28 18:00:00'),
  (6, 1, '2026-11-29 10:00:00', '2026-11-29 18:00:00'),
  (7, 2, '2026-11-29 10:00:00', '2026-11-29 18:00:00'),
  (8, 3, '2026-11-29 11:00:00', '2026-11-29 19:00:00'),
  (9, 4, '2026-11-29 12:00:00', '2026-11-29 20:00:00'),
  (10, 5, '2026-11-29 10:00:00', '2026-11-29 18:00:00');

CREATE TABLE `employee_supervisors` (
  `supervision_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `supervisor_id` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`supervision_id`),
  CONSTRAINT `fk_supervisor_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_supervisor_manager` FOREIGN KEY (`supervisor_id`) REFERENCES `employees` (`employee_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_supervision_dates` CHECK (end_date IS NULL OR end_date >= start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `employee_supervisors` (`supervision_id`, `employee_id`, `supervisor_id`, `start_date`, `end_date`) VALUES
  (1, 2, 1, '2023-02-15', NULL),
  (2, 3, 2, '2024-03-20', NULL),
  (3, 4, 1, '2025-04-10', NULL),
  (4, 5, 1, '2025-06-01', NULL);

CREATE TABLE `time_clock_entries` (
  `time_clock_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `clock_in` datetime NOT NULL,
  `clock_out` datetime DEFAULT NULL,
  PRIMARY KEY (`time_clock_id`),
  CONSTRAINT `fk_time_clock_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_clock_times` CHECK (clock_out IS NULL OR clock_out > clock_in)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `time_clock_entries` (`time_clock_id`, `employee_id`, `clock_in`, `clock_out`) VALUES
  (1, 3, '2026-11-28 11:00:00', '2026-11-28 19:00:00'),
  (2, 4, '2026-11-28 12:10:00', '2026-11-28 20:00:00'),
  (3, 5, '2026-11-28 10:00:00', '2026-11-28 18:15:00'),
  (4, 3, '2026-11-29 11:00:00', '2026-11-29 19:00:00'),
  (5, 4, '2026-11-29 12:10:00', '2026-11-29 20:00:00'),
  (6, 5, '2026-11-29 10:00:00', '2026-11-29 18:15:00');

-- ----------------------------------------------------------------------------
-- Menu
-- ----------------------------------------------------------------------------

CREATE TABLE `menu_items` (
  `menu_item_id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `menu_category_id` int NOT NULL,
  PRIMARY KEY (`menu_item_id`),
  CONSTRAINT `fk_menu_item_category` FOREIGN KEY (`menu_category_id`) REFERENCES `menu_categories` (`menu_category_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_items` (`menu_item_id`, `item_name`, `description`, `menu_category_id`) VALUES
  (1, 'Margherita Pizza', 'Pizza with tomato and mozzarella', 1),
  (2, 'Garlic Bread', 'Toasted bread with garlic butter', 2),
  (3, 'Chicken Alfredo', 'Pasta with creamy Alfredo sauce', 3),
  (4, 'Tiramisu', 'Classic Italian dessert', 4),
  (5, 'Coca-Cola', 'Cold soft drink', 5);

CREATE TABLE `menu_item_sizes` (
  `menu_item_size_id` int NOT NULL AUTO_INCREMENT,
  `menu_item_id` int NOT NULL,
  `size_id` int NOT NULL,
  PRIMARY KEY (`menu_item_size_id`),
  CONSTRAINT `uq_menu_item_size` UNIQUE (`menu_item_id`, `size_id`),
  CONSTRAINT `fk_menu_item_sizes_item` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`menu_item_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_menu_item_sizes_size` FOREIGN KEY (`size_id`) REFERENCES `serving_sizes` (`size_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_item_sizes` (`menu_item_size_id`, `menu_item_id`, `size_id`) VALUES
  (1, 1, 1),
  (2, 1, 2),
  (3, 1, 3),
  (4, 1, 4),
  (5, 2, 1),
  (6, 2, 3),
  (7, 3, 2),
  (8, 3, 3),
  (9, 4, 1),
  (10, 5, 1),
  (11, 5, 2),
  (12, 5, 3);

CREATE TABLE `menu_price_history` (
  `price_history_id` int NOT NULL AUTO_INCREMENT,
  `menu_item_size_id` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `effective_from` date NOT NULL,
  `effective_to` date DEFAULT NULL,
  PRIMARY KEY (`price_history_id`),
  CONSTRAINT `fk_price_history_menu_item_size` FOREIGN KEY (`menu_item_size_id`) REFERENCES `menu_item_sizes` (`menu_item_size_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_price` CHECK (price >= 0),
  CONSTRAINT `chk_price_dates` CHECK (effective_to IS NULL OR effective_to >= effective_from)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_price_history` (`price_history_id`, `menu_item_size_id`, `price`, `effective_from`, `effective_to`) VALUES
  (1, 1, 9.99, '2026-11-27', NULL),
  (2, 2, 12.99, '2026-11-27', NULL),
  (3, 3, 15.99, '2026-11-27', NULL),
  (4, 4, 19.99, '2026-11-27', NULL),
  (5, 5, 4.99, '2026-11-27', NULL),
  (6, 6, 8.49, '2026-11-27', NULL),
  (7, 7, 13.99, '2026-11-27', NULL),
  (8, 8, 17.99, '2026-11-27', NULL),
  (9, 9, 6.49, '2026-11-27', NULL),
  (10, 10, 2.49, '2026-11-27', NULL),
  (11, 11, 3.49, '2026-11-27', NULL),
  (12, 12, 4.49, '2026-11-27', NULL);

CREATE TABLE `menu_item_required_qualifications` (
  `requirement_id` int NOT NULL AUTO_INCREMENT,
  `menu_item_id` int NOT NULL,
  `qualification_id` int NOT NULL,
  PRIMARY KEY (`requirement_id`),
  CONSTRAINT `uq_menu_item_qualification` UNIQUE (`menu_item_id`, `qualification_id`),
  CONSTRAINT `fk_req_menu_item` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`menu_item_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_req_qualification` FOREIGN KEY (`qualification_id`) REFERENCES `qualifications` (`qualification_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_item_required_qualifications` (`requirement_id`, `menu_item_id`, `qualification_id`) VALUES
  (1, 1, 1),
  (2, 2, 1),
  (3, 3, 1),
  (4, 3, 5),
  (5, 4, 3);

-- ----------------------------------------------------------------------------
-- Inventory and suppliers
-- ----------------------------------------------------------------------------

CREATE TABLE `inventory_items` (
  `inventory_item_id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `current_quantity` decimal(10,2) NOT NULL,
  `reorder_threshold` decimal(10,2) NOT NULL,
  `unit_of_measure` varchar(20) NOT NULL,
  PRIMARY KEY (`inventory_item_id`),
  CONSTRAINT `fk_inventory_category` FOREIGN KEY (`category_id`) REFERENCES `inventory_categories` (`category_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_inventory_quantity` CHECK (current_quantity >= 0),
  CONSTRAINT `chk_reorder_threshold` CHECK (reorder_threshold >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `inventory_items` (`inventory_item_id`, `category_id`, `item_name`, `current_quantity`, `reorder_threshold`, `unit_of_measure`) VALUES
  (1, 1, 'Fresh Tomatoes', 30.00, 10.00, 'kg'),
  (2, 2, 'Mozzarella Cheese', 20.00, 5.00, 'kg'),
  (3, 3, 'Chicken Breast', 8.00, 10.00, 'kg'),
  (4, 4, 'Pasta', 40.00, 15.00, 'kg'),
  (5, 5, 'Coca-Cola', 100.00, 20.00, 'bottles');

CREATE TABLE `inventory_transactions` (
  `inventory_transaction_id` int NOT NULL AUTO_INCREMENT,
  `inventory_item_id` int NOT NULL,
  `transaction_type` varchar(30) NOT NULL,
  `quantity_change` decimal(10,2) NOT NULL,
  `transaction_datetime` datetime NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`inventory_transaction_id`),
  CONSTRAINT `fk_inventory_transaction_item` FOREIGN KEY (`inventory_item_id`) REFERENCES `inventory_items` (`inventory_item_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_inv_trans_type` CHECK (transaction_type IN ('INITIAL_STOCK','PURCHASE','USAGE','WASTE','ADJUSTMENT')),
  CONSTRAINT `chk_quantity_change` CHECK (quantity_change <> 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `inventory_transactions` (`inventory_transaction_id`, `inventory_item_id`, `transaction_type`, `quantity_change`, `transaction_datetime`, `notes`) VALUES
  (1, 1, 'INITIAL_STOCK', 30.00, '2026-11-28 09:00:00', 'Initial stock of Fresh Tomatoes'),
  (2, 2, 'INITIAL_STOCK', 20.00, '2026-11-28 09:00:00', 'Initial stock of Mozzarella Cheese'),
  (3, 3, 'INITIAL_STOCK', 8.00, '2026-11-28 09:00:00', 'Initial stock of Chicken Breast'),
  (4, 4, 'INITIAL_STOCK', 40.00, '2026-11-28 09:00:00', 'Initial stock of Pasta'),
  (5, 5, 'INITIAL_STOCK', 100.00, '2026-11-28 09:00:00', 'Initial stock of Coca-Cola');

CREATE TABLE `stock_alerts` (
  `alert_id` int NOT NULL AUTO_INCREMENT,
  `inventory_item_id` int NOT NULL,
  `alert_datetime` datetime NOT NULL,
  `alert_status` varchar(20) NOT NULL,
  `resolved_at` datetime DEFAULT NULL,
  PRIMARY KEY (`alert_id`),
  CONSTRAINT `fk_stock_alert_inventory` FOREIGN KEY (`inventory_item_id`) REFERENCES `inventory_items` (`inventory_item_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_alert_status` CHECK ((alert_status = 'OPEN' AND resolved_at IS NULL) OR (alert_status = 'RESOLVED' AND resolved_at IS NOT NULL))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `stock_alerts` (`alert_id`, `inventory_item_id`, `alert_datetime`, `alert_status`, `resolved_at`) VALUES
  (1, 3, '2026-11-28 09:05:00', 'OPEN', NULL);

CREATE TABLE `vendor_inventory_items` (
  `vendor_inventory_id` int NOT NULL AUTO_INCREMENT,
  `vendor_id` int NOT NULL,
  `inventory_item_id` int NOT NULL,
  `unit_cost` decimal(10,2) NOT NULL,
  PRIMARY KEY (`vendor_inventory_id`),
  CONSTRAINT `uq_vendor_inventory_item` UNIQUE (`vendor_id`, `inventory_item_id`),
  CONSTRAINT `fk_vendor_inventory_item` FOREIGN KEY (`inventory_item_id`) REFERENCES `inventory_items` (`inventory_item_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_vendor_inventory_vendor` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`vendor_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_unit_cost` CHECK (unit_cost >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `vendor_inventory_items` (`vendor_inventory_id`, `vendor_id`, `inventory_item_id`, `unit_cost`) VALUES
  (1, 1, 1, 3.50),
  (2, 2, 2, 8.25),
  (3, 1, 3, 9.75),
  (4, 2, 4, 2.40),
  (5, 3, 5, 1.10);

CREATE TABLE `menu_item_ingredients` (
  `recipe_ingredient_id` int NOT NULL AUTO_INCREMENT,
  `menu_item_id` int NOT NULL,
  `inventory_item_id` int NOT NULL,
  `quantity_required` decimal(10,2) NOT NULL,
  PRIMARY KEY (`recipe_ingredient_id`),
  CONSTRAINT `uq_menu_item_ingredient` UNIQUE (`menu_item_id`, `inventory_item_id`),
  CONSTRAINT `fk_ingredient_inventory` FOREIGN KEY (`inventory_item_id`) REFERENCES `inventory_items` (`inventory_item_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ingredient_menu` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`menu_item_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_quantity_required` CHECK (quantity_required > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_item_ingredients` (`recipe_ingredient_id`, `menu_item_id`, `inventory_item_id`, `quantity_required`) VALUES
  (1, 1, 1, 0.20),
  (2, 1, 2, 0.15),
  (3, 3, 3, 0.25),
  (4, 3, 4, 0.15),
  (5, 3, 2, 0.05),
  (6, 5, 5, 1.00);

-- ----------------------------------------------------------------------------
-- Promotions and loyalty accounts
-- ----------------------------------------------------------------------------

CREATE TABLE `promotions` (
  `promotion_id` int NOT NULL AUTO_INCREMENT,
  `promotion_name` varchar(100) NOT NULL,
  `promotion_type` varchar(30) NOT NULL,
  `discount_type` varchar(20) NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `menu_item_id` int DEFAULT NULL,
  PRIMARY KEY (`promotion_id`),
  CONSTRAINT `fk_promotions_menu_item` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`menu_item_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_promotion_type` CHECK (promotion_type IN ('ITEM','ORDER','SEASONAL','MANAGER_SPECIAL')),
  CONSTRAINT `chk_discount_type` CHECK (discount_type IN ('PERCENT','FIXED')),
  CONSTRAINT `chk_discount_value` CHECK (discount_value > 0 AND (discount_type <> 'PERCENT' OR discount_value <= 100)),
  CONSTRAINT `chk_promotion_dates` CHECK (end_date >= start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `promotions` (`promotion_id`, `promotion_name`, `promotion_type`, `discount_type`, `discount_value`, `start_date`, `end_date`, `menu_item_id`) VALUES
  (1, 'Pizza Special', 'ITEM', 'PERCENT', 10.00, '2026-11-28', '2026-12-31', 1),
  (2, 'Holiday Discount', 'ORDER', 'FIXED', 5.00, '2026-11-28', '2026-12-31', NULL);

CREATE TABLE `loyalty_accounts` (
  `loyalty_account_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `enrollment_date` date NOT NULL,
  PRIMARY KEY (`loyalty_account_id`),
  CONSTRAINT `uq_loyalty_customer` UNIQUE (`customer_id`),
  CONSTRAINT `fk_loyalty_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `loyalty_accounts` (`loyalty_account_id`, `customer_id`, `enrollment_date`) VALUES
  (1, 1, '2026-11-28'),
  (2, 2, '2026-11-28'),
  (3, 3, '2026-11-28'),
  (4, 4, '2026-11-28'),
  (5, 5, '2026-11-28');

-- ----------------------------------------------------------------------------
-- Orders and sales
-- ----------------------------------------------------------------------------

CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `order_datetime` datetime NOT NULL,
  `order_type` varchar(20) NOT NULL,
  PRIMARY KEY (`order_id`),
  CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_order_type` CHECK (order_type IN ('Dine-In','Takeout','Delivery'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `orders` (`order_id`, `customer_id`, `order_datetime`, `order_type`) VALUES
  (1, 1, '2026-11-28 12:30:00', 'Dine-In'),
  (2, 2, '2026-11-28 13:15:00', 'Takeout'),
  (3, 3, '2026-11-28 14:00:00', 'Delivery'),
  (4, 4, '2026-11-28 18:30:00', 'Dine-In'),
  (5, 5, '2026-11-28 19:15:00', 'Takeout'),
  (6, 1, '2026-11-28 12:30:00', 'Dine-In'),
  (7, 2, '2026-11-28 13:15:00', 'Takeout'),
  (8, 3, '2026-11-28 14:00:00', 'Delivery'),
  (9, 4, '2026-11-28 18:30:00', 'Dine-In'),
  (10, 5, '2026-11-28 19:15:00', 'Takeout');

CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `menu_item_size_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price_at_order` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  CONSTRAINT `fk_order_items_menu_size` FOREIGN KEY (`menu_item_size_id`) REFERENCES `menu_item_sizes` (`menu_item_size_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_order_quantity` CHECK (quantity > 0),
  CONSTRAINT `chk_order_unit_price` CHECK (unit_price_at_order >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `order_items` (`order_item_id`, `order_id`, `menu_item_size_id`, `quantity`, `unit_price_at_order`) VALUES
  (1, 1, 2, 1, 12.99),
  (2, 1, 10, 2, 2.49),
  (3, 2, 5, 2, 4.99),
  (4, 2, 11, 2, 3.49),
  (5, 3, 7, 1, 13.99),
  (6, 3, 10, 1, 2.49),
  (7, 4, 3, 1, 15.99),
  (8, 4, 9, 2, 6.49),
  (9, 5, 6, 1, 8.49),
  (10, 5, 12, 1, 4.49);

CREATE TABLE `order_promotions` (
  `order_promotion_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `promotion_id` int NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_promotion_id`),
  CONSTRAINT `fk_order_promotions_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_promotions_promotion` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`promotion_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_order_promo_amount` CHECK (discount_amount >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `order_promotions` (`order_promotion_id`, `order_id`, `promotion_id`, `discount_amount`) VALUES
  (1, 2, 2, 5.00);

CREATE TABLE `order_item_promotions` (
  `order_item_promotion_id` int NOT NULL AUTO_INCREMENT,
  `order_item_id` int NOT NULL,
  `promotion_id` int NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_item_promotion_id`),
  CONSTRAINT `fk_item_promotions_order_item` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`order_item_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_item_promotions_promotion` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`promotion_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_item_promo_amount` CHECK (discount_amount >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `order_item_promotions` (`order_item_promotion_id`, `order_item_id`, `promotion_id`, `discount_amount`) VALUES
  (1, 1, 1, 1.30);

CREATE TABLE `order_status_history` (
  `status_history_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `status_id` int NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`status_history_id`),
  CONSTRAINT `fk_status_history_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_status_history_status` FOREIGN KEY (`status_id`) REFERENCES `order_statuses` (`status_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `order_status_history` (`status_history_id`, `order_id`, `status_id`, `updated_at`) VALUES
  (1, 1, 1, '2026-11-28 12:30:00'),
  (2, 1, 2, '2026-11-28 12:35:00'),
  (3, 1, 3, '2026-11-28 12:50:00'),
  (4, 1, 4, '2026-11-28 12:55:00'),
  (5, 2, 1, '2026-11-28 13:15:00'),
  (6, 2, 2, '2026-11-28 13:20:00'),
  (7, 2, 3, '2026-11-28 13:35:00'),
  (8, 2, 4, '2026-11-28 13:40:00'),
  (9, 3, 1, '2026-11-28 14:00:00'),
  (10, 3, 2, '2026-11-28 14:05:00'),
  (11, 3, 3, '2026-11-28 14:15:00'),
  (12, 3, 4, '2026-11-28 14:25:00'),
  (13, 4, 1, '2026-11-28 18:30:00'),
  (14, 4, 2, '2026-11-28 18:35:00'),
  (15, 4, 3, '2026-11-28 18:50:00'),
  (16, 4, 4, '2026-11-28 19:10:00'),
  (17, 5, 1, '2026-11-28 19:15:00'),
  (18, 5, 2, '2026-11-28 19:20:00'),
  (19, 5, 3, '2026-11-28 19:35:00'),
  (20, 5, 4, '2026-11-28 19:40:00');

CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `payment_method` varchar(20) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_datetime` datetime NOT NULL,
  `card_brand` varchar(30) DEFAULT NULL,
  `check_number` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  CONSTRAINT `fk_payments_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_payment_amount` CHECK (amount > 0),
  CONSTRAINT `chk_payment_method` CHECK ((payment_method = 'Cash' AND card_brand IS NULL AND check_number IS NULL) OR (payment_method IN ('Credit Card','Debit Card') AND card_brand IS NOT NULL AND check_number IS NULL) OR (payment_method = 'Check' AND check_number IS NOT NULL AND card_brand IS NULL))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `payments` (`payment_id`, `order_id`, `payment_method`, `amount`, `payment_datetime`, `card_brand`, `check_number`) VALUES
  (1, 1, 'Cash', 16.67, '2026-11-28 13:00:00', NULL, NULL),
  (2, 2, 'Credit Card', 11.96, '2026-11-28 13:45:00', 'Visa', NULL),
  (3, 3, 'Debit Card', 16.48, '2026-11-28 14:30:00', 'Mastercard', NULL),
  (4, 4, 'Cash', 28.97, '2026-11-28 19:15:00', NULL, NULL),
  (5, 5, 'Credit Card', 12.98, '2026-11-28 19:45:00', 'Visa', NULL);

CREATE TABLE `preparation_assignments` (
  `preparation_id` int NOT NULL AUTO_INCREMENT,
  `order_item_id` int NOT NULL,
  `employee_id` int NOT NULL,
  `prepared_at` datetime NOT NULL,
  PRIMARY KEY (`preparation_id`),
  CONSTRAINT `fk_preparation_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_preparation_order_item` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`order_item_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `preparation_assignments` (`preparation_id`, `order_item_id`, `employee_id`, `prepared_at`) VALUES
  (1, 1, 3, '2026-11-28 12:45:00'),
  (2, 3, 3, '2026-11-28 13:30:00'),
  (3, 5, 2, '2026-11-28 14:12:00'),
  (4, 7, 3, '2026-11-28 18:45:00'),
  (5, 10, 4, '2026-11-28 19:30:00');

CREATE TABLE `customer_ratings` (
  `rating_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `food_rating` tinyint NOT NULL,
  `service_rating` tinyint NOT NULL,
  `rating_datetime` datetime NOT NULL,
  `customer_id` int NOT NULL,
  PRIMARY KEY (`rating_id`),
  CONSTRAINT `uq_rating_order` UNIQUE (`order_id`),
  CONSTRAINT `fk_customer_ratings_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_customer_ratings_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_food_rating` CHECK (food_rating BETWEEN 1 AND 5),
  CONSTRAINT `chk_service_rating` CHECK (service_rating BETWEEN 1 AND 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `customer_ratings` (`rating_id`, `order_id`, `food_rating`, `service_rating`, `rating_datetime`, `customer_id`) VALUES
  (1, 1, 5, 5, '2026-11-28 13:10:00', 1),
  (2, 2, 4, 5, '2026-11-28 14:00:00', 2),
  (3, 3, 5, 4, '2026-11-28 15:00:00', 3),
  (4, 4, 4, 4, '2026-11-28 19:30:00', 4),
  (5, 5, 5, 5, '2026-11-28 20:00:00', 5);

-- ----------------------------------------------------------------------------
-- Loyalty activity
-- ----------------------------------------------------------------------------

CREATE TABLE `loyalty_transactions` (
  `loyalty_transaction_id` int NOT NULL AUTO_INCREMENT,
  `loyalty_account_id` int NOT NULL,
  `order_id` int DEFAULT NULL,
  `points_change` int NOT NULL,
  `transaction_type` varchar(30) NOT NULL,
  `transaction_datetime` datetime NOT NULL,
  PRIMARY KEY (`loyalty_transaction_id`),
  CONSTRAINT `fk_loyalty_transaction_account` FOREIGN KEY (`loyalty_account_id`) REFERENCES `loyalty_accounts` (`loyalty_account_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_loyalty_transaction_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
    ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_loyalty_type` CHECK (transaction_type IN ('EARN','REDEEM','ADJUST')),
  CONSTRAINT `chk_points_change` CHECK (points_change <> 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `loyalty_transactions` (`loyalty_transaction_id`, `loyalty_account_id`, `order_id`, `points_change`, `transaction_type`, `transaction_datetime`) VALUES
  (1, 1, 1, 17, 'EARN', '2026-11-28 13:00:00'),
  (2, 2, 2, 16, 'EARN', '2026-11-28 13:45:00'),
  (3, 3, 3, 16, 'EARN', '2026-11-28 14:30:00'),
  (4, 4, 4, 28, 'EARN', '2026-11-28 19:15:00'),
  (5, 5, 5, 12, 'EARN', '2026-11-28 19:45:00');

CREATE TABLE `customer_coupons` (
  `coupon_id` int NOT NULL AUTO_INCREMENT,
  `loyalty_account_id` int NOT NULL,
  `coupon_code` varchar(50) NOT NULL,
  `coupon_value` decimal(10,2) NOT NULL,
  `issued_at` datetime NOT NULL,
  `redeemed_at` datetime DEFAULT NULL,
  `redeemed_order_id` int DEFAULT NULL,
  PRIMARY KEY (`coupon_id`),
  CONSTRAINT `uq_coupon_code` UNIQUE (`coupon_code`),
  CONSTRAINT `fk_coupon_loyalty_account` FOREIGN KEY (`loyalty_account_id`) REFERENCES `loyalty_accounts` (`loyalty_account_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_coupon_redeemed_order` FOREIGN KEY (`redeemed_order_id`) REFERENCES `orders` (`order_id`)
    ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_coupon_value` CHECK (coupon_value > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `customer_coupons` (`coupon_id`, `loyalty_account_id`, `coupon_code`, `coupon_value`, `issued_at`, `redeemed_at`, `redeemed_order_id`) VALUES
  (1, 4, 'DEMO-LOYALTY-10-001', 10.00, '2026-11-28 20:00:00', NULL, NULL);

-- ----------------------------------------------------------------------------
-- Quick verification (optional): row counts per table
-- ----------------------------------------------------------------------------
SELECT table_name, table_rows FROM information_schema.tables
WHERE table_schema = 'pg_restaurant2026' ORDER BY table_name;

-- Rule checks: each statement below should FAIL with the error shown (uncomment one at a time).
-- INSERT INTO customer_ratings (order_id, food_rating, service_rating, rating_datetime, customer_id)
--   VALUES (6, 9, 5, NOW(), 1);                      -- ratings must be 1 to 5 (chk_food_rating)
-- INSERT INTO payments (order_id, payment_method, amount, payment_datetime)
--   VALUES (6, 'Check', 10.00, NOW());                -- a check payment needs a check_number
-- INSERT INTO orders (customer_id, order_datetime, order_type) VALUES (999, NOW(), 'Takeout'); -- unknown customer (FK)
-- DELETE FROM customers WHERE customer_id = 1;       -- blocked: customer has orders (ON DELETE RESTRICT)
