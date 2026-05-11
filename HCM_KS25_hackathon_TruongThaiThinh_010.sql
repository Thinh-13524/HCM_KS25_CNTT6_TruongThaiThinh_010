CREATE DATABASE Hackathon_Movie;
USE Hackathon_Movie;

-- Bảng Movies
CREATE TABLE Movies (
	movie_id VARCHAR(5) PRIMARY KEY NOT NULL,
    title VARCHAR(100) NOT NULL UNIQUE,
    duration INT NOT NULL,
    category VARCHAR(50) NOT NULL
);

-- Bảng Showtimes
CREATE TABLE Showtimes (
	show_id VARCHAR(5) PRIMARY KEY NOT NULL,
    movie_id VARCHAR(5) NOT NULL,
    room_name VARCHAR(50) NOT NULL,
    start_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL
);

-- Bảng Customers
CREATE TABLE Customers (
	customer_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

-- Bảng Tickets
CREATE TABLE Tickets (
	ticket_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    show_id VARCHAR(5) NOT NULL,
    customer_id VARCHAR(5) NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (show_id) REFERENCES Showtimes(show_id),    
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Dữ liệu bảng Movies
INSERT INTO Movies VALUES 
('M01','Avatar 2',190,'Hành động'),
('M02','Joker',120,'Tâm lý'),
('M03','Toy Story 4',100,'Hoạt hình'),
('M04','Interstellar',169,'Khoa học');

-- Dữ liệu bảng Showtimes 
INSERT INTO Showtimes VALUES 
('S01','M01','Cinema 01','2025-10-01 19:00:00',120000.00),
('S02','M02','Cinema 02','2025-10-01 20:00:00',90000.00),
('S03','M03','Cinema 01','2025-10-02 09:00:00',80000.00),
('S04','M04','Cinema 03','2025-10-02 14:00:00',150000.00);

-- Dữ liệu bảng Customers
INSERT INTO Customers VALUES 
('C01','Nguyễn Văn An','an.nv@gmail.com',0911111111),
('C02','Nguyễn Thị Mai','mai.nt@gmail.com',0922222222),
('C03','Trần Quang Hải','hai.tq@gmail.com',0933333333);

-- Dữ liệu bảng Tickets
INSERT INTO Tickets(ticket_id,show_id,customer_id,seat_number,status)VALUES 
(1,'S01','C01','A01','Booked'),
(2,'S02','C02','B05','Booked'),
(3,'S01','C03','A02','Caneelled'),
(4,'S04','C01','C10','Booked'),
(5,'S03','C02','D01','Booked');

SET SQL_SAFE_UPDATES = 0;

--  3. Suất chiêus 'S01' đang rất hot, hãy tăng giá vé (ticket_price) lên 10%
UPDATE Showtimes
SET ticket_price = ticket_price * 1.1
WHERE show_id = 'S01';

-- 4. Cập nhật số điện thoại của khách hàng 'Nguyễn Văn An' thành '098888888'
UPDATE Customers
SET phone = '098888888'
WHERE full_name = 'Nguyễn Văn An';

-- 5. Xóa tất cả các vé trong bảng Tickets có trạng thái là 'Caneelles'
DELETE FROM Tickets
WHERE status = 'Caneelled';

SET SQL_SAFE_UPDATES = 1;

-- 6. Liệt kê danh sách các phim có thời lượng(duration) trên 120 phút
SELECT *
FROM Movies
WHERE duration > 120;

-- 7. Lấy thông tin full_name, email của những khách hàng có tên chứa từ khoá 'Mai'
SELECT full_name,email
FROM Customers
WHERE full_name LIKE '%Mai%';

-- 8. Hiển thị danh sách các suất chiếu gồm show_id, room_name,start_time, sắp xếp theo start_time giảm dần
SELECT show_id,room_name,start_time
FROM Showtimes
ORDER BY start_time DESC;

-- 9. Lấy ra 3 suất chiếu có giá vé(ticket_price) cao nhất trong rạp
SELECT show_id,room_name, ticker_price
FROM Showtimes
ORDER BY ticker_price DESC
LIMIT 3;

-- 10. Hiển thị title, duration từ bảng Movies, bỏ qua 1 phim đầu tiên và lấy 2 phim tiếp theo
SELECT title,duration
FROM Movies 
LIMIT 2 OFFSET 1;

-- 11. Hiển thị danh sách gồm: ticket_id, full_name(khách hàng), title(phim) và seat_number. chỉ lấy các vé có trạng thái 'Booked'
SELECT t.ticket_id,c.full_name,m.title,t.seat_number
FROM Tickets t
JOIN Customer c ON c.customer_id = t.customer_id
JOIN Showtimes s ON s.show_id = t.show_id 
JOIN Movies m ON m.movie_id = s.movie_id 
WHERE status = 'Booked';

-- 12. Liệt kê tất cả cacs phim (Movies) và start_time tương ứng của phim đó. Hiển thị cả những phim chưa có suất chiếu nào 
SELECT m.title,s.start_time
FROM Movies m
LEFT JOIN Showtimes s ON s.movie_id = m.movie_id;

-- 13. Tính tổng số vé đã bán theo từng trạng thái(status). Kết quả gồm: status và Total_Tickets
SELECT status, COUNT(*) AS Total_Tickets
FROM Tickets
GROUP BY status;

-- 14. Thống kê số lượng vé mà mỗi khách hàng đã đặt. chỉ hiển thị full_name của những khách hàng đã đặt từ 2 vé trở lên
SELECT c.full_name, COUNT(t.ticket_id) AS Total_Tickets
FROM Customers c
JOIN Tickets t ON t.customer_id = c.customer_id 
GROUP BY c.full_name
HAVING COUNT(t.ticket_id) >= 2;

-- 15. Lấy thông tin các suất chiếu (show_id, room_name, ticket_price) có giá vé thấp hơn giá vé trung bình của tất cả các suất chiếu
SELECT show_id,room_name,ticket_price
FROM Showtimes s
JOIN Rooms r ON r.room_id = s.room_id
WHERE s.ticket_price < ( 
SELECT AVG(ticket_price)
		FROM Showtimes);
        
