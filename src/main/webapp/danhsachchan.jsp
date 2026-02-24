<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Chặn - Letters for you</title>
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

        .container { max-width: 800px; padding-top: 80px; padding-bottom: 50px; }

        .blocked-card { 
            border: none;
            border-radius: 0; 
            box-shadow: 10px 10px 0px rgba(44, 62, 80, 0.05); 
            background: #ffffff;
            border-left: 4px solid #6c757d;
            padding: 20px 25px;
            margin-bottom: 20px;
            transition: 0.3s;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .blocked-card:hover { transform: translateX(5px); box-shadow: 12px 12px 0px rgba(44, 62, 80, 0.08); }

        .user-info h5 { margin: 0; font-size: 1.1rem; color: #343a40; }
        .user-info p { margin: 0; font-size: 0.8rem; color: #adb5bd; text-transform: uppercase; letter-spacing: 1px; }

        .btn-vintage {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.7rem;
            font-weight: 600;
            letter-spacing: 1px;
            padding: 8px 18px;
            transition: 0.3s;
        }
        
        .btn-unblock { 
            background: transparent; 
            color: #dc3545; 
            border: 1px solid #dc3545; 
        }
        .btn-unblock:hover { background: #dc3545; color: white; }

        .btn-nav { border: 1px solid #2c3e50; color: #2c3e50; background: transparent; text-decoration: none; }
        .btn-nav:hover { background: #2c3e50; color: white; }

        .alert-vintage {
            border-radius: 0;
            border: none;
            border-left: 4px solid;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <c:set var="dsBlocked" value="${requestScope.dsBlocked}" />
    <c:set var="thongBao" value="${param.unblock}" />

    <div class="container">
        <h2 class="text-center mb-5 mt-3">Hạn Chế Liên Lạc</h2>

        <c:choose>
            <c:when test="${thongBao == 'ok'}">
                <div class="alert alert-success alert-vintage mb-4">
                    <i class="fa-solid fa-circle-check me-2"></i> Đã bỏ chặn thành công! Cánh cửa liên lạc đã mở lại.
                </div>
            </c:when>
            <c:when test="${thongBao == 'fail'}">
                <div class="alert alert-danger alert-vintage mb-4">
                    <i class="fa-solid fa-circle-xmark me-2"></i> Rất tiếc, đã có lỗi xảy ra khi thực hiện thao tác này.
                </div>
            </c:when>
        </c:choose>

        <c:choose>
            <c:when test="${not empty dsBlocked}">
                <div class="row">
                    <c:forEach var="b" items="${dsBlocked}">
                        <div class="col-12">
                            <div class="blocked-card">
                                <div class="user-info d-flex align-items-center">
                                    <div class="me-3 opacity-25">
                                        <i class="fa-solid fa-user-slash fa-2x"></i>
                                    </div>
                                    <div>
                                        <h5><c:out value="${b.ten}" /></h5>
                                        <p><i class="fa-regular fa-calendar-xmark me-1"></i> Ngày chặn: <c:out value="${b.ngayChan}" /></p>
                                    </div>
                                </div>
                                <div class="actions">
                                    <form method="post" action="ChanController">
                                        <input type="hidden" name="action" value="unblock">
                                        <input type="hidden" name="id_bi_chan" value="${b.idBiChan}">
                                        <button type="submit" class="btn btn-vintage btn-unblock" onclick="return confirm('Bạn có chắc chắn muốn bỏ chặn người này?')">
                                            <i class="fa-solid fa-unlock me-1"></i> Bỏ Chặn
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center p-5 bg-white shadow-sm" style="border: 1px dashed #dee2e6;">
                    <i class="fa-solid fa-heart-circle-check fa-3x mb-3 text-muted opacity-25"></i>
                    <p class="text-muted fs-5 italic">Khu vườn của bạn không có sự ngăn cách nào.</p>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="text-center mt-5">
            <a href="HomeController" class="btn btn-vintage btn-nav me-2">
                <i class="fa-solid fa-house me-1"></i> Về Trang Chủ
            </a>
            <a href="KetBanController?action=banbe" class="btn btn-vintage btn-nav px-4" style="border-color: #b08d57; color: #b08d57;">
                <i class="fa-solid fa-users me-1"></i> Danh Sách Bạn Bè
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>