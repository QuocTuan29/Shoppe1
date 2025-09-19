SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";
CREATE DATABASE Banhang;
USE Banhang;
CREATE TABLE khachhang (
    makh INT AUTO_INCREMENT PRIMARY KEY,
    hoten VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    sdt VARCHAR(15),
    diachi VARCHAR(255),
    ngaytao DATETIME DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS nhanvien;

CREATE TABLE nhanvien (
  manv INT AUTO_INCREMENT PRIMARY KEY,
  hoten VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE,
  sdt VARCHAR(15),
  diachi VARCHAR(255)
);
CREATE TABLE taikhoan (
    matk INT AUTO_INCREMENT PRIMARY KEY,
    tendangnhap VARCHAR(50) UNIQUE NOT NULL,
    matkhau VARCHAR(255) NOT NULL,
    vaitro ENUM('khachhang','nhanvien','admin') DEFAULT 'khachhang',
    makh INT,
    manv INT,
    FOREIGN KEY (makh) REFERENCES khachhang(makh),
    FOREIGN KEY (manv) REFERENCES nhanvien(manv)
);

CREATE TABLE sanpham (
    masp INT AUTO_INCREMENT PRIMARY KEY,
    tensp VARCHAR(100) NOT NULL,
    gia DECIMAL(12,2) NOT NULL,
    mota TEXT,
    url_hinhanh VARCHAR(255),
    soluong INT DEFAULT 0
);

CREATE TABLE size_sanpham (
    id INT AUTO_INCREMENT PRIMARY KEY,
    masp INT,
    size VARCHAR(10),
    soluong INT DEFAULT 0,
    FOREIGN KEY (masp) REFERENCES sanpham(masp)
);

CREATE TABLE giohang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    makh INT,
    masp INT,
    size VARCHAR(10),
    soluong INT DEFAULT 1,
    FOREIGN KEY (makh) REFERENCES khachhang(makh),
    FOREIGN KEY (masp) REFERENCES sanpham(masp)
);

CREATE TABLE hoadon (
    mahd INT AUTO_INCREMENT PRIMARY KEY,
    makh INT,
    manv INT,
    ngaylap DATETIME DEFAULT CURRENT_TIMESTAMP,
    tongtien DECIMAL(12,2),
    trangthai ENUM('Chờ xử lý','Đang giao','Hoàn thành','Hủy') DEFAULT 'Chờ xử lý',
    FOREIGN KEY (makh) REFERENCES khachhang(makh),
    FOREIGN KEY (manv) REFERENCES nhanvien(manv)
);

CREATE TABLE chitiethoadon (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mahd INT,
    masp INT,
    size VARCHAR(10),
    soluong INT,
    dongia DECIMAL(12,2),
    FOREIGN KEY (mahd) REFERENCES hoadon(mahd),
    FOREIGN KEY (masp) REFERENCES sanpham(masp)
);

CREATE TABLE thongtin_lienhe (
    id INT AUTO_INCREMENT PRIMARY KEY,
    makh INT,
    hoten VARCHAR(100),
    email VARCHAR(100),
    sdt VARCHAR(15),
    noidung TEXT,
    ngaygui DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (makh) REFERENCES khachhang(makh)
);

CREATE TABLE nhanvien (
    manv INT AUTO_INCREMENT PRIMARY KEY,
    hoten VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    sdt VARCHAR(15),
    diachi VARCHAR(255),
    chucvu VARCHAR(50)
);

CREATE TABLE taikhoan (
    matk INT AUTO_INCREMENT PRIMARY KEY,
    tendangnhap VARCHAR(50) UNIQUE NOT NULL,
    matkhau VARCHAR(255) NOT NULL,
    vaitro ENUM('khachhang','nhanvien','admin') DEFAULT 'khachhang',
    makh INT,
    manv INT,
    FOREIGN KEY (makh) REFERENCES khachhang(makh),
    FOREIGN KEY (manv) REFERENCES nhanvien(manv)
);

CREATE TABLE sanpham (
    masp INT AUTO_INCREMENT PRIMARY KEY,
    tensp VARCHAR(100) NOT NULL,
gia DECIMAL(12,2) NOT NULL,
    mota TEXT,
    url_hinhanh VARCHAR(255),
    soluong INT DEFAULT 0
);

CREATE TABLE size_sanpham (
    id INT AUTO_INCREMENT PRIMARY KEY,
    masp INT,
    size VARCHAR(10),
    soluong INT DEFAULT 0,
    FOREIGN KEY (masp) REFERENCES sanpham(masp)
);

CREATE TABLE giohang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    makh INT,
    masp INT,
    size VARCHAR(10),
    soluong INT DEFAULT 1,
    FOREIGN KEY (makh) REFERENCES khachhang(makh),
    FOREIGN KEY (masp) REFERENCES sanpham(masp)
);

CREATE TABLE hoadon (
    mahd INT AUTO_INCREMENT PRIMARY KEY,
    makh INT,
    manv INT,
    ngaylap DATETIME DEFAULT CURRENT_TIMESTAMP,
    tongtien DECIMAL(12,2),
    trangthai ENUM('Chờ xử lý','Đang giao','Hoàn thành','Hủy') DEFAULT 'Chờ xử lý',
    FOREIGN KEY (makh) REFERENCES khachhang(makh),
    FOREIGN KEY (manv) REFERENCES nhanvien(manv)
);

CREATE TABLE chitiethoadon (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mahd INT,
    masp INT,
    size VARCHAR(10),
    soluong INT,
    dongia DECIMAL(12,2),
    FOREIGN KEY (mahd) REFERENCES hoadon(mahd),
    FOREIGN KEY (masp) REFERENCES sanpham(masp)
);

CREATE TABLE thongtin_lienhe (
    id INT AUTO_INCREMENT PRIMARY KEY,
    makh INT,
    hoten VARCHAR(100),
    email VARCHAR(100),
    sdt VARCHAR(15),
    noidung TEXT,
    ngaygui DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (makh) REFERENCES khachhang(makh)
);


