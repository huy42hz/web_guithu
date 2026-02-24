<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Hộp Thư - Letters for you</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h2, h5, .navbar-brand { font-family: 'Playfair Display', serif; font-weight: 600; color: #2c3e50; }
        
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

        .letter-card { 
            border: none;
            border-radius: 0; 
            box-shadow: 10px 10px 0px rgba(176, 141, 87, 0.1); 
            background: #ffffff;
            transition: transform 0.3s ease;
            border-top: 3px solid #b08d57;
            margin-bottom: 25px;
        }
        .letter-card:hover { transform: translateY(-5px); }

        .card-header-vintage {
            background: transparent;
            border-bottom: 1px dashed #eaddca;
            padding: 20px 25px;
        }

        .btn-vintage {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.7rem;
            font-weight: 600;
            letter-spacing: 1px;
            padding: 8px 16px;
            transition: 0.3s;
        }

        .btn-view { background: #2c3e50; color: white; border: 1px solid #2c3e50; }
        .btn-view:hover { background: #b08d57; border-color: #b08d57; color: white; }
        
        .btn-delete { background: transparent; color: #dc3545; border: 1px solid #dc3545; }
        .btn-delete:hover { background: #dc3545; color: white; }

        .friend-status { 
            color: #b08d57; 
            font-style: italic; 
            font-size: 0.85rem;
            font-family: 'Playfair Display', serif;
        }

        .badge-an-danh {
            background: #f4eee1;
            color: #b08d57;
            border-radius: 0;
            font-weight: 400;
            font-style: italic;
            border: 1px solid #eaddca;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg fixed-top shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="HomeController"><i class="fa-solid fa-feather-pointed me-2"></i>Letters for you</a>
            <div class="ms-auto d-flex gap-3">
                <a class="nav-link text-dark small fw-bold" href="HomeController">TRANG CHỦ</a>
                <a class="nav-link text-dark small fw-bold border-bottom border-dark" href="HopThuController">HỘP THƯ</a>
                <a class="nav-link text-danger small fw-bold" href="DangXuatController">ĐĂNG XUẤT</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5 pt-5 pb-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <h2 class="text-center mb-5 mt-3">Hộp Thư Của Bạn</h2>

                <c:set var="dsThu" value="${requestScope.dsThu}" />
                <c:set var="dsFriendIds" value="${requestScope.dsFriendIds}" />
                
                <c:choose>
                    <c:when test="${not empty dsThu}">
                        <c:forEach var="t" items="${dsThu}">
                            <c:set var="isFriend" value="false" />
                            <c:if test="${not empty dsFriendIds}">
                                <c:forEach var="id" items="${dsFriendIds}">
                                    <c:if test="${id == t.idGui}">
                                        <c:set var="isFriend" value="true" />
                                    </c:if>
                                </c:forEach>
                            </c:if>

                            <div class="letter-card">
                                <div class="card-header-vintage d-flex justify-content-between align-items-center">
                                    <h5 class="mb-0">
                                        <i class="fa-regular fa-envelope-open me-2 opacity-50"></i>
                                        <c:out value="${t.tieuDe}" />
                                    </h5>
                                    <span class="small text-muted font-monospace">
                                        <i class="fa-regular fa-calendar-check me-1"></i> <c:out value="${t.ngayTao}" />
                                    </span>
                                </div>
                                <div class="card-body p-4">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div class="actions">
                                            <a href="ChiTietThuController?id=${t.idThu}" class="btn btn-vintage btn-view me-2 text-decoration-none">
                                                <i class="fa-solid fa-eye me-1"></i> Đọc thư
                                            </a>
                                            <a href="XoaThuController?id=${t.idThu}" class="btn btn-vintage btn-delete text-decoration-none" onclick="return confirm('Xóa thư này?')">
                                                <i class="fa-solid fa-trash-can"></i>
                                            </a>
                                        </div>

                                        <div>
                                            <c:if test="${not t.laAnDanh}">
                                                <c:choose>
                                                    <c:when test="${not isFriend}">
                                                        <form method="post" action="KetBanController" style="display: inline;">
                                                            <input type="hidden" name="action" value="guiyeucau">
                                                            <input type="hidden" name="id_nhan" value="${t.idGui}">
                                                            <button type="submit" class="btn btn-vintage btn-outline-success border-success" style="border-radius: 0; color: #198754;">
                                                                <i class="fa-solid fa-user-plus me-1"></i> Gửi kết bạn
                                                            </button>
                                                        </form>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="friend-status">
                                                            <i class="fa-solid fa-users-rays me-1"></i> Tri kỷ
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:if>
                                            <c:if test="${t.laAnDanh}">
                                                <span class="badge badge-an-danh px-3 py-2">
                                                    <i class="fa-solid fa-user-secret me-1"></i> Người gửi ẩn danh
                                                </span>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-5 bg-white shadow-sm" style="border: 1px dashed #b08d57;">
                            <i class="fa-solid fa-wind fa-3x text-muted mb-4 opacity-25"></i>
                            <h4 class="text-muted">Hộp thư đang chờ gió tới...</h4>
                            <p class="text-muted mb-4 small">Hãy chủ động gửi đi những lá thư ngẫu nhiên để nhận lại yêu thương!</p>
                            <a href="GuiThuNgauNhienController" class="btn btn-vintage btn-view text-decoration-none">
                                <i class="fa-solid fa-paper-plane me-1"></i> Bắt đầu gửi thư
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <footer class="text-center mt-auto pb-5">
        <a href="HomeController" class="btn btn-vintage btn-outline-dark text-decoration-none">
            <i class="fa-solid fa-arrow-left me-1"></i> Trở về bàn làm việc
        </a>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>