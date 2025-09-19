<?php

$host = "localhost"; // Tên máy chủ, thường là 'localhost'
$user = "root";      // Tên người dùng của MySQL, mặc định là 'root'
$pass = "";          // Mật khẩu của người dùng MySQL, mặc định là rỗng
$db = "Banhang";     // Tên cơ sở dữ liệu bạn đã tạo

// Tạo kết nối bằng MySQLi
$conn = mysqli_connect($host, $user, $pass, $db);

// Kiểm tra kết nối
if (!$conn) {
    die("Kết nối thất bại: " . mysqli_connect_error());
}

// Thiết lập bộ ký tự cho kết nối
mysqli_set_charset($conn, "utf8");
