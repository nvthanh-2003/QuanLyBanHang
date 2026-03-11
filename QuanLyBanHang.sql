CREATE DATABASE IF NOT EXISTS quan_ly_ban_hang;
USE quan_ly_ban_hang;

CREATE TABLE khach_hang (
    ma_khach_hang VARCHAR(5) PRIMARY KEY,
    ho_va_ten_lot VARCHAR(50),
    ten VARCHAR(50),
    dia_chi VARCHAR(255),
    email VARCHAR(50),
    dien_thoai VARCHAR(13)
);

CREATE TABLE san_pham (
    ma_san_pham INT AUTO_INCREMENT PRIMARY KEY,
    ten_sp VARCHAR(50),
    mo_ta VARCHAR(255),
    so_luong INT CHECK (so_luong >= 0),
    don_gia DECIMAL(15,2) CHECK (don_gia >= 0)
);

CREATE TABLE hoa_don (
    ma_hoa_don INT AUTO_INCREMENT PRIMARY KEY,
    ngay_mua_hang DATE,
    ma_khach_hang VARCHAR(5),
    trang_thai VARCHAR(30),
    FOREIGN KEY (ma_khach_hang) REFERENCES khach_hang(ma_khach_hang)
);

CREATE TABLE hoa_don_chi_tiet (
    ma_hoa_don_chi_tiet INT AUTO_INCREMENT PRIMARY KEY,
    ma_hoa_don INT,
    ma_san_pham INT,
    so_luong INT,
    FOREIGN KEY (ma_hoa_don) REFERENCES hoa_don(ma_hoa_don),
    FOREIGN KEY (ma_san_pham) REFERENCES san_pham(ma_san_pham)
);

INSERT INTO khach_hang VALUES 
('KH01', 'Nguyen Van', 'An', 'Ha Noi', 'an@gmail.com', '0912345678'),
('KH02', 'Le Thi', 'Binh', 'Da Nang', 'binh@gmail.com', '0922345678'),
('KH03', 'Tran Minh', 'Chien', 'TP HCM', 'chien@gmail.com', '0932345678'),
('KH04', 'Pham Hoang', 'Dung', 'Can Tho', 'dung@gmail.com', '0942345678'),
('KH05', 'Hoang Ngoc', 'En', 'Hai Phong', 'en@gmail.com', '0952345678');

INSERT INTO san_pham (ten_sp, mo_ta, so_luong, don_gia) VALUES 
('Laptop Dell', 'Core i5, 8GB RAM', 10, 15000000),
('iPhone 13', '128GB, Blue', 5, 18000000),
('Chuot Logitech', 'Wireless G304', 50, 500000),
('Ban phim Co', 'Akko 3068', 20, 1200000),
('Tai nghe Sony', 'WH-1000XM4', 8, 7000000);

INSERT INTO hoa_don (ngay_mua_hang, ma_khach_hang, trang_thai) VALUES 
('2016-12-01', 'KH01', 'Chưa thanh toán'),
('2016-12-15', 'KH02', 'Chưa thanh toán'),
('2024-01-10', 'KH03', 'Đã thanh toán'),
('2024-02-20', 'KH04', 'Đã thanh toán'),
('2016-12-25', 'KH05', 'Chưa thanh toán');

INSERT INTO hoa_don_chi_tiet (ma_hoa_don, ma_san_pham, so_luong) VALUES 
(1, 1, 1), (1, 2, 1), (1, 3, 2), (1, 4, 1), (1, 5, 1), 
(2, 1, 2), (2, 3, 1),
(3, 2, 1),
(4, 4, 5),
(5, 5, 1);

SELECT COUNT(*) AS tong_so_khach_hang FROM khach_hang;

SELECT MAX(don_gia) AS don_gia_lon_nhat FROM san_pham;

SELECT MIN(so_luong) AS so_luong_thap_nhat FROM san_pham;

SELECT SUM(so_luong) AS tong_ton_kho FROM san_pham;

SELECT COUNT(*) AS so_hoa_don_chua_tt_12_2016 
FROM hoa_don 
WHERE ngay_mua_hang BETWEEN '2016-12-01' AND '2016-12-31' 
AND trang_thai = 'Chưa thanh toán';

SELECT ma_hoa_don, COUNT(ma_san_pham) AS so_loai_san_pham
FROM hoa_don_chi_tiet
GROUP BY ma_hoa_don;

SELECT ma_hoa_don, COUNT(ma_san_pham) AS so_loai_san_pham
FROM hoa_don_chi_tiet
GROUP BY ma_hoa_don
HAVING COUNT(ma_san_pham) >= 5;

SELECT ma_hoa_don, ngay_mua_hang, ma_khach_hang 
FROM hoa_don 
ORDER BY ngay_mua_hang DESC;