-- PHAN A: PHAN TICH LOI TRIGGER
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;
-- Trigger cu dang sai logic vi:
-- Trigger dung NEW.status de kiem tra
-- Vi du:
-- IF NEW.status = 'Completed' THEN
-- Dieu nay co nghia:
-- He thong chan moi thao tac cap nhat thanh Completed
-- Trong khi quy tac dung la:
-- Khong duoc sua nhung lich da Completed truoc do
-- Vi vay phai kiem tra OLD.status
-- vi OLD la gia tri truoc khi UPDATE

-- PHAN B: SUA TRIGGER DUNG LOGIC
DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong duoc phep thay doi trang thai lich kham da Completed';
    END IF;
END //
DELIMITER ;