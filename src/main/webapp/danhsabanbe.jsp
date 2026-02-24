<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Bạn Bè - Letters for you</title>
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

        .container { max-width: 900px; padding-top: 80px; padding-bottom: 50px; }

        .friend-card { 
            border: none;
            border-radius: 0; 
            box-shadow: 8px 8px 0px rgba(176, 141, 87, 0.1); 
            background: #ffffff;
            border-top: 3px solid #b08d57;
            padding: 20px;
            margin-bottom: 20px;
            transition: 0.3s;
        }
        .friend-card:hover { transform: translateY(-5px); box-shadow: 12px 12px 0px rgba(176, 141, 87, 0.15); }
        
        .friend-card.blocked-status { border-top: 3px solid #dee2e6; opacity: 0.8; }

        .friend-name { font-size: 1.25rem; color: #2c3e50; }
        .meta-info { font-size: 0.8rem; color: #b08d57; text-transform: uppercase; letter-spacing: 1px; }

        .btn-vintage {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.7rem;
            font-weight: 600;
            letter-spacing: 1px;
            padding: 10px 20px;
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-send { background: #2c3e50; color: white; border: none; }
        .btn-send:hover { background: #b08d57; color: white; }
        
        .btn-block-action { background: transparent; color: #dc3545; border: 1px solid #dc3545; }
        .btn-block-action:hover { background: #dc3545; color: white; }

        .badge-vintage {
            border-radius: 0;
            font-weight: 400;
            font-style: italic;
            padding: 5px 10px;
            font-family: 'Playfair Display', serif;
        }

        .nav-actions .btn { margin: 5px; }
    </style>
</head>
<body>
    <c:set var="dsFriends" value="${requestScope.dsFriends}" />
    <c:set var="currentUser" value="${sessionScope.nguoi_dung}" />
    <c:set var="currentUserId" value="${empty currentUser ? 0 : currentUser.idNguoiDung}" />
    <c:set var="thongBao" value="${requestScope.thongBao}" />

    <div class="container">
        <h2 class="text-center mb-5 mt-3">Những Người Bạn Đồng Hành</h2>

        <c:if test="${not empty thongBao}">
            <div class="alert alert-info border-0 rounded-0 shadow-sm mb-4" style="background: #f4eee1; color: #2c3e50;">
                <i class="fa-solid fa-circle-info me-2"></i> <c:out value="${thongBao}" />
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty dsFriends and fn:length(dsFriends) > 0}">
                <div class="row">
                    <c:forEach var="f" items="${dsFriends}">
                        <c:set var="blocked" value="${f.blocked}" />
                        <div class="col-md-6">
                            <div class="friend-card ${blocked ? 'blocked-status' : ''}">
                                <div class="d-flex justify-content-between align-items-start mb-3">
                                    <div>
                                        <div class="friend-name">
                                            <i class="fa-solid fa-user-tie me-2 opacity-50"></i>
                                            <c:out value="${f.tenBanBe}" />
                                        </div>
                                        <div class="meta-info mt-1">
                                            <i class="fa-regular fa-calendar-check me-1"></i> Tri kỷ từ: <c:out value="${f.ngayKetBan}" />
                                        </div>
                                    </div>
                                    <c:if test="${blocked}">
                                        <span class="badge bg-light text-danger border border-danger badge-vintage">Đang chặn</span>
                                    </c:if>
                                </div>

                                <div class="actions mt-4 pt-3 border-top border-light">
                                    <c:choose>
                                        <c:when test="${not blocked}">
                                            <div class="d-flex gap-2">
                                                <a href="GuiThuChoBanBeController?id_nhan=${f.idBanBeKhac}" class="btn btn-vintage btn-send flex-grow-1 text-center">
                                                    <i class="fa-solid fa-paper-plane me-1"></i> Gửi Thư
                                                </a>
                                                <form method="post" action="ChanController" class="m-0">
                                                    <input type="hidden" name="action" value="chan">
                                                    <input type="hidden" name="id_bi_chan" value="${f.idBanBeKhac}">
                                                    <button type="submit" class="btn btn-vintage btn-block-action" onclick="return confirm('Bạn muốn tạm dừng liên lạc với người này?')">
                                                        <i class="fa-solid fa-ban"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="text-center">
                                                <span class="text-muted small italic">Liên lạc hiện đang bị gián đoạn</span>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center p-5 bg-white shadow-sm" style="border: 1px dashed #b08d57;">
                    <i class="fa-solid fa-user-group fa-3x mb-3 text-muted opacity-25"></i>
                    <p class="text-muted fs-5">Khu vườn này hiện chỉ có mình bạn.</p>
                    <p class="text-muted small mb-4">ID của bạn: #<c:out value="${currentUserId}" /></p>
                    <a href="GuiThuNgauNhienController" class="btn btn-vintage btn-send">Gửi thư làm quen ngay</a>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="nav-actions text-center mt-5">
            <a href="HomeController" class="btn btn-vintage btn-outline-dark px-4">
                <i class="fa-solid fa-house me-1"></i> Trang Chủ
            </a>
            <a href="KetBanController?action=yeucau" class="btn btn-vintage btn-send px-4">
                <i class="fa-solid fa-envelope-open-text me-1"></i> Lời Mời Kết Bạn
            </a>
            <a href="ChanController?action=list" class="btn btn-vintage btn-block-action px-4">
                <i class="fa-solid fa-user-slash me-1"></i> Danh Sách Chặn
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>