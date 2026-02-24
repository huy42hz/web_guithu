<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Theo Dõi Đơn Thư - Letters for you</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
    <meta http-equiv="Pragma" content="no-cache">
    <meta http-equiv="Expires" content="0">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h1, h2, h5, .navbar-brand { font-family: 'Playfair Display', serif; font-weight: 600; color: #2c3e50; }
        
        body { 
            background-color: #fdfaf5; 
            background-image: radial-gradient(#d1d1d1 0.5px, transparent 0.5px);
            background-size: 20px 20px;
            min-height: 100vh;
        }

        .navbar { 
            background: rgba(253, 250, 245, 0.9) !important; 
            backdrop-filter: blur(10px); 
            border-bottom: 1px solid rgba(176, 141, 87, 0.2);
        }
        .navbar-brand { color: #b08d57 !important; font-size: 1.5rem; }

        .card { 
            border: none;
            border-radius: 0; 
            box-shadow: 10px 10px 0px rgba(176, 141, 87, 0.1); 
            background: #ffffff;
            transition: transform 0.3s ease;
            border-top: 3px solid #b08d57;
        }
        .card:hover { transform: translateY(-5px); }

        .status-pending { 
            background: #fdf6e3; 
            color: #b08d57; 
            border: 1px solid #eaddca;
            border-radius: 0;
            font-style: italic;
        }
        .status-sent { 
            background: #2c3e50; 
            color: #ffffff; 
            border-radius: 0;
            font-style: normal;
            text-transform: uppercase;
            font-size: 0.7rem;
            letter-spacing: 1px;
        }

        .btn-nav {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.7rem;
            font-weight: 600;
            letter-spacing: 1px;
        }

        .info-label { color: #b08d57; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 1px; }
        .order-id { font-size: 0.9rem; color: #6c757d; border-bottom: 1px dashed #dee2e6; padding-bottom: 5px; margin-bottom: 15px; }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand" href="HomeController">
                <i class="fa-solid fa-feather-pointed me-2"></i>Letters for you
            </a>
            <div class="ms-auto d-flex align-items-center">
                <a href="HopThuController" class="btn btn-outline-dark btn-nav btn-sm me-2">Hộp thư</a>
                <a href="DatVietThuController" class="btn btn-dark btn-nav btn-sm me-3">Đặt thư tay</a>
                <span class="me-3 text-muted small d-none d-md-inline">Xin chào, <b>${sessionScope.nguoi_dung.hoTen}</b></span>
                <a href="DangXuatController" class="btn btn-outline-danger btn-nav btn-sm">Đăng xuất</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5 pt-5 pb-5">
        <h2 class="text-center mb-5 mt-3">Theo Dõi Đơn Thư Tay</h2>

        <c:choose>
            <c:when test="${empty dsDon}">
                <div class="card p-5 text-center">
                    <i class="fa-solid fa-box-open fa-3x mb-3" style="color: #dee2e6;"></i>
                    <p class="text-muted fs-5">Bạn chưa có đơn thư nào trong hành trình này.</p>
                    <div class="mt-3">
                        <a href="DatVietThuController" class="btn btn-dark btn-nav">Bắt đầu đặt thư ngay</a>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row g-4">
                    <c:forEach var="don" items="${dsDon}">
                        <div class="col-md-6">
                            <div class="card p-4">
                                <div class="order-id d-flex justify-content-between align-items-center">
                                    <span>MÃ ĐƠN HÀNG: #<c:out value="${don.idDon}"/></span>
                                    <i class="fa-solid fa-stamp text-muted opacity-25"></i>
                                </div>
                                
                                <div class="mb-2">
                                    <span class="info-label d-block">Người nhận</span>
                                    <span class="fw-bold fs-5 text-dark">${don.tenNguoiNhan}</span>
                                </div>
                                
                                <div class="mb-3">
                                    <span class="info-label d-block">Địa chỉ giao</span>
                                    <span class="text-muted small">${don.diaChiNhan}</span>
                                </div>

                                <div class="d-flex justify-content-between align-items-center mt-3 pt-3 border-top">
                                    <div>
                                        <span class="info-label d-block mb-1">Trạng thái</span>
                                        <span class="badge ${don.trangThai == 'dang_xu_ly' ? 'status-pending' : 'status-sent'} px-3 py-2">
                                            <i class="fa-solid ${don.trangThai == 'dang_xu_ly' ? 'fa-spinner fa-spin-pulse' : 'fa-check'} me-1"></i>
                                            ${don.trangThai == 'dang_xu_ly' ? 'Đang xử lý' : 'Đã gửi đi'}
                                        </span>
                                    </div>
                                    <div class="text-end">
                                        <span class="info-label d-block mb-1">Ngày tạo</span>
                                        <span class="small text-muted">${don.ngayTao}</span>
                                    </div>
                                </div>

                                <c:if test="${not empty don.idNhanVien}">
                                    <div class="mt-3 small text-success italic" style="font-size: 0.75rem;">
                                        <i class="fa-solid fa-user-check me-1"></i> Đã được tiếp nhận bởi nhân viên #${don.idNhanVien}
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>