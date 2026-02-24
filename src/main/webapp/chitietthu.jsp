<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="modal.Thu" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi Tiết Thư - Letters for you</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Inter:wght@300;400;600&family=Dancing+Script:wght@500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        * { font-family: 'Inter', sans-serif; }
        h4, h5, .navbar-brand { font-family: 'Playfair Display', serif; font-weight: 600; color: #2c3e50; }
        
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

        /* Hiệu ứng tờ giấy thư */
        .paper-letter {
            background: #fff;
            background-image: linear-gradient(#f1ede4 1px, transparent 1px);
            background-size: 100% 2rem;
            line-height: 2rem;
            padding: 2rem;
            padding-top: 3rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05), 0 1px 1px rgba(0,0,0,0.1);
            position: relative;
            border: 1px solid #eaddca;
            min-height: 400px;
            color: #34495e;
            font-size: 1.1rem;
            font-family: 'Playfair Display', serif;
        }
        .paper-letter::before {
            content: '';
            position: absolute;
            left: 20px; top: 0; bottom: 0;
            width: 1px;
            border-left: 1px solid #ffadad;
        }

        .card-reply {
            border: none;
            border-radius: 0;
            background: #ffffff;
            border-top: 4px solid #b08d57;
            box-shadow: 10px 10px 0px rgba(176, 141, 87, 0.1);
        }

        .form-control {
            border-radius: 0;
            border: 1px solid #eaddca;
            background-color: #fdfcf9;
        }
        .form-control:focus { box-shadow: none; border-color: #b08d57; }

        .btn-vintage {
            border-radius: 0;
            text-transform: uppercase;
            font-size: 0.75rem;
            font-weight: 600;
            letter-spacing: 1px;
            padding: 10px 20px;
        }
        .btn-send { background: #b08d57; color: white; border: none; }
        .btn-send:hover { background: #2c3e50; color: white; }

        .friend-status { 
            color: #b08d57; 
            font-style: italic; 
            font-size: 0.9rem;
            border: 1px dashed #b08d57;
            padding: 5px 15px;
        }
        
        .alert-vintage { border-radius: 0; border: none; border-left: 4px solid; }
    </style>
</head>
<body>
    
    <nav class="navbar navbar-expand-lg fixed-top shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="HomeController"><i class="fa-solid fa-feather-pointed me-2"></i> Letters for you</a>
            <div class="navbar-nav ms-auto align-items-center">
                <a class="nav-link px-3 small fw-bold" href="HopThuController">HỘP THƯ</a>
                <a class="nav-link px-3 active border-bottom border-dark small fw-bold" href="#">CHI TIẾT THƯ</a>
                <a class="nav-link px-3 text-danger small" href="DangXuatController"><i class="fa-solid fa-power-off"></i></a>
            </div>
        </div>
    </nav>
 
    <div class="container mt-5 pt-5 pb-5">
        <div class="row justify-content-center">
            <div class="col-lg-9">
                <c:set var="thu" value="${requestScope.thu}" />
                <c:set var="tenNguoiGui" value="${requestScope.tenNguoiGui}" />
                <c:set var="dsFriendIds" value="${requestScope.dsFriendIds}" />
                <c:set var="isFriend" value="false" />
                <c:if test="${not empty dsFriendIds}">
                    <c:forEach var="id" items="${dsFriendIds}">
                        <c:if test="${id == thu.idGui}">
                            <c:set var="isFriend" value="true" />
                        </c:if>
                    </c:forEach>
                </c:if>
 
                <c:set var="ketban" value="${param.ketban}" />
                <c:if test="${not empty ketban}">
                    <div class="alert alert-vintage alert-${ketban == 'ok' ? 'success' : 'danger'} alert-dismissible fade show mb-4">
                        <i class="fa-solid fa-${ketban == 'ok' ? 'check-circle' : 'exclamation-circle'} me-2"></i>
                        ${ketban == 'ok' ? 'Đã gửi lời mời kết bạn thành công!' : 'Gửi lời mời thất bại! Có thể bạn đã gửi yêu cầu trước đó.'}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <c:set var="reply" value="${param.reply}" />
                <c:if test="${not empty reply}">
                    <div class="alert alert-vintage alert-${reply == 'ok' ? 'success' : 'danger'} alert-dismissible fade show mb-4">
                        <i class="fa-solid fa-${reply == 'ok' ? 'paper-plane' : 'triangle-exclamation'} me-2"></i>
                        ${reply == 'ok' ? 'Thư trả lời đã được gửi đi.' : 'Gửi trả lời thất bại! Vui lòng thử lại.'}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
 
                <c:if test="${not empty thu}">
                    <div class="d-flex justify-content-between align-items-end mb-4 border-bottom pb-3">
                        <div>
                            <h4 class="mb-1 text-uppercase letter-spacing-1"><c:out value="${thu.tieuDe}" /></h4>
                            <p class="text-muted small mb-0">
                                <i class="fa-regular fa-calendar-alt me-1"></i> Ngày nhận: <c:out value="${thu.ngayTao}" />
                            </p>
                        </div>
                        <div class="text-end">
                            <span class="small text-muted text-uppercase d-block mb-2">Người gửi:</span>
                            <div class="d-flex align-items-center justify-content-end">
                                <span class="fw-bold text-dark me-3"><i class="fa-solid fa-at me-1 opacity-50"></i><c:out value="${tenNguoiGui}" /></span>
                                <c:if test="${not thu.laAnDanh}">
                                    <c:choose>
                                        <c:when test="${not isFriend}">
                                            <form method="post" action="KetBanController" class="m-0">
                                                <input type="hidden" name="action" value="guiyeucau">
                                                <input type="hidden" name="id_nhan" value="${thu.idGui}">
                                                <input type="hidden" name="id_thu" value="${thu.idThu}">
                                                <button type="submit" class="btn btn-vintage btn-send py-1 px-3" style="font-size: 0.65rem;">
                                                    <i class="fa-solid fa-user-plus me-1"></i> Kết Bạn
                                                </button>
                                            </form>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="friend-status small"><i class="fa-solid fa-check-double me-1"></i> Bạn bè</span>
                                        </c:otherwise>
                                    </c:choose>
                                </c:if>
                            </div>
                        </div>
                    </div>

                    <div class="paper-letter mb-5">
                        <c:out value="${thu.noiDung}" escapeXml="false" />
                    </div>
 
                    <div class="card card-reply p-4 p-md-5">
                        <h5 class="mb-4 text-uppercase border-bottom pb-3">
                            <i class="fa-solid fa-reply-all me-2 opacity-50"></i> 
                            ${isFriend ? 'Hồi âm cho tri kỷ' : 'Gửi lời phản hồi'}
                        </h5>
                        <form method="post" action="ReplyController">
                            <input type="hidden" name="id_thu_goc" value="${thu.idThu}">
                            <div class="mb-4">
                                <label class="form-label small fw-bold">Tiêu đề hồi âm</label>
                                <input type="text" name="tieude_reply" class="form-control" value="RE: ${thu.tieuDe}" required>
                            </div>
                            <div class="mb-4">
                                <label class="form-label small fw-bold">Nội dung trả lời</label>
                                <textarea name="noi_dung_reply" class="form-control" rows="5" placeholder="Viết những lời bạn muốn nhắn nhủ..." required></textarea>
                            </div>
                            <div class="d-flex justify-content-between align-items-center">
                                <div class="form-check">
                                    <input type="checkbox" name="anDanhReply" class="form-check-input" id="checkAnDanh">
                                    <label class="form-check-label small italic text-muted" for="checkAnDanh">Gửi thư ẩn danh</label>
                                </div>
                                <button type="submit" class="btn btn-vintage btn-send px-5 shadow-sm">
                                    <i class="fa-solid fa-paper-plane me-2"></i> Gửi Hồi Âm
                                </button>
                            </div>
                        </form>
                    </div>
                </c:if>

                <c:if test="${empty thu}">
                    <div class="text-center py-5">
                        <i class="fa-solid fa-envelope-circle-check fa-4x text-muted opacity-25 mb-4"></i>
                        <h4 class="text-muted italic">Bức thư này dường như đã thất lạc...</h4>
                        <a href="HopThuController" class="btn btn-vintage btn-outline-dark mt-3">
                            <i class="fa-solid fa-arrow-left me-2"></i> Quay Lại Hộp Thư
                        </a>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
 
    <footer class="text-center pb-5">
        <a href="HopThuController" class="text-decoration-none text-muted small">
            <i class="fa-solid fa-chevron-left me-1"></i> Quay lại danh sách thư
        </a>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>