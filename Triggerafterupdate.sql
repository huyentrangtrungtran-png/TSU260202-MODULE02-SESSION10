CREATE DATABASE tsubasa_session10;
USE tsubasa_session10;

DROP table employees;
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15)
);

CREATE TABLE salary_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    old_salary DECIMAL(10, 2) NOT NULL,
    new_salary DECIMAL(10, 2) NOT NULL,
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

INSERT INTO employees (first_name, last_name, salary, email, phone_number) VALUES
('Nguyen', 'An', 15000000.00, 'an.nguyen@company.com', '0901234567'),
('Tran', 'Binh', 18500000.00, 'binh.tran@company.com', '0912345678'),
('Le', 'Cuong', 12000000.00, 'cuong.le@company.com', '0923456789'),
('Pham', 'Dung', 25000000.00, 'dung.pham@company.com', '0934567890'),
('Hoang', 'Em', 16000000.00, 'em.hoang@company.com', '0945678901'),
('Vu', 'Giang', 22000000.00, 'giang.vu@company.com', '0956789012'),
('Phan', 'Huong', '14500000.00', 'huong.phan@company.com', '0967890123'),
('Do', 'Khanh', 30000000.00, 'khanh.do@company.com', '0978901234'),
('Bui', 'Linh', 13500000.00, 'linh.bui@company.com', '0989012345'),
('Dang', 'Minh', 19000000.00, 'minh.dang@company.com', '0990123456');
SELECT * FROM employees;

DROP TRIGGER IF EXISTS trg_After_Salary_Update;

DELIMITER $$

CREATE TRIGGER trg_After_Salary_Update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    -- Chỉ tự động ghi log khi mức lương (salary) thực sự thay đổi
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO salary_log (employee_id, old_salary, new_salary)
        VALUES (OLD.id, OLD.salary, NEW.salary);
    END IF;
END$$

DELIMITER ;

SELECT id, first_name, last_name, salary FROM employees;

SELECT Pro_id FROM Products WHERE Pro_name = 'Product A';

UPDATE employees 
SET salary = 18000000.00 
WHERE id = 1;



SELECT * FROM salary_log;

SHOW TRIGGERS LIKE 'employees';
