CREATE DATABASE IF NOT EXISTS quanlysinhvien;
USE quanlysinhvien;
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth DATE NOT NULL,
    sex BIT DEFAULT 1 ,               -- 0 : nữ, 1 : nam
    phone VARCHAR(11) NOT NULL UNIQUE,
    address VARCHAR(150) NOT NULL,
    point INT NOT NULL DEFAULT 100 CHECK (point >= 0)
);
INSERT INTO Student (full_name, date_of_birth, sex, phone, address, point)
VALUES
('Nguyen Van A', '2002-01-10', 1 , '0912345678', 'Ha Noi', 85),
('Tran Thi B', '2001-05-20', 0, '0923456789', 'Hai Phong', 90),
('Le Van C', '2002-09-12', 1, '0934567890', 'Da Nang', 75),
('Pham Thi D', '2003-03-30', 0, '0945678901', 'Ha Noi', 65),
('Hoang Van E', '2001-12-01', 1, '0956789012', 'HCM', 40),
('Vu Thi F', '2002-07-15', 0, '0967890123', 'HCM', 95),
('Nguyen Van G', '2003-11-25', 1, '0978901234', 'Da Nang', 55),
('Tran Thi H', '2001-02-28', 0, '0989012345', 'Hue', 82),
('Pham Van I', '2002-08-17', 1, '0990123456', 'Ha Noi', 20),
('Le Thi K', '2003-04-11', 0, '0901234567', 'Ha Tinh', 77);

SET SQL_SAFE_UPDATES = 0;

UPDATE Student
SET point = 60
WHERE sex = 1;
DELETE FROM Student
WHERE point < 30;
SELECT student_id, full_name, sex, point
FROM Student;
SELECT full_name, date_of_birth, sex, point
FROM Student
WHERE point >= 80;


