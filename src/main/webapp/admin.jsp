<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title> Letters for You</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h2, h5, .navbar-brand, th, label { font-family: 'Playfair Display', serif; font-weight: 600; color: #2c3e50; }
        
        body { 
            background-color: #fdfaf5; 
            background-image: radial-gradient(#d1d1d1 0.5px, transparent 0.5px);
            background-size: 20px 20px;
            min-height: 100vh;
        }

        .navbar { 
            background: #2c3e50 !important; 
            border-bottom: 3px solid #b08d57;
        }
        .navbar-brand { color: #b08d57 !important; font-size: 1.5rem; }

        .card { 
            border: none;
            border-radius: 0; 
            box-shadow: 10px 10px 0px rgba(176, 141, 87, 0.1); 
            background: #ffffff;
            border-top: 4px solid #b08d57;
            margin-bottom: 30px;
        }

        .table { border-collapse: separate; border-spacing: 0 10px; }
        .table thead th { border: none; color: #b08d57; text-transform: uppercase; font-size: 0.8rem; letter-spacing: 1px; }
        .table tbody tr { background: #fdfcf9; transition: 0.3s; }
        .table tbody tr:hover { transform: scale(1.01); box-shadow: 5px 5px 15px rgba(0,0,0,0.05); }
        .table td { vertical-align: middle; border: none; padding: 15px; }

        .form-control, .form-select {
            border-radius: 0;
            border: 1px solid #eaddca;
            padding: 12px;
            background-color: #fdfcf9;
        }
        .form-control:focus { box-shadow: none; border-color: #b08d57; }

        .btn-vintage {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.7rem;
            font-weight: 600;
            letter-spacing: 1px;
            padding: 8px 16px;
            transition: 0.3s;
        }
        .btn-add { background: #b08d57; color: white; border: none; }
        .btn-edit { background: #2c3e50; color: white; border: none; text-decoration: none; }
        .btn-delete { background: transparent; color: #dc3545; border: 1px solid #dc3545; }
        .btn-delete:hover { background: #dc3545; color: white; }

        .badge-active { background: #e8f5e9; color: #2e7d32; border-radius: 0; padding: 5px 10px; }
        .badge-inactive { background: #ffebee; color: #c62828; border-radius: 0; padding: 5px 10px; }
        .badge-role { background: #f4eee1; color: #b08d57; border-radius: 0; border: 1px solid #eaddca; }
    </style>
</head>
<body>
     <nav class="navbar navbar-expand-lg navbar-dark fixed-top shadow">
        <div class="container">
            <a class="navbar-brand" href="HomeController"><i class="fa-solid fa-screwdriver-wrench me-2"></i> ADMIN PANEL</a>
            <div class="navbar-nav ms-auto align-items-center">
                <a class="nav-link active px-3 border-bottom border-warning" href="AdminController">Quản lý đơn</a>
                <a class="nav-link px-3" href="AdminController?action=quanlyusers">Quản lý Users</a>
                <a class="nav-link px-3" href="HomeController">Trang Chủ</a>
                <span class="nav-link text-warning small ms-2">Chào, ${sessionScope.nguoi_dung.hoTen}</span>
                <a class="nav-link ms-3 text-danger" href="DangXuatController"><i class="fa-solid fa-power-off"></i></a>
            </div>
        </div>
    </nav>

    <div class="container mt-5 pt-5 pb-5">
        <div class="d-flex justify-content-between align-items-end mb-4">
            <div>
                <h2 class="mb-0">Bảng Điều Khiển</h2>
                <p class="text-muted small mb-0">Quản lý các hoạt động gửi thư thủ công</p>
            </div>
            
        </div>

        <div class="row mb-5">
            <div class="col-md-4">
                <div class="card stat-card text-center p-4">
                    <p class="mb-2">Tổng Thành Viên</p>
                    <h3 class="mb-0">${soUser}</h3>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card stat-card text-center p-4">
                    <p class="mb-2">Lá Thư Đã Gửi</p>
                    <h3 class="mb-0">${soThu}</h3>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card stat-card text-center p-4" style="border-bottom-color: #dc3545;">
                    <p class="mb-2" style="color: #dc3545;">Đơn Đang Chờ</p>
                    <h3 class="mb-0">${soDonCho}</h3>
                </div>
            </div>
        </div>

        <c:if test="${not empty thongbao}">
            <div class="alert alert-vintage alert-info shadow-sm mb-4">
                <i class="fas fa-info-circle me-2"></i> ${thongbao}
            </div>
        </c:if>

        <div class="card card-table">
            <div class="card-header card-header-vintage d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="fas fa-hourglass-half me-2 opacity-50"></i> Đơn Thư Tay Chờ Xử Lý</h5>
                <span class="badge bg-warning text-dark px-3 rounded-pill">${soDonCho} đơn</span>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${empty dsDonChoDuyet}">
                        <div class="p-5 text-center">
                            <i class="fas fa-check-circle fa-3x text-muted opacity-25 mb-3"></i>
                            <p class="text-muted italic">Tuyệt vời! Tất cả đơn thư đã được xử lý xong.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead>
                                    <tr>
                                        <th class="ps-4">Mã Đơn</th>
                                        <th>Thành Viên</th>
                                        <th>Người Nhận & Địa Chỉ</th>
                                        <th>Gói Dịch Vụ</th>
                                        <th>Ngày Đặt</th>
                                        <th class="text-center">Thao Tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="don" items="${dsDonChoDuyet}">
                                        <tr>
                                            <td class="ps-4 fw-bold text-dark">#${don.idDon}</td>
                                            <td><span class="small text-muted">ID: ${don.idNguoiDung}</span></td>
                                            <td>
                                                <div class="fw-bold">${don.tenNguoiNhan}</div>
                                                <div class="small text-muted" style="max-width: 250px;"><i class="fas fa-map-marker-alt me-1"></i> ${don.diaChiNhan}</div>
                                            </td>
                                            <td><span class="badge bg-light text-dark border small px-2">${don.loai}</span></td>
                                            <td class="small">${don.ngayTao}</td>
                                            <td class="text-center">
                                                <div class="d-flex justify-content-center gap-2">
                                                    <a href="AdminController?action=chitietdon&id=${don.idDon}" class="btn btn-vintage btn-chitiet">
                                                        <i class="fas fa-search me-1"></i> Xem
                                                    </a>
                                                    <form method="post" action="AdminController" class="m-0">
                                                        <input type="hidden" name="action" value="duyetDon">
                                                        <input type="hidden" name="id_don" value="${don.idDon}">
                                                        <button type="submit" class="btn btn-vintage btn-duyet" onclick="return confirm('Xác nhận đã viết xong và gửi bức thư này?')">
                                                            <i class="fas fa-check me-1"></i> Duyệt
                                                        </button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>