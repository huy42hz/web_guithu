<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <title>Yêu Cầu Kết Bạn - Letters for you</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h2, h5 { font-family: 'Playfair Display', serif; font-weight: 600; color: #2c3e50; }
        body { 
            background-color: #fdfaf5; 
            background-image: radial-gradient(#d1d1d1 0.5px, transparent 0.5px);
            background-size: 20px 20px;
            min-height: 100vh;
            padding: 40px 0;
        }
        .request-item { 
            border: none;
            border-radius: 0; 
            margin: 15px 0; 
            padding: 25px; 
            background: white; 
            box-shadow: 10px 10px 0px rgba(176, 141, 87, 0.1);
            border-top: 3px solid #b08d57;
            transition: transform 0.3s ease;
        }
        .request-item:hover { transform: translateY(-5px); }
        .btn-chap { 
            background: #2c3e50; 
            color: white; 
            border-radius: 0;
            padding: 8px 20px;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            border: 1px solid #2c3e50;
            transition: 0.3s;
        }
        .btn-chap:hover { background: #b08d57; border-color: #b08d57; color: white; }
        .btn-choi { 
            background: transparent; 
            color: #dc3545; 
            border-radius: 0;
            padding: 8px 20px;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            border: 1px solid #dc3545;
            transition: 0.3s;
        }
        .btn-choi:hover { background: #dc3545; color: white; }
        .btn-nav {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 1.5px;
            padding: 10px 20px;
            font-weight: 600;
        }
        .timestamp { font-size: 0.85rem; color: #b08d57; font-style: italic; }
    </style>
</head>
<body>
    <c:set var="dsYeuCau" value="${requestScope.dsYeuCau}" />
    <div class="container" style="max-width: 700px;">
        <h2 class="text-center mb-5">Yêu Cầu Kết Bạn</h2>

        <c:choose>
            <c:when test="${not empty dsYeuCau}">
                <c:forEach var="y" items="${dsYeuCau}">
                    <div class="request-item">
                        <div class="d-flex align-items-center mb-3">
                            <div class="me-3">
                                <i class="fa-solid fa-envelope-open-text fa-2x" style="color: #b08d57; opacity: 0.6;"></i>
                            </div>
                            <div>
                                <h5 class="mb-0">Một người bí ẩn muốn kết bạn :></h5>
                                <span class="timestamp">Ngày gửi: <c:out value="${y.ngayGui}" /></span>
                            </div>
                        </div>
                        <div class="actions mt-4 pt-3 border-top">
                            <form method="post" action="KetBanController" style="display: inline;">
                                <input type="hidden" name="action" value="chapnhan">
                                <input type="hidden" name="id_yeu_cau" value="${y.idYeuCau}">
                                <button type="submit" class="btn btn-chap me-2">
                                    <i class="fa-solid fa-check me-1"></i> Chấp Nhận
                                </button>
                            </form>
                            <form method="post" action="KetBanController" style="display: inline;">
                                <input type="hidden" name="action" value="choi">
                                <input type="hidden" name="id_yeu_cau" value="${y.idYeuCau}">
                                <button type="submit" class="btn btn-choi" onclick="return confirm('Chối yêu cầu?')">
                                    <i class="fa-solid fa-xmark me-1"></i> Từ Chối
                                </button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="request-item text-center p-5">
                    <i class="fa-solid fa-wind fa-3x mb-3" style="color: #dee2e6;"></i>
                    <p class="text-muted">Không có yêu cầu kết bạn nào đang chờ.</p>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="text-center mt-5">
            <a href="HomeController" class="btn btn-outline-dark btn-nav me-2">
                <i class="fa-solid fa-house me-1"></i> Về Trang Chủ
            </a>
            <a href="KetBanController?action=banbe" class="btn btn-dark btn-nav">
                <i class="fa-solid fa-users me-1"></i> Danh Sách Bạn Bè
            </a>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>