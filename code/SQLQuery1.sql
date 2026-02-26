-- XÓA DATABASE (nếu đã tồn tại)
-- SỬ DỤNG DATABASE
USE QTBH;
GO

-- TẠO BẢNG NHÂN VIÊN
CREATE TABLE NhanVien (
    ma_nv NCHAR(5) NOT NULL PRIMARY KEY,
    ten NVARCHAR(70),
    tuoi INT,
    gioi_tinh NCHAR(5),
    ngay_nv DATE
);
GO

-- TẠO BẢNG NHÀ CUNG CẤP
CREATE TABLE NhaCungCap (
    ma_nhacc NCHAR(5) NOT NULL PRIMARY KEY,
    ten_ct NVARCHAR(70),
    dia_chi NVARCHAR(70),
    sdt NCHAR(10)
);
GO

-- TẠO BẢNG KHÁCH HÀNG
CREATE TABLE KhachHang (
    ma_kh NCHAR(5) NOT NULL PRIMARY KEY,
    ten NVARCHAR(70),
    gioi_tinh NCHAR(5),
    dia_chi NVARCHAR(70),
    sdt NCHAR(10)
);
GO

-- TẠO BẢNG SẢN PHẨM
CREATE TABLE SanPham (
    ma_sp NCHAR(5) NOT NULL PRIMARY KEY,
    ma_nhacc NCHAR(5),
    ten_sp NVARCHAR(70),
    hang_sx NVARCHAR(70),
    loai_hang NVARCHAR(70),
    FOREIGN KEY (ma_nhacc) REFERENCES NhaCungCap(ma_nhacc)
);
GO

-- TẠO BẢNG HOÁ ĐƠN NHẬP
CREATE TABLE hdn (
    hd_nhap NCHAR(5) NOT NULL PRIMARY KEY,
    ma_nv NCHAR(5),
    ma_sp NCHAR(5),
    ngay_lp DATE,
    sl INT,
    dg INT,
    thanh_tien INT,
    FOREIGN KEY (ma_nv) REFERENCES NhanVien(ma_nv),
    FOREIGN KEY (ma_sp) REFERENCES SanPham(ma_sp)
);
GO

-- TẠO BẢNG HOÁ ĐƠN XUẤT
CREATE TABLE hdx (
    hd_xuat NCHAR(5) NOT NULL PRIMARY KEY,
    ma_kh NCHAR(5),
    ma_sp NCHAR(5),
    ma_nv NCHAR(5),
    ngay_lp DATE,
    sl INT,
    dg INT,
    thanh_tien INT,
    FOREIGN KEY (ma_kh) REFERENCES KhachHang(ma_kh),
    FOREIGN KEY (ma_sp) REFERENCES SanPham(ma_sp),
    FOREIGN KEY (ma_nv) REFERENCES NhanVien(ma_nv)
);
GO

-- TẠO BẢNG LƯƠNG
CREATE TABLE Luong (
    ma_nv NCHAR(5),
    so_gio INT,
    luong1h INT,
    ngay_nLuong DATE,
    FOREIGN KEY (ma_nv) REFERENCES NhanVien(ma_nv)
);
GO

-- TẠO BẢNG LOẠI HÀNG
CREATE TABLE Loai_Hang (
    ma_lh NCHAR(5) NOT NULL PRIMARY KEY,
    loai_hang NVARCHAR(70)
);
GO

-- TẠO BẢNG TÀI KHOẢN
CREATE TABLE t_k (
    tk NCHAR(20) NOT NULL PRIMARY KEY,
    mk VARCHAR(10),
    ten_nd NVARCHAR(50),
    cv NVARCHAR(9)
);
GO

-- THÊM TÀI KHOẢN MẶC ĐỊNH
INSERT INTO t_k (tk, mk, ten_nd, cv)
VALUES ('Admin', '123', 'Admin', 'Admin');
GO

INSERT INTO NhanVien (ma_nv, ten, tuoi, gioi_tinh, ngay_nv)
VALUES 
('NV01', N'Nguyễn Văn A', 30, N'Nam', '2022-01-10'),
('NV02', N'Lê Thị B', 27, N'Nữ', '2023-03-15');

INSERT INTO NhaCungCap (ma_nhacc, ten_ct, dia_chi, sdt)
VALUES
('NCC01', N'Công ty Sắt Thép Việt', N'123 Trần Hưng Đạo, Q1, TP.HCM', '0909123456'),
('NCC02', N'Công ty Gạch Ngói Miền Tây', N'456 Lý Thường Kiệt, Q10, TP.HCM', '0911222333'),
('NCC03', N'Công ty Xi Măng Hà Tiên', N'789 CMT8, Q3, TP.HCM', '0933344556');

INSERT INTO SanPham (ma_sp, ma_nhacc, ten_sp, hang_sx, loai_hang)
VALUES
('SP01', 'NCC01', N'Sắt cây phi 16', N'Hòa Phát', N'Sắt thép'),
('SP02', 'NCC01', N'Thép tấm 5 ly', N'Pomina', N'Sắt thép'),
('SP03', 'NCC02', N'Gạch ống 8 lỗ', N'Gạch Đồng Tâm', N'Gạch ngói'),
('SP04', 'NCC03', N'Xi măng Hà Tiên 1', N'Hà Tiên', N'Xi măng');

INSERT INTO KhachHang (ma_kh, ten, gioi_tinh, dia_chi, sdt)
VALUES
('KH01', N'Phạm Văn C', N'Nam', N'101 Lê Văn Việt, TP Thủ Đức', '0988777666'),
('KH02', N'Trần Thị D', N'Nữ', N'12 Nguyễn Trãi, Q5', '0977666555');

INSERT INTO hdn (hd_nhap, ma_nv, ma_sp, ngay_lp, sl, dg, thanh_tien)
VALUES
('HDN01', 'NV01', 'SP01', '2025-08-01', 100, 150000, 15000000),
('HDN02', 'NV02', 'SP03', '2025-08-03', 500, 3000, 1500000),
('HDN03', 'NV01', 'SP04', '2025-08-04', 200, 80000, 16000000);

INSERT INTO hdx (hd_xuat, ma_kh, ma_sp, ma_nv, ngay_lp, sl, dg, thanh_tien)
VALUES
('HDX01', 'KH01', 'SP01', 'NV01', '2025-08-05', 50, 160000, 8000000),
('HDX02', 'KH02', 'SP03', 'NV02', '2025-08-06', 300, 3500, 1050000),
('HDX03', 'KH01', 'SP04', 'NV01', '2025-08-07', 100, 90000, 9000000);

INSERT INTO Luong (ma_nv, so_gio, luong1h, ngay_nLuong)
VALUES
('NV01', 160, 50000, '2025-08-01'),
('NV02', 150, 48000, '2025-08-01');
