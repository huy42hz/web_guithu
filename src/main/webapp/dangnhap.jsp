<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập - Letters for you</title>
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

        .login-card { 
            border: none;
            border-radius: 0; 
            box-shadow: 15px 15px 0px rgba(176, 141, 87, 0.15); 
            background: #ffffff;
            border-top: 5px solid #b08d57;
            padding: 40px;
        }

        .brand-logo {
            font-size: 1.8rem;
            color: #b08d57 !important;
            text-decoration: none;
            display: block;
            margin-bottom: 30px;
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
            padding: 12px;
            background-color: #fdfcf9;
        }

        .form-control:focus {
            box-shadow: none;
            border-color: #b08d57;
            background-color: #fff;
        }

        .btn-login {
            background: #2c3e50;
            color: white;
            border: none;
            border-radius: 0;
            padding: 14px;
            text-transform: uppercase;
            font-size: 0.8rem;
            font-weight: 600;
            letter-spacing: 2px;
            transition: 0.3s;
            margin-top: 10px;
        }

        .btn-login:hover {
            background: #b08d57;
            color: white;
            transform: translateY(-2px);
        }

        .link-register {
            color: #b08d57;
            text-decoration: none;
            font-size: 0.9rem;
            font-style: italic;
            transition: 0.2s;
        }

        .link-register:hover {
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
    </style>
</head>
<body class="d-flex align-items-center vh-100">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5 col-lg-4">
            <div class="text-center">
                <a href="HomeController" class="brand-logo">
                    <i class="fa-solid fa-feather-pointed me-2"></i>Letters for you
                </a>
            </div>

            <div class="card login-card">
                <h3 class="text-center mb-4">Chào bạn quay lại</h3>
                
                <form action="DangNhapController" method="post">
                    <div class="mb-3">
                        <label class="form-label">Email của bạn</label>
                        <div class="input-group">
                            <span class="input-group-text bg-transparent border-end-0 border-radius-0" style="border-color: #eaddca;">
                                <i class="fa-regular fa-envelope text-muted"></i>
                            </span>
                            <input type="email" name="email" class="form-control border-start-0" placeholder="email@vi-du.com" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Mật mã</label>
                        <div class="input-group">
                            <span class="input-group-text bg-transparent border-end-0 border-radius-0" style="border-color: #eaddca;">
                                <i class="fa-solid fa-lock text-muted"></i>
                            </span>
                            <input type="password" name="matkhau" class="form-control border-start-0" placeholder="••••••••" required>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-login w-100">
                        Đăng nhập ngay <i class="fa-solid fa-arrow-right-long ms-2"></i>
                    </button>
                </form>

                <c:if test="${not empty thongbao}">
                    <div class="alert alert-vintage mt-3 text-center">
                        <i class="fa-solid fa-circle-exclamation me-1"></i> <c:out value="${thongbao}" />
                    </div>
                </c:if>

                <div class="mt-4 text-center">
                    <a href="DangKyController" class="link-register">
                        Chưa có tài khoản? Đăng ký tại đây
                    </a>
                </div>
            </div>
            
            <p class="text-center mt-4 text-muted small">
                
            </p>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>