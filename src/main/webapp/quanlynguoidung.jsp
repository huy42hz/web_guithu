<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản Lý Người Dùng - Letters for You</title>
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
                <a class="nav-link px-3" href="AdminController">Quản lý đơn</a>
                <a class="nav-link active px-3 border-bottom border-warning" href="AdminController?action=quanlyusers">Quản lý Users</a>
                <a class="nav-link px-3" href="HomeController">Trang Chủ</a>
                <span class="nav-link text-warning small ms-2">Chào, ${sessionScope.nguoi_dung.hoTen}</span>
                <a class="nav-link ms-3 text-danger" href="DangXuatController"><i class="fa-solid fa-power-off"></i></a>
            </div>
        </div>
    </nav>

    <div class="container mt-5 pt-5 pb-5">
        <c:choose>
            <c:when test="${not empty mode}">
                <div class="row justify-content-center">
                    <div class="col-lg-7">
                        <div class="card p-4">
                            <div class="text-center mb-4 border-bottom pb-3">
                                <h5 class="text-uppercase letter-spacing-2">
                                    <i class="fa-solid fa-${mode == 'add' ? 'user-plus' : 'user-gear'} me-2"></i> 
                                    ${mode == 'add' ? 'Thêm Người Dùng Mới' : 'Cập Nhật Thông Tin'}
                                </h5>
                            </div>
                            
                            <c:if test="${not empty thongbao}">
                                <div class="alert alert-info border-0 rounded-0 small">${thongbao}</div>
                            </c:if>

                            <form method="post" action="AdminController">
                                <input type="hidden" name="action" value="${mode == 'add' ? 'themUser' : 'suaUser'}">
                                <c:if test="${mode == 'edit'}">
                                    <input type="hidden" name="id_user" value="${user.idNguoiDung}">
                                </c:if>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small">Họ Tên <span class="text-danger">*</span></label>
                                        <input type="text" class="form-control" name="hoTen" value="${mode == 'edit' ? user.hoTen : ''}" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small">Email <span class="text-danger">*</span></label>
                                        <input type="email" class="form-control" name="email" value="${mode == 'edit' ? user.email : ''}" required>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small">Mật Khẩu</label>
                                    <input type="password" class="form-control" name="matKhau" 
                                           placeholder="${mode == 'add' ? 'Bắt buộc' : 'Để trống nếu không đổi'}"
                                           ${mode == 'add' ? 'required' : ''}>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label small">Địa Chỉ</label>
                                    <input type="text" class="form-control" name="diaChi" value="${mode == 'edit' ? user.diaChi : ''}">
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small">Vai Trò</label>
                                        <select class="form-select" name="vaiTro" required>
                                            <option value="user" ${mode == 'add' ? 'selected' : (user.vaiTro == 'user' ? 'selected' : '')}>User</option>
                                            <option value="admin" ${mode == 'edit' && user.vaiTro == 'admin' ? 'selected' : ''}>Admin</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label small">Trạng Thái</label>
                                        <select class="form-select" name="trangThai" required>
                                            <option value="active" ${mode == 'add' ? 'selected' : (user.trangThai == 'active' ? 'selected' : '')}>Active</option>
                                            <option value="inactive" ${mode == 'edit' && user.trangThai == 'inactive' ? 'selected' : ''}>Inactive</option>
                                        </select>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-4">
                                        <label class="form-label small">Cấp Độ</label>
                                        <input type="number" class="form-control" name="idCapDo" value="${mode == 'add' ? '1' : user.idCapDo}" min="1" max="5">
                                    </div>
                                    <div class="col-md-6 mb-4">
                                        <label class="form-label small">Điểm Tích Lũy</label>
                                        <input type="number" class="form-control" name="diem" value="${mode == 'add' ? '0' : user.diem}" min="0">
                                    </div>
                                </div>

                                <div class="d-flex justify-content-between pt-3 border-top">
                                    <a href="AdminController?action=quanlyusers" class="btn btn-vintage btn-outline-dark">Quay Lại</a>
                                    <button type="submit" class="btn btn-vintage btn-add px-4">Lưu Thông Tin</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="d-flex justify-content-between align-items-center mb-5">
                    <h2 class="mb-0 text-uppercase letter-spacing-2">Danh Sách Người Dùng</h2>
                    <a href="AdminController?action=add" class="btn btn-vintage btn-add shadow-sm">
                        <i class="fa-solid fa-plus me-1"></i> Thêm User Mới
                    </a>
                </div>

                <c:if test="${not empty thongbao}">
                    <div class="alert alert-info border-0 rounded-0 small shadow-sm mb-4">${thongbao}</div>
                </c:if>

                <div class="table-responsive">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Thành Viên</th>
                                <th>Liên Hệ</th>
                                <th>Vai Trò</th>
                                <th>Điểm</th>
                                <th>Trạng Thái</th>
                                <th class="text-end">Hành Động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="user" items="${dsUsers}">
                                <tr>
                                    <td class="small text-muted">#${user.idNguoiDung}</td>
                                    <td><b class="text-dark">${user.hoTen}</b></td>
                                    <td>
                                        <div class="small">${user.email}</div>
                                        <div class="text-muted" style="font-size: 0.7rem;">${user.diaChi}</div>
                                    </td>
                                    <td><span class="badge badge-role">${user.vaiTro}</span></td>
                                    <td><span class="fw-bold text-warning">${user.diem}</span></td>
                                    <td>
                                        <span class="badge ${user.trangThai == 'active' ? 'badge-active' : 'badge-inactive'}">
                                            ${user.trangThai}
                                        </span>
                                    </td>
                                    <td class="text-end">
                                        <a href="AdminController?action=edit&id=${user.idNguoiDung}" class="btn btn-vintage btn-edit me-1">Sửa</a>
                                        <form method="post" action="AdminController" style="display: inline;" onsubmit="return confirm('Xóa người dùng này vĩnh viễn?');">
                                            <input type="hidden" name="action" value="xoaUser">
                                            <input type="hidden" name="id_user" value="${user.idNguoiDung}">
                                            <button type="submit" class="btn btn-vintage btn-delete"><i class="fa-solid fa-trash"></i></button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>