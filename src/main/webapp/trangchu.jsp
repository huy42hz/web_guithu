<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title> Letters for you</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

  <style>
    * { font-family: 'Inter', sans-serif; }
    h1, h2, h3, h4, h5, h6, .navbar-brand { 
      font-family: 'Playfair Display', serif; 
      font-weight: 600; 
      color: #2c3e50;
    }
    body { 
      background-color: #fdfaf5; 
      background-image: radial-gradient(#d1d1d1 0.5px, transparent 0.5px);
      background-size: 20px 20px;
      color: #34495e;
    }

    .navbar { 
      background: rgba(253, 250, 245, 0.9) !important; 
      backdrop-filter: blur(10px); 
      border-bottom: 1px solid rgba(176, 141, 87, 0.2);
    }
    .navbar-brand { color: #b08d57 !important; font-size: 1.5rem; }

    .hero { 
      position: relative; 
      background: linear-gradient(rgba(44, 62, 80, 0.5), rgba(44, 62, 80, 0.5)), 
                  url('https://images.unsplash.com/photo-1516414447565-b14be0adf13e?auto=format&fit=crop&w=1920&q=80') center/cover no-repeat; 
      color: white; 
      height: 350px; 
      display:flex; 
      align-items:center; 
      justify-content:center;
      text-align: center;
      border-bottom: 5px solid #b08d57;
    }
    .hero h4 { color: white; font-style: italic; text-shadow: 2px 2px 4px rgba(0,0,0,0.3); }

    .card { 
      border: none;
      border-radius: 0; 
      box-shadow: 0 10px 25px rgba(0,0,0,0.05); 
      background: #ffffff;
      transition: transform 0.3s ease;
      border-top: 3px solid #b08d57;
    }
    .card:hover { transform: translateY(-5px); }

    .btn-main { 
      display: inline-block;
      text-decoration: none;
      background: #2c3e50; 
      color: white !important; 
      border-radius: 0; 
      padding: 12px 28px; 
      font-size: 0.8rem;
      font-weight: 600;
      letter-spacing: 2px;
      text-transform: uppercase;
      transition: all 0.3s ease;
    }
    .btn-main:hover { 
      background: #b08d57; 
      letter-spacing: 3px;
    }

    .btn-outline-primary, .btn-outline-info, .btn-outline-secondary, .btn-outline-danger, .btn-outline-warning {
      border-radius: 0;
      text-transform: uppercase;
      font-size: 0.7rem;
      font-weight: 600;
      letter-spacing: 1px;
    }

    .badge-custom {
      background: #b08d57;
      color: white;
      padding: 5px 15px;
      font-style: italic;
      display: inline-block;
      margin-bottom: 10px;
    }

    hr { border-top: 1px solid rgba(176, 141, 87, 0.2); }
  </style>
</head>

<body>

<nav class="navbar navbar-expand-lg fixed-top">
  <div class="container">
    <a class="navbar-brand" href="#"><i class="fa-solid fa-feather-pointed me-2"></i> Letters for you</a>

    <div class="ms-auto d-flex align-items-center">
      <a href="HopThuController" class="btn btn-outline-dark btn-sm me-2">
        Hộp thư (${soThuNhan})
      </a>
     
      <a href="KetBanController?action=yeucau" class="btn btn-outline-dark btn-sm me-2">
         Yêu Cầu Kết Bạn
      </a>
      <a href="KetBanController?action=banbe" class="btn btn-outline-dark btn-sm me-2">
        Bạn Bè
      </a>

      <span class="me-3 text-muted small d-none d-md-inline">
        Xin chào, <b>${nguoiDung.hoTen}</b>
      </span>
      
      <c:if test="${nguoiDung.vaiTro == 'admin'}">
        <a href="AdminController" class="btn btn-outline-warning btn-sm me-2">
            <i class="fas fa-crown"></i> Admin
        </a>
      </c:if>

      <a href="DangXuatController" class="btn btn-outline-danger btn-sm">Đăng xuất</a>
    </div>
  </div>
</nav>

<section class="hero">
  <div class="container px-4">
    <h4>"${quote}"</h4>
  </div>
</section>

<div class="container mt-5 pb-5">
  <div class="row g-4">

    <div class="col-lg-8">
      <div class="card p-5 mb-4 border-top">
        <h3 class="text-dark fw-bold mb-3"> Gửi thư ngẫu nhiên</h3>
        <p class="text-muted">Gửi một thông điệp ẩn danh tới một ai đó trong cộng đồng — có thể là lời nhắn yêu thương hoặc những tâm sự chưa ngỏ .</p>
        <div class="mt-4">
          <a href="GuiThuNgauNhienController" class="btn-main">Gửi thư ngay</a>
        </div>
      </div>

      <div class="card p-5">
        <h3 class="text-dark fw-bold mb-3">Đặt viết thư tay</h3>
        <p class="text-muted">Dịch vụ viết thư tay thủ công trên giấy cao cấp, mang đến cảm giác chân thực và sự trân trọng tuyệt đối.</p>
        <div class="mt-4">
          <a href="DatVietThuController" class="btn-main">
            <i class="fas fa-pen-fancy me-2"></i> Đặt Viết Thư Tay
          </a>
        </div>
      </div>
    </div>

    <div class="col-lg-4">
      <div class="card text-center p-4">
        <div class="mb-3">
          <img src="https://cdn-icons-png.flaticon.com/512/1077/1077114.png" width="60" style="filter: sepia(0.5);">
        </div>
        <h5 class="text-secondary mb-2 small text-uppercase fw-bold">Cấp độ cảm xúc</h5>
        <div class="badge-custom">
          ${danhHieu}
        </div>
        <p class="mt-3 small">Điểm tích lũy: <b class="fs-5">${nguoiDung.diem}</b></p>
        <hr>
        <p class="text-muted small italic">"Gửi nhiều thư hơn để khám phá các danh hiệu mới"</p>
      </div>

      <div class="card mt-4 p-4 text-center" style="border-top-color: #dc3545;">
        <h5 class="fw-bold text-dark small text-uppercase">Danh sách chặn</h5>
        <p class="small text-muted">Quản lý những người làm phiền.</p>
        <a href="ChanController?action=list" class="btn btn-outline-danger btn-sm w-100">
          Truy cập danh sách
        </a>
      </div>

      <div class="card mt-4 p-4 text-center" style="border-top-color: #0dcaf0;">
        <h5 class="fw-bold text-dark small text-uppercase">Theo Dõi Đơn Thư</h5>
        <p class="small text-muted">Trạng thái đơn thư viết tay.</p>
        <a href="TheoDoiDonThuController" class="btn btn-outline-info btn-sm w-100 text-dark">
          Xem đơn của bạn
        </a>
      </div>
    </div>

  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>