CREATE DATABASE Course_Online;
CREATE SCHEMA CO;
CREATE TABLE CO.Course (
        id         SERIAL         PRIMARY KEY,
        title      VARCHAR(100),
        instructor VARCHAR(50),
        price      NUMERIC(10,2),
        duration   INT            -- số giờ học
);

---1. Thêm ít nhất 6 khóa học vào bảng
INSERT INTO CO.Course (title, instructor, price, duration)
VALUES  ('Demo SQL cơ bản cho người mới bắt đầu',   'Nguyễn Văn An',   499000.00,  20),
        ('Demo SQL nâng cao và tối ưu Query',        'Trần Thị Bình',   799000.00,  35),
        ('SQL Server thực chiến từ A đến Z',         'Lê Hoàng Nam',    999000.00,  50),
        ('Lập trình Python kết hợp SQL',        'Phạm Thị Lan',    699000.00,  40),
        ('SQL và Data Analysis cho Data Analyst',    'Hoàng Minh Tuấn', 1299000.00, 60),
        ('Thiết kế Database với SQL',           'Vũ Thị Hoa',      599000.00,  25);


SELECT * FROM CO.Course;
---2. Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE CO.Course
SET price = price * 1.15
WHERE duration > 30;


---3 .Xóa khóa học có tên chứa từ khóa “Demo”
DELETE FROM CO.Course
WHERE title ILIKE '%Demo%';

--- 4. Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
SELECT id, title, instructor, price, duration
FROM CO.Course
WHERE title ILIKE '%SQL%';

--- 5. Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
SELECT id, title, instructor, price, duration
FROM CO.Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;