<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi Tiết Đơn Thư - Quản Trị Hệ Thống</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h4, h6, .navbar-brand { font-family: 'Playfair Display', serif; font-weight: 600; }
        
        body { 
            background-color: #f4f7f6; 
            min-height: 100vh;
        }

        .navbar-admin { 
            background: #2c3e50 !important; 
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .card-admin { 
            border: none;
            border-radius: 0; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
            background: #ffffff;
            border-top: 5px solid #2c3e50;
        }

        .card-header { 
            background: transparent; 
            border-bottom: 1px dashed #dee2e6; 
            padding: 25px;
        }

        .detail-section { 
            padding: 15px;
            margin-bottom: 15px;
            border-left: 3px solid #e9ecef;
            transition: 0.3s;
        }
        .detail-section:hover { border-left-color: #b08d57; background: #fafafa; }
        .detail-section h6 { 
            text-transform: uppercase; 
            font-size: 0.75rem; 
            letter-spacing: 1px; 
            color: #b08d57 !important; 
            margin-bottom: 10px;
        }

        .content-box {
            background: #fdfaf5;
            border: 1px solid #eaddca;
            padding: 20px;
            font-style: italic;
            color: #4a4a4a;
            position: relative;
        }

        .badge-status {
            border-radius: 0;
            padding: 6px 12px;
            font-weight: 500;
            text-transform: uppercase;
            font-size: 0.7rem;
        }

        .btn-action {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.75rem;
            font-weight: 600;
            letter-spacing: 1px;
            padding: 12px 25px;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark navbar-admin fixed-top">
        <div class="container">
            <a class="navbar-brand" href="AdminController"><i class="fas fa-shield-halved me-2"></i> Hệ Thống Quản Trị</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link small" href="AdminController"><i class="fas fa-chart-line me-1"></i> Dashboard</a>
                <a class="nav-link small" href="AdminController?action=quanlyusers"><i class="fas fa-users me-1"></i> Users</a>
                <a class="nav-link small" href="HomeController"><i class="fas fa-home me-1"></i> Xem Web</a>
                <a class="nav-link small text-danger fw-bold" href="DangXuatController"><i class="fas fa-sign-out-alt"></i> Thoát</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5 pt-5 pb-5">
        <div class="row justify-content-center">
            <div class="col-lg-9">
                <div class="card card-admin p-2">
                    <div class="card-header text-center">
                        <span class="text-muted small text-uppercase">Hồ sơ đơn thư</span>
                        <h4 class="mb-0 mt-1">Mã Đơn: #${don.idDon}</h4>
                    </div>
                    
                    <div class="card-body p-4 p-md-5">
                        <c:if test="${not empty thongbao}">
                            <div class="alert alert-info border-0 rounded-0 small mb-4">
                                <i class="fas fa-info-circle me-2"></i> ${thongbao}
                            </div>
                        </c:if>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="detail-section">
                                    <h6><i class="fas fa-user-circle me-2"></i>Người Đặt Thư</h6>
                                    <p class="mb-1"><strong>ID Thành viên:</strong> ${don.idNguoiDung}</p>
                                    <p class="mb-0"><strong>Ngày yêu cầu:</strong> ${don.ngayTao}</p>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-section">
                                    <h6><i class="fas fa-map-marker-alt me-2"></i>Người Nhận Thư</h6>
                                    <p class="mb-1"><strong>Họ tên:</strong> ${don.tenNguoiNhan}</p>
                                    <p class="mb-0"><strong>Địa chỉ:</strong> ${don.diaChiNhan}</p>
                                </div>
                            </div>
                        </div>

                        <hr class="opacity-10 my-4">

                        <div class="row">
                            <div class="col-md-4">
                                <div class="detail-section">
                                    <h6>Phân Loại</h6>
                                    <span class="badge bg-dark badge-status">${don.loai}</span>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="detail-section">
                                    <h6>Cách Gửi</h6>
                                    <span class="badge bg-secondary badge-status">${don.cachGui}</span>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="detail-section">
                                    <h6>Trạng Thái</h6>
                                    <span class="badge badge-status ${don.trangThai == 'dang_xu_ly' ? 'bg-warning text-dark' : 'bg-success'}">
                                        ${don.trangThai == 'dang_xu_ly' ? 'Đang Xử Lý' : 'Hoàn Thành'}
                                    </span>
                                </div>
                            </div>
                        </div>

                        <div class="detail-section mt-4">
                            <h6>Thông Số Nghệ Thuật</h6>
                            <div class="row small">
                                <div class="col-4"><strong>Chủ đề:</strong> #${don.idChuDe}</div>
                                <div class="col-4"><strong>Trang trí:</strong> #${don.idTrangTri}</div>
                                <div class="col-4"><strong>Tiêu đề:</strong> ${don.tieuDe}</div>
                            </div>
                        </div>

                        <div class="detail-section mt-4">
                            <h6>Nội Dung Bản Thảo</h6>
                            <div class="content-box">
                                <i class="fas fa-quote-left opacity-25 me-2"></i>
                                ${don.noiDung}
                                <div class="text-end mt-2 opacity-25"><i class="fas fa-quote-right"></i></div>
                            </div>
                        </div>

                        <c:if test="${not empty don.idNhanVien}">
                            <div class="mt-3 text-end small text-muted">
                                <i class="fas fa-user-check me-1"></i> Đã được xác nhận bởi NV: <strong>${don.idNhanVien}</strong>
                            </div>
                        </c:if>

                        <div class="text-center mt-5 pt-4 border-top">
                            <a href="AdminController" class="btn btn-outline-secondary btn-action me-2">
                                <i class="fas fa-chevron-left me-1"></i> Quay Lại
                            </a>
                            <c:if test="${don.trangThai == 'dang_xu_ly'}">
                                <form method="post" action="AdminController" style="display: inline;">
                                    <input type="hidden" name="action" value="duyetDon">
                                    <input type="hidden" name="id_don" value="${don.idDon}">
                                    <button type="submit" class="btn btn-success btn-action px-5" onclick="return confirm('Bạn có chắc chắn muốn duyệt và tiến hành gửi đơn thư này?')">
                                        <i class="fas fa-paper-plane me-2"></i> Duyệt Đơn Thư
                                    </button>
                                </form>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>