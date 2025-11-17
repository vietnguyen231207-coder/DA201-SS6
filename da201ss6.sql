CREATE DATABASE QuanLyThuVien;
USE QuanLyThuVien;
CREATE TABLE TacGia (
    MaTacGia INT AUTO_INCREMENT PRIMARY KEY,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);

CREATE TABLE DocGia (
    MaDocGia INT AUTO_INCREMENT PRIMARY KEY,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15) UNIQUE
);




INSERT INTO TacGia (TenTacGia,QuocTich)
VALUES 
('Nguyen Nhat Ánh', 'Viet Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
INSERT INTO DocGia (TenDocGia, DiaChi, SoDienThoai)
VALUES('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');




SELECT *
FROM TacGia
WHERE QuocTich = 'Việt Nam';
SELECT *
FROM DocGia
WHERE DiaChi LIKE '%Hà Nội%';
SELECT TenDocGia, SoDienThoai
FROM DocGia;




UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;
DELETE FROM TacGia
WHERE MaTacGia = 3;




SELECT *
FROM Sach
WHERE NamXuatBan >= 1990
  AND NamXuatBan <= 2000;
SELECT *
FROM Sach
WHERE NamXuatBan BETWEEN 1990 AND 2000;
SELECT *
FROM Sach
WHERE TenSach = 'Harry Potter và Hòn đá Phù thủy'
   OR TenSach = 'Harry Potter và Phòng chứa Bí mật';
  SELECT *
FROM Sach
WHERE MaTacGia = 1
  AND NamXuatBan > 2000; 
  
  
  
  
SELECT *
FROM Sach
ORDER BY NamXuatBan DESC;
SELECT *
FROM DocGia
ORDER BY TenDocGia ASC;
CREATE TABLE PhieuMuon (
    MaPhieuMuon INT PRIMARY KEY AUTO_INCREMENT,
    NgayMuon DATE,
    NgayTra DATE,
    MaDocGia INT,
    MaSach INT,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
); 


 

ALTER TABLE `Sach`
ADD COLUMN `TrangThai` VARCHAR(50) NULL;
UPDATE `Sach`
SET `TrangThai` = 'Còn hàng'
WHERE `NamXuatBan` < 2000;

-- Cập nhật sách xuất bản từ năm 2000 trở đi
UPDATE `Sach`
SET `TrangThai` = 'Mới nhập'
WHERE `NamXuatBan` >= 2000;
SELECT `TenSach`, `NamXuatBan`, `TrangThai`
FROM `Sach`;




SELECT *
FROM PhieuMuon
WHERE MaDocGia = 1
  AND NgayTra IS NULL;
 DELETE FROM PhieuMuon
WHERE MaDocGia = 1;
 DELETE FROM DocGia
WHERE MaDocGia = 1;






