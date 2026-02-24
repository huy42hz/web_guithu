<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Gửi Thư Ngẫu Nhiên - Letters for you</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h4, label, .navbar-brand { font-family: 'Playfair Display', serif; font-weight: 600; color: #2c3e50; }
        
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

        .form-container { max-width: 650px; margin: 80px auto; }
        
        .card { 
            border: none;
            border-radius: 0; 
            box-shadow: 15px 15px 0px rgba(176, 141, 87, 0.1); 
            background: #ffffff;
            border-top: 5px solid #ff7e5f;
        }

        .card-header { 
            background: transparent; 
            border-bottom: 1px dashed #eaddca; 
            padding: 30px;
        }

        .form-control, .form-select {
            border-radius: 0;
            border: 1px solid #eaddca;
            padding: 12px;
            background-color: #fdfcf9;
        }
        .form-control:focus, .form-select:focus {
            box-shadow: none;
            border-color: #ff7e5f;
            background-color: #fff;
        }

        textarea { min-height: 180px; resize: none; }

        .btn-gui { 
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
        .btn-gui:hover { background: #ff7e5f; color: white; transform: translateY(-2px); }

        .btn-nav {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.7rem;
            font-weight: 600;
            letter-spacing: 1px;
        }

        .alert { border-radius: 0; border: none; border-left: 4px solid; }
    </style>
</head>
<body>
    
    <nav class="navbar navbar-expand-lg fixed-top shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="HomeController"><i class="fa-solid fa-feather-pointed me-2"></i>Letters for you</a>
            <div class="ms-auto d-flex gap-3">
                <a class="nav-link text-dark small fw-bold" href="HopThuController">HỘP THƯ</a>
                <a class="nav-link text-dark small fw-bold border-bottom border-dark" href="#">GỬI NGẪU NHIÊN</a>
                <a class="nav-link text-danger small fw-bold" href="DangXuatController">ĐĂNG XUẤT</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="form-container">
            <div class="card">
                <div class="card-header text-center">
                    <h4 class="mb-2 text-uppercase"><i class="fa-solid fa-shuffle me-2 opacity-50"></i> Gửi Thư Ngẫu Nhiên</h4>
                    <p class="mb-0 text-muted small italic">Một dòng tin nhắn nhỏ có thể thắp sáng ngày của ai đó.</p>
                </div>
                <div class="card-body p-4 p-md-5">
                    <c:set var="thongbao" value="${requestScope.thongbao}" />
                    <c:set var="nguoiNhan" value="${requestScope.nguoiNhan}" />
                    <c:set var="ok" value="${not empty thongbao and fn:contains(thongbao, 'thành công')}" />
                    
                    <c:if test="${not empty thongbao}">
                        <div class="alert alert-${ok ? 'success' : 'danger'} alert-dismissible fade show mb-4" role="alert">
                            <i class="fa-solid ${ok ? 'fa-circle-check' : 'fa-circle-exclamation'} me-2"></i>
                            <c:out value="${thongbao}" />
                            <c:if test="${not empty nguoiNhan}">
                                <div class="mt-2 pt-2 border-top border-dark border-opacity-10 small text-dark">
                                    <i class="fa-solid fa-paper-plane me-1"></i> Đã gửi đến: <b><c:out value="${nguoiNhan.hoTen}" /></b>
                                </div>
                            </c:if>
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <form method="post" action="GuiThuNgauNhienController">
                        <div class="mb-4">
                            <label for="tieude" class="form-label small text-uppercase fw-bold"><i class="fa-solid fa-pen-fancy me-1"></i> Tiêu đề thư</label>
                            <input type="text" name="tieude" id="tieude" class="form-control" placeholder="Tên bức thư của bạn..." required>
                        </div>

                        <div class="mb-4">
                            <label for="noidung" class="form-label small text-uppercase fw-bold"><i class="fa-solid fa-message me-1"></i> Nội dung thông điệp</label>
                            <textarea name="noidung" id="noidung" class="form-control" placeholder="Viết những lời chân thành từ trái tim..." required></textarea>
                        </div>

                        <div class="row g-3 mb-4">
                            <div class="col-md-6">
                                <label for="loai" class="form-label small text-uppercase fw-bold"><i class="fa-solid fa-tags me-1"></i> Loại hình</label>
                                <select name="loai" id="loai" class="form-select">
                                    <option value="online">Thư trực tuyến</option>
                                    <option value="an_danh">Ẩn danh</option>
                                </select>
                            </div>
                            <div class="col-md-6 d-flex align-items-end">
                                <div class="form-check mb-2">
                                    <input type="checkbox" name="anDanh" class="form-check-input" id="anDanh">
                                    <label class="form-check-label small fw-bold" for="anDanh">
                                        <i class="fa-solid fa-user-secret me-1"></i> Chế độ ẩn danh
                                    </label>
                                </div>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-gui w-100">
                            <i class="fa-solid fa-paper-plane me-2"></i> Phóng cánh chim bồ câu
                        </button>
                    </form>
                </div>
            </div>

            <div class="text-center mt-5">
                <a href="HomeController" class="btn btn-outline-dark btn-nav me-2 px-4">
                    <i class="fa-solid fa-house me-1"></i> Trang Chủ
                </a>
                <a href="KetBanController?action=banbe" class="btn btn-outline-primary btn-nav px-4 border-primary" style="color: #0d6efd;">
                    <i class="fa-solid fa-users me-1"></i> Bạn Bè
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>