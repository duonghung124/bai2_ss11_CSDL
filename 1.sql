create database RikkeiClinicDB;
USE RikkeiClinicDB;

CALL AddInventory(10, -500);

SELECT * FROM Inventory WHERE item_id = 10;

-- 2. Giải thích: Lệnh UPDATE cũ thực hiện phép cộng  
-- Khi truyền số âm, nó trở thành phép trừ, làm thất thoát hàng hóa.



DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN

    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //

DELIMITER ;

CALL AddInventory(10, -100);
SELECT * FROM Inventory WHERE item_id = 10;

CALL AddInventory(10, 50);
SELECT * FROM Inventory WHERE item_id = 10;