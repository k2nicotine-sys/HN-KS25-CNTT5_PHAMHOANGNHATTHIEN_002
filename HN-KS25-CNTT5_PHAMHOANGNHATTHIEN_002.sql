-- Tạo database
CREATE DATABASE GymDB;
USE GymDB;

-- 1. Bảng Members
CREATE TABLE Members (
    member_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    membership_type VARCHAR(50),
    join_date DATE
);

-- 2. Bảng Trainers
CREATE TABLE Trainers (
    trainer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100),
    experience INT,
    salary DECIMAL(12,2)
);

-- 3. Bảng Classes
CREATE TABLE Classes (
    class_id VARCHAR(5) PRIMARY KEY,
    class_name VARCHAR(100) UNIQUE,
    trainer_id VARCHAR(5),
    schedule_time DATETIME,
    max_capacity INT,
    fee DECIMAL(10,2),
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id)
);

-- 4. Bảng Enrollments
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    class_id VARCHAR(5),
    member_id VARCHAR(5),
    status VARCHAR(20),
    enroll_date DATE,
    FOREIGN KEY (class_id) REFERENCES Classes(class_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- 
INSERT INTO Members (member_id,full_name,email,phone,membership_type,join_date)
VALUE 
('M01', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678', 'Premium', '2025-01-15'),
('M02', 'Trần Thị Bình', 'binh.tran@gmail.com', '0987654321', 'VIP', '2025-02-20'),
('M03', 'Lê Hoàng Cường', 'cuong.le@gmail.com', '0978123456', 'Basic', '2025-03-10'),
('M04', 'Phạm Minh Dũng', 'dung.pham@gmail.com', '0909876543', 'Premium', '2025-04-05');

INSERT INTO Trainers (trainer_id, full_name, specialty, experience, salary) VALUES
('T01', 'Coach Alex', 'Strength Training', 8, 25000000),
('T02', 'Huấn luyện viên Lan', 'Yoga & Pilates', 6, 18000000),
('T03', 'Coach Minh', 'Functional Fitness', 10, 30000000);


INSERT INTO Classes (class_id, class_name, trainer_id, schedule_time, max_capacity, fee)
VALUES
('C01', 'Morning Strength', 'T01', '2025-11-10 06:30:00', 20, 150000),
('C02', 'Yoga Flow', 'T02', '2025-11-10 17:30:00', 15, 120000),
('C03', 'HIIT Burn', 'T03', '2025-11-11 18:00:00', 18, 180000),
('C04', 'Power Lifting', 'T01', '2025-11-12 07:00:00', 12, 200000);


INSERT INTO Enrollments (enrollment_id, class_id, member_id, status, enroll_date)
VALUES
(1, 'C01', 'M01', 'Confirmed', '2025-11-01'),
(2, 'C02', 'M02', 'Confirmed', '2025-11-02'),
(3, 'C01', 'M03', 'Canceled', '2025-11-03'),
(4, 'C04', 'M01', 'Confirmed', '2025-11-05'),
(5, 'C03', 'M04', 'Pending', '2025-11-06');

-- 4
UPDATE Classes 
SET fee = fee * 1.20 
WHERE class_id = 'C03';

-- 5
UPDATE Members 
SET membership_type = 'VIP Elite' 
WHERE member_id = 'M02';

-- 6
DELETE FROM Enrollments 
WHERE status = 'Canceled';

-- 7
ALTER TABLE Classes 
ADD CONSTRAINT chk_fee_positive CHECK (fee >= 0);

-- 8
ALTER TABLE Enrollments 
ALTER COLUMN status SET DEFAULT 'Pending';

-- 9

ALTER TABLE Members 
ADD COLUMN gender VARCHAR(10);
-- 10
SELECT * FROM Classes 
WHERE class_name LIKE '%Strength%' 
   OR class_name LIKE '%Fitness%';

-- Hoặc 
SELECT c.* 
FROM Classes c
JOIN Trainers t ON c.trainer_id = t.trainer_id
WHERE t.specialty LIKE '%Strength%' 
   OR t.specialty LIKE '%Fitness%';

-- 11
SELECT full_name, email 
FROM Members 
WHERE full_name LIKE '%n%';

-- 12. =

SELECT class_id, class_name, schedule_time 
FROM Classes 
ORDER BY schedule_time ASC;

-- 13.=
SELECT * FROM Classes 
ORDER BY fee ASC 
LIMIT 3;

-- 14.

SELECT c.class_name, t.specialty 
FROM Classes c
JOIN Trainers t ON c.trainer_id = t.trainer_id
ORDER BY c.class_id
LIMIT 2 OFFSET 1;

-- 15.
UPDATE Classes 
SET fee = fee * 0.85 
WHERE TIME(schedule_time) < '12:00:00';
-- 16
UPDATE Members
SET full_name = UPPER(full_name);

-- 17
DELETE FROM Enrollments 
WHERE class_id IN (SELECT class_id FROM Classes WHERE fee = 0);
DELETE FROM Classes 
WHERE fee = 0;


-- 18
SELECT 
    e.enrollment_id,
    m.full_name AS member_full_name,
    c.class_name,
    t.full_name AS trainer_full_name
FROM Enrollments e
JOIN Members m ON e.member_id = m.member_id
JOIN Classes c ON e.class_id = c.class_id
JOIN Trainers t ON c.trainer_id = t.trainer_id
WHERE e.status = 'Confirmed';



SELECT 
    c.class_name,
    c.schedule_time,
    COUNT(e.enrollment_id) AS so_luong_dang_ky
FROM Classes c
LEFT JOIN Enrollments e ON c.class_id = e.class_id
GROUP BY c.class_id, c.class_name, c.schedule_time;


-- 20
SELECT 
    status,
    COUNT(*) AS so_luong
FROM Enrollments
GROUP BY status;
























