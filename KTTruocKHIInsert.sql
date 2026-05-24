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

-- Xóa Trigger cũ nếu đã tồn tại để tránh lỗi 1359
DROP TRIGGER IF EXISTS BeforeInsertProduct;

DELIMITER $$

CREATE TRIGGER BeforeInsertProduct
BEFORE INSERT ON Products
FOR EACH ROW
BEGIN
    -- Kiểm tra nếu số lượng sản phẩm thêm mới nhỏ hơn 0
    IF NEW.Pro_quantity < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong the them san pham vi so luong nhap vao khong duoc nho hon 0!';
    END IF;
END$$

DELIMITER ;

INSERT INTO Products (Pro_name, Pro_quantity) VALUES ('Iphone 14', -5);

INSERT INTO Products (Pro_name, Pro_quantity) VALUES ('Iphone 14', 0);



-- Kiểm tra kết quả
SELECT * FROM InventoryChanges;