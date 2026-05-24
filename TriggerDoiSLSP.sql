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
('Product A', 100),
('Product B', 150),
('Product C', 200);

 
-- Cập nhật số lượng cho Product A từ 100 sang 120
-- Tìm ID của Product A trước
SELECT Pro_id FROM Products WHERE Pro_name = 'Product A';

-- Giả sử ID tìm được là 1, bạn chạy lệnh sau:
UPDATE Products
SET Pro_quantity = 120
WHERE Pro_id = 1;

SELECT * FROM Products;

-- Cập nhật số lượng cho Product B từ 150 sang 130
-- Tìm ID của Product B trước
SELECT Pro_id FROM Products WHERE Pro_name = 'Product B';

-- Giả sử ID tìm được là 1, bạn chạy lệnh sau:
UPDATE Products
SET Pro_quantity = 200
WHERE Pro_id = 2;


-- Kiểm tra kết quả
SELECT * FROM InventoryChanges;