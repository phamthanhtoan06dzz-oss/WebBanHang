-- Tạo database nếu chưa có
CREATE DATABASE IF NOT EXISTS ecommerce
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Chọn database
USE ecommerce;

-- Xóa bảng nếu đã tồn tại
DROP TABLE IF EXISTS product;

-- Tạo bảng product
CREATE TABLE product (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    brand VARCHAR(100),
    price DECIMAL(12,2),
    category VARCHAR(100),
    release_date DATE,
    available TINYINT(1),
    quantity INT
);

-- Thêm dữ liệu
INSERT INTO product
(name, description, brand, price, category, release_date, available, quantity)
VALUES
('Tata Nexon', 'A compact SUV with excellent safety features and performance.', 'Tata Motors', 750000, 'Cars', '2024-01-15', 1, 50),
('Maruti Suzuki Swift', 'A popular hatchback known for its fuel efficiency and reliability.', 'Maruti Suzuki', 550000, 'Cars', '2024-02-01', 1, 100),
('Hyundai Creta', 'A stylish SUV with advanced features and comfortable interior.', 'Hyundai', 950000, 'Cars', '2024-03-01', 1, 75),
('Mahindra Thar', 'A rugged off-road SUV with a powerful engine and modern amenities.', 'Mahindra', 1200000, 'Cars', '2024-04-01', 1, 30),
('Honda City', 'A premium sedan with a sleek design and advanced safety features.', 'Honda', 1100000, 'Cars', '2024-05-01', 1, 60);

-- Kiểm tra dữ liệu
SELECT * FROM product;
