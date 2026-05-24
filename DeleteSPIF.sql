CREATE DATABASE tsubasa_session10;
USE tsubasa_session10;


CREATE TABLE Products (
    Pro_id INT AUTO_INCREMENT PRIMARY KEY,
    Pro_name VARCHAR(100) NOT NULL,
    Pro_quantity INT NOT NULL
);


CREATE TABLE InventoryChanges (
    Inven_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    old_quantity INT NOT NULL,
    new_quantity INT NOT NULL,
    change_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES Products(Pro_id)
);


-- tạo trigger AfterProductUpdate
DELIMITER $$

CREATE TRIGGER trg_After_Update_Product_Quantity
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    -- Chỉ ghi lại khi số lượng (Pro_quantity) thực sự thay đổi
    IF OLD.Pro_quantity <> NEW.Pro_quantity THEN
        INSERT INTO InventoryChanges (product_id, old_quantity, new_quantity)
        VALUES (OLD.Pro_id, OLD.Pro_quantity, NEW.Pro_quantity);
    END IF;
END$$

DELIMITER ;


-- thêm dữ liệu vào bảng Products

INSERT INTO Products (Pro_name, Pro_quantity) VALUES
('Iphone 15', 5),
('Iphone 16', 15),
('Iphone 17', 8),
('Iphone 18', 12);
SELECT * FROM Products;

DROP TRIGGER IF EXISTS BeforeProductDelete;
DELIMITER $$

CREATE TRIGGER BeforeProductDelete
BEFORE DELETE ON Products
FOR EACH ROW
BEGIN
    -- Kiểm tra nếu số lượng sản phẩm lớn hơn 10
    IF OLD.Pro_quantity > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong the xoa san pham vi so luong ton kho con lon hon 10!';
    END IF;
END$$

DELIMITER ;

-- B3 thử xóa sản phẩm với số lượng <= 10 
-- 1. Tìm Pro_id và số lượng Pro_quantity của Iphone 15 để kiểm tra
SELECT Pro_id, Pro_quantity FROM Products WHERE Pro_name = 'Iphone 15';

-- 2. Giả sử Pro_id tìm được là 5, bạn chạy lệnh xóa:
DELETE FROM Products WHERE Pro_id = 4;
 -- Sẽ thành công

-- B4 thử xóa sản phẩm với số lượng > 10 
SELECT Pro_id, Pro_quantity FROM Products WHERE Pro_name = 'Iphone 16';
DELETE FROM Products WHERE Pro_id = 5;
 -- Sẽ bị lỗi



-- Kiểm tra kết quả
SELECT * FROM InventoryChanges;