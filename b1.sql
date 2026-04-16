




-- code cho sẵn 

-- 1. Tạo bảng sản phẩm
CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

-- 2. Chèn dữ liệu mẫu (Gồm cả Điện tử và Thực phẩm)
INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- 3. ĐOẠN CODE GÂY HỎNG DỮ LIỆU (lỗi của thực tập sinh)
-- Hãy phân tích xem tại sao Tên này lại làm "bay màu lợi nhuận của siêu thị?"
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9;

-- (Gợi ý: Anh ấy đã quên mất điều gì ở cuối câu lệnh?)



--  nguyên nhân:
-- Lệnh UPDATE không có mệnh đề WHERE
-- → SQL hiểu rằng phải cập nhật TẤT CẢ các dòng trong bảng PRODUCTS
-- → Toàn bộ 10.000 mặt hàng đều bị giảm giá 10%
-- → Thiếu sót nhỏ nhưng chí mạng: QUÊN WHERE

-- cách sửa:
-- Chỉ giảm giá 10% cho các sản phẩm thuộc ngành hàng 'Electronics'
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';