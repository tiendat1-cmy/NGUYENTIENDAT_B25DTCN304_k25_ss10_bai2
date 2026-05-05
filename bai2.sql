create database bai2;
use bai2;

CREATE TABLE Patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients(full_name, phone, address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('09', LPAD(i, 8, '0')),
            CONCAT('Address ', i)
        );

        SET i = i + 1;
    END WHILE;
END $$

DELIMITER ;
CALL SeedPatients();

-- đo tốc độ select trước khi có index 
select * from Patients where phone = '0900001234'; 
EXPLAIN SELECT * FROM Patients WHERE phone = '0900001234';
-- sau khi có index 
CREATE INDEX idx_phone ON Patients(phone);
-- đo lại sau khi index 
SELECT * FROM Patients WHERE phone = '0900001234';

