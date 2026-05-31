CREATE DATABASE channel_management;
USE channel_management;

-- Tạo bảng
CREATE TABLE Creator (
    creator_id VARCHAR(5) PRIMARY KEY,
    creator_name VARCHAR(100) NOT NULL,
    creator_email VARCHAR(100) NOT NULL UNIQUE,
    creator_phone VARCHAR(15) NOT NULL UNIQUE,
    creator_platform VARCHAR(50) NOT NULL
);

CREATE TABLE Studio (
    studio_id VARCHAR(5) PRIMARY KEY,
    studio_name VARCHAR(100) NOT NULL,
    studio_location VARCHAR(100) NOT NULL,
    hourly_price DECIMAL(10,2) NOT NULL,
    studio_status VARCHAR(20) NOT NULL
);

CREATE TABLE LiveSession (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    creator_id VARCHAR(5) NOT NULL,
    studio_id VARCHAR(5) NOT NULL,
    session_date DATE NOT NULL,
    duration_hours INT NOT NULL,
    FOREIGN KEY (creator_id) REFERENCES Creator(creator_id),
    FOREIGN KEY (studio_id) REFERENCES Studio(studio_id)
);

CREATE TABLE Payment (
    payment_id INT  PRIMARY KEY AUTO_INCREMENT,
    session_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    FOREIGN KEY (session_id) REFERENCES LiveSession(session_id)
);

-- Chèn dữ liệu
INSERT INTO Creator(creator_id, creator_name, creator_email, creator_phone, creator_platform)
VALUES
('CR01','Nguyen Van A','a@live.com','0901111111','Tiktok'),
('CR02','Tran Thi B','b@live.com','0902222222','Youtube'),
('CR03','Le Minh C','c@live.com','0903333333','Facebook'),
('CR04','Pham Thi D','d@live.com','0904444444','Tiktok'),
('CR05','Vu Hoang E','e@live.com','0905555555','Shopeelive');

INSERT INTO Studio(studio_id, studio_name, studio_location, hourly_price, studio_status)
VALUES
('ST01','Studio A','Ha Noi',20.00,'Available'),
('ST02','Studio B','HCM',25.00,'Available'),
('ST03','Studio C','Danang',30.00,'Booked'),
('ST04','Studio D','Ha Noi',22.00,'Available'),
('ST05','Studio E','Can Tho',18.00,'Maintenance');

INSERT INTO LiveSession(creator_id, studio_id, session_date, duration_hours)
VALUES
('CR01','ST01','2025-05-01',3),
('CR02','ST02','2025-05-02',4),
('CR03','ST03','2025-05-03',2),
('CR01','ST04','2025-05-04',5),
('CR05','ST02','2025-05-05',1);

INSERT INTO Payment (session_id, payment_method, payment_amount, payment_date)
VALUES
(1,'Cash', 60.00,'2025-05-01'),
(2,'Credit Card', 100.00,'2025-05-02'),
(3,'BankTransfer', 60.00,'2025-05-03'),
(4,'Credit Card', 110.00,'2025-05-04'),
(5,'Cash', 25.00,'2025-05-05');

-- câu 3
UPDATE Creator
SET creator_platform = 'Youtube'
WHERE creator_id = 'CR03';

-- câu 4
UPDATE Studio
SET studio_status = 'Available', hourly_price = hourly_price *0.9
WHERE studio_id = 'ST05';

-- câu 5
DELETE FROM Payment
WHERE payment_method = 'Cash' and payment_date < '2025-05-03';

-- Phần 2
-- câu 6
SELECT * FROM Studio WHERE studio_status = 'Available' and hourly_price > 20;

-- câu 7
SELECT creator_name, creator_phone FROM Creator WHERE creator_platform = 'TikTok';

-- câu 8
SELECT studio_id,studio_name,hourly_price FROM Studio ORDER BY hourly_price DESC;

-- câu 9
SELECT * FROM Payment WHERE payment_method ='Credit Card'
LIMIT 3;

-- cau 10
SELECT creator_id, creator_name FROM Creator LIMIT 2 OFFSET 2;

-- Phần 3
-- cau 1
SELECT s.session_id, c.creator_name, st.studio_name, s.duration_hours, p.payment_amount
FROM LiveSession s
JOIN Creator c on c.creator_id = s.creator_id
JOIN Studio st on st.studio_id = s.studio_id
JOIN Payment p on p.session_id = s.session_id;

-- cau 2
SELECT st.*, COUNT(s.session_id) as total_rent
FROM LiveSession s
RIGHT JOIN Studio st on st.studio_id = s.studio_id
GROUP BY st.studio_id;

-- cau 3
SELECT payment_method, SUM(payment_amount) as total_revenue
FROM Payment
GROUP BY payment_method;

-- cau 4
SELECT c.creator_id, c.creator_name, COUNT(s.creator_id) as total_session
FROM Creator c
JOIN LiveSession s on s.creator_id = c.creator_id
GROUP BY c.creator_id
HAVING total_session >= 2;

-- cau 5
SELECT * FROM Studio
WHERE hourly_price > (SELECT AVG(hourly_price) FROM Studio);

-- cau 6
SELECT c.creator_name, c.creator_email
FROM Creator c
JOIN LiveSession s on s.creator_id = c.creator_id
JOIN Studio st on st.studio_id = s.studio_id
WHERE st.studio_name = 'Studio B';

-- cau 7
SELECT s.session_id, c.creator_name, st.studio_name, p.payment_method, p.payment_amount
FROM LiveSession s 
JOIN Creator c on c.creator_id = s.creator_id
JOIN Studio st on st.studio_id = s.studio_id
JOIN Payment p on p.session_id = s.session_id;