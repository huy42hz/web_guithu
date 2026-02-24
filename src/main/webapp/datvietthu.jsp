<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đặt Viết Thư Tay - Letters for you</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h1, h2, h3, label, .navbar-brand { font-family: 'Playfair Display', serif; font-weight: 600; color: #2c3e50; }
        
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
            box-shadow: 15px 15px 0px rgba(176, 141, 87, 0.1); 
            background: #ffffff;
            border-top: 5px solid #b08d57;
        }

        .form-label { font-size: 0.85rem; text-transform: uppercase; letter-spacing: 1px; color: #b08d57; }
        
        .form-control, .form-select {
            border-radius: 0;
            border: 1px solid #eaddca;
            padding: 12px;
            background-color: #fdfcf9;
            transition: 0.3s;
        }
        .form-control:focus, .form-select:focus {
            box-shadow: none;
            border-color: #b08d57;
            background-color: #fff;
        }

        .premium { color: #d4a373; font-weight: 600; font-style: italic; }
        
        .btn-main { 
            background: #2c3e50; 
            color: white; 
            border: none; 
            border-radius: 0; 
            padding: 15px; 
            text-transform: uppercase;
            font-size: 0.8rem;
            font-weight: 600;
            letter-spacing: 2px;
            transition: 0.3s;
        }
        .btn-main:hover { background: #b08d57; color: white; transform: translateY(-3px); }

        .alert-info {
            background: #f4eee1;
            border: none;
            border-left: 4px solid #b08d57;
            color: #2c3e50;
            border-radius: 0;
        }

        .required-star { color: #ff6b6b; margin-left: 3px; }
        
        .form-section-title {
            border-bottom: 1px dashed #eaddca;
            padding-bottom: 10px;
            margin-bottom: 25px;
            font-size: 1.25rem;
        }
    </style>
</head>
<body>
    
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand" href="HomeController"><i class="fa-solid fa-feather-pointed me-2"></i>Letters for you</a>
            <div class="ms-auto d-flex align-items-center">
                <a href="HopThuController" class="btn btn-outline-dark btn-sm me-2 rounded-0 small fw-bold">HỘP THƯ</a>
                <a href="TheoDoiDonThuController" class="btn btn-outline-dark btn-sm me-3 rounded-0 small fw-bold">THEO DÕI ĐƠN</a>
                <span class="me-3 text-muted small d-none d-md-inline">Xin chào, <b>${sessionScope.nguoi_dung.hoTen}</b></span>
                <a href="DangXuatController" class="btn btn-outline-danger btn-sm rounded-0 small fw-bold">ĐĂNG XUẤT</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5 pt-5 pb-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card p-4 p-md-5">
                    <div class="text-center mb-5">
                        <h2 class="mb-2">Đặt Viết Thư Tay</h2>
                        <p class="text-muted small italic">Từng nét chữ, gửi trọn tâm tình vào trang giấy.</p>
                    </div>
                    
                    <c:if test="${not empty thongbao}">
                        <div class="alert alert-info mb-4">
                            <i class="fa-solid fa-circle-info me-2"></i> ${thongbao}
                        </div>
                    </c:if>

                    <form method="POST" action="DatVietThuController">
                        <h5 class="form-section-title"><i class="fa-solid fa-palette me-2 opacity-50"></i> Lựa chọn phong cách</h5>
                        
                        <div class="row">
                            <div class="col-md-6 mb-4">
                                <label class="form-label">Chủ đề thư<span class="required-star">*</span></label>
                                <select name="id_chu_de" class="form-select" required>
                                    <option value="">-- Chọn chủ đề --</option>
                                    <c:forEach var="cd" items="${dsChuDe}">
                                        <option value="${cd.idChuDe}" ${cd.laGoiCaoCap ? 'style="color:#d4a373; font-weight:bold;"' : ''}>
                                            ${cd.tenChuDe} ${cd.laGoiCaoCap ? '✧ Premium' : ''}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-6 mb-4">
                                <label class="form-label">Mẫu trang trí<span class="required-star">*</span></label>
                                <select name="id_trang_tri" class="form-select" required>
                                    <option value="">-- Chọn mẫu giấy --</option>
                                    <c:forEach var="mt" items="${dsMau}">
                                        <option value="${mt.idTrangTri}">${mt.tenMau}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <h5 class="form-section-title mt-2"><i class="fa-solid fa-map-location-dot me-2 opacity-50"></i> Thông tin người nhận</h5>

                        <div class="mb-4">
                            <label class="form-label">Tên người nhận<span class="required-star">*</span></label>
                            <input type="text" name="ten_nguoi_nhan" class="form-control" required placeholder="Họ và tên người nhận thư">
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Địa chỉ giao thư<span class="required-star">*</span></label>
                            <textarea name="dia_chi_nhan" class="form-control" rows="2" required placeholder="Số nhà, tên đường, phường/xã, quận/huyện..."></textarea>
                        </div>

                        <h5 class="form-section-title mt-2"><i class="fa-solid fa-pen-nib me-2 opacity-50"></i> Nội dung thông điệp</h5>

                        <div class="mb-5">
                            <label class="form-label">Lời nhắn gửi<span class="required-star">*</span></label>
                            <textarea name="noi_dung" class="form-control" rows="8" required placeholder="Viết nội dung thư tại đây. Chúng mình sẽ nắn nót từng chữ cho bạn..."></textarea>
                            <div class="form-text italic small mt-2">Nội dung sẽ được viết tay hoàn toàn trên giấy cao cấp.</div>
                        </div>

                        <button type="submit" class="btn btn-main w-100 py-3">
                            <i class="fa-solid fa-paper-plane me-2"></i> Xác Nhận Đặt Viết Thư
                        </button>
                    </form>
                </div>
                
                <div class="text-center mt-4">
                    <a href="HomeController" class="text-decoration-none text-muted small">
                        <i class="fa-solid fa-arrow-left me-1"></i> Quay lại trang chủ
                    </a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>