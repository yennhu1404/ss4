CREATE DATABASE QuanLyNhanSu;
USE QuanLyNhanSu;

CREATE TABLE PhongBan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_phong_ban VARCHAR(100) NOT NULL
);

CREATE TABLE NhanVien (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    ngay_vao_lam DATE,
    phong_ban_id INT
);

ALTER TABLE NhanVien
ADD CONSTRAINT fk_phongban
FOREIGN KEY (phong_ban_id) REFERENCES PhongBan(id);

INSERT INTO PhongBan (ten_phong_ban)
VALUES
('Nhân sự'),
('Kế toán'),
('IT');

INSERT INTO NhanVien (ho_ten, email, ngay_vao_lam, phong_ban_id)
VALUES
('Nguyen Van Thanh', 'thanh.nguyen@email.com', '2023-09-01', 1),
('Tran Thi Ha', 'Ha.tran@email.com', '2023-10-05', 3);

SELECT nv.*
FROM NhanVien nv
JOIN PhongBan pb ON nv.phong_ban_id = pb.id
WHERE pb.ten_phong_ban = 'IT';

UPDATE NhanVien nv
JOIN PhongBan pb_new ON pb_new.ten_phong_ban = 'Nhân sự'
SET nv.phong_ban_id = pb_new.id
WHERE nv.ho_ten = 'Trần Văn An';

DELETE FROM NhanVien
WHERE ho_ten = 'Lê Thị Bích';



-- Task 1: Tạo CSDL
CREATE DATABASE QuanLyNhanSu;
USE QuanLyNhanSu;

-- Task 2: Tạo bảng PhongBan
CREATE TABLE PhongBan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_phong_ban VARCHAR(100)
);

-- Task 3: Tạo bảng NhanVien
CREATE TABLE NhanVien (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    ngay_vao_lam DATE,
    phong_ban_id INT
);

-- Task 4: Thêm ràng buộc khóa ngoại
ALTER TABLE NhanVien
ADD CONSTRAINT fk_phongban
FOREIGN KEY (phong_ban_id)
REFERENCES PhongBan(id);

-- Task 5: Chèn dữ liệu vào bảng PhongBan
INSERT INTO PhongBan (ten_phong_ban)
VALUES 
('Nhân sự'),
('Kế toán'),
('IT');

-- Task 6: Chèn dữ liệu vào bảng NhanVien
INSERT INTO NhanVien (ho_ten, email, ngay_vao_lam, phong_ban_id)
VALUES
('Nguyễn Văn A', 'a.nv@email.com', '2023-05-10', 1),
('Phạm Thị C', 'c.pt@email.com', '2023-06-20', 2);

-- Task 7: (mysqlimport) Nạp dữ liệu từ file CSV (thực hiện ngoài SQL)
-- File CSV sẽ được dùng ở bước báo cáo

-- Task 8: Truy vấn tất cả nhân viên thuộc phòng ban 'IT'
SELECT N.id, N.ho_ten, N.email, N.ngay_vao_lam, P.ten_phong_ban
FROM NhanVien N
JOIN PhongBan P ON N.phong_ban_id = P.id
WHERE P.ten_phong_ban = 'IT';

-- Task 9: Cập nhật phòng ban của nhân viên 'Trần Văn An' sang 'Nhân sự'
UPDATE NhanVien
SET phong_ban_id = (
    SELECT id FROM PhongBan WHERE ten_phong_ban = 'Nhân sự'
)
WHERE ho_ten = 'Trần Văn An';

-- Task 10: Xóa nhân viên 'Lê Thị Bích'
DELETE FROM NhanVien
WHERE ho_ten = 'Lê Thị Bích';