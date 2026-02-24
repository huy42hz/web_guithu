<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Tham gia cộng đồng - Letters for you</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h3, .brand-logo { font-family: 'Playfair Display', serif; font-weight: 600; color: #2c3e50; }
        
        body { 
            background-color: #fdfaf5; 
            background-image: radial-gradient(#d1d1d1 0.5px, transparent 0.5px);
            background-size: 20px 20px;
        }

        .register-card { 
            border: none;
            border-radius: 0; 
            box-shadow: 15px 15px 0px rgba(176, 141, 87, 0.15); 
            background: #ffffff;
            border-top: 5px solid #2c3e50; /* Màu tối hơn trang login để tạo sự phân biệt */
            padding: 40px;
        }

        .brand-logo {
            font-size: 1.8rem;
            color: #b08d57 !important;
            text-decoration: none;
            display: block;
            margin-bottom: 25px;
        }

        .form-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
            color: #6c757d;
        }

        .form-control {
            border-radius: 0;
            border: 1px solid #eaddca;
            padding: 10px 12px;
            background-color: #fdfcf9;
        }

        .form-control:focus {
            box-shadow: none;
            border-color: #b08d57;
            background-color: #fff;
        }

        .btn-register {
            background: #b08d57;
            color: white;
            border: none;
            border-radius: 0;
            padding: 14px;
            text-transform: uppercase;
            font-size: 0.8rem;
            font-weight: 600;
            letter-spacing: 2px;
            transition: 0.3s;
            margin-top: 15px;
        }

        .btn-register:hover {
            background: #2c3e50;
            color: white;
            transform: translateY(-2px);
        }

        .link-login {
            color: #b08d57;
            text-decoration: none;
            font-size: 0.9rem;
            font-style: italic;
        }

        .link-login:hover {
            color: #2c3e50;
            text-decoration: underline;
        }

        .alert-vintage {
            background-color: #fff5f5;
            color: #c0392b;
            border: 1px solid #f8d7da;
            border-radius: 0;
            font-size: 0.85rem;
            padding: 10px;
        }

        .input-group-text {
            border-radius: 0;
            border-color: #eaddca;
            background: transparent;
            color: #adb5bd;
        }
    </style>
</head>
<body class="d-flex align-items-center vh-100">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="text-center">
                <a href="HomeController" class="brand-logo">
                    <i class="fa-solid fa-feather-pointed me-2"></i>Letters for you
                </a>
            </div>

            <div class="card register-card">
                <h3 class="text-center mb-4">Ghi danh thành viên</h3>
                
                <form action="DangKyController" method="post">
                    <div class="row">
                        <div class="col-12 mb-3">
                            <label class="form-label">Họ và tên <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fa-regular fa-user"></i></span>
                                <input type="text" name="hoten" class="form-control" placeholder="Ví dụ: Nguyễn Văn A" required>
                            </div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email liên lạc <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-regular fa-envelope"></i></span>
                            <input type="email" name="email" class="form-control" placeholder="email@vi-du.com" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Thiết lập mật mã <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                            <input type="password" name="matkhau" class="form-control" placeholder="Tối thiểu 6 ký tự" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Địa chỉ gửi thư (nếu có)</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-map-location-dot"></i></span>
                            <input type="text" name="diachi" class="form-control" placeholder="Số nhà, tên đường, tỉnh thành...">
                        </div>
                    </div>

                    <button type="submit" class="btn btn-register w-100">
                        Bắt đầu hành trình <i class="fa-solid fa-pen-nib ms-2"></i>
                    </button>
                </form>

                <c:if test="${not empty thongbao}">
                    <div class="alert alert-vintage mt-3 text-center">
                        <i class="fa-solid fa-circle-exclamation me-1"></i> <c:out value="${thongbao}" />
                    </div>
                </c:if>

                <div class="mt-4 text-center">
                    <a href="dangnhap.jsp" class="link-login">
                        Đã có tài khoản? Quay lại trang Đăng nhập
                    </a>
                </div>
            </div>

            <p class="text-center mt-4 text-muted small">
                Bằng cách đăng ký, bạn đồng ý với các <u>Điều khoản cộng đồng</u> của chúng tôi.
            </p>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>