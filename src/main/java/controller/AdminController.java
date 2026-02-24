package controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import bo.DonThuBO;
import bo.NguoiDungBO;
import modal.NguoiDung;
import modal.DonThu;

@WebServlet("/AdminController")
public class AdminController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DonThuBO donThuBO = new DonThuBO();
    private NguoiDungBO nguoiDungBO = new NguoiDungBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("nguoi_dung");
        if (user == null || !"admin".equals(user.getVaiTro())) {
            response.sendRedirect("HomeController?error=unauthorized");
            return;
        }
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            request.setAttribute("mode", "add");
            request.getRequestDispatcher("quanlynguoidung.jsp").forward(request, response);
            return;
        } else if ("edit".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.trim().isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr.trim());
                    NguoiDung editUser = nguoiDungBO.getById(id);
                    if (editUser != null) {
                        request.setAttribute("mode", "edit");
                        request.setAttribute("user", editUser);
                        request.getRequestDispatcher("quanlynguoidung.jsp").forward(request, response);
                        return;
                    }
                } catch (NumberFormatException e) {
                    
                }
            }
            request.setAttribute("thongbao", "Không tìm thấy người dùng để sửa!");
        } else if ("chitietdon".equals(action)) {
            String idDonStr = request.getParameter("id");
            if (idDonStr != null && !idDonStr.trim().isEmpty()) {
                try {
                    int idDon = Integer.parseInt(idDonStr.trim());
                    DonThu donChiTiet = donThuBO.layDonThuTheoId(idDon);
                    if (donChiTiet != null) {
                        request.setAttribute("don", donChiTiet);
                        request.getRequestDispatcher("chitietdon.jsp").forward(request, response);
                        return;
                    }
                } catch (NumberFormatException e) {
                   
                }
            }
            request.setAttribute("thongbao", "Không tìm thấy đơn thư!");
        } else if ("quanlyusers".equals(action)) {
            ArrayList<NguoiDung> dsUsers = nguoiDungBO.tatCaNguoiDung();
            request.setAttribute("dsUsers", dsUsers);
            request.getRequestDispatcher("quanlynguoidung.jsp").forward(request, response);
            return;
        } else {
            
            int soUser = donThuBO.getSoLuongUser();
            int soThu = donThuBO.getSoLuongThu();
            ArrayList<DonThu> dsDonChoDuyet = donThuBO.layDonThuChoDuyet();
            int soDonCho = dsDonChoDuyet.size();
            request.setAttribute("soUser", soUser);
            request.setAttribute("soThu", soThu);
            request.setAttribute("soDonCho", soDonCho);
            request.setAttribute("dsDonChoDuyet", dsDonChoDuyet);
            request.getRequestDispatcher("admin.jsp").forward(request, response);
            return;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("nguoi_dung");
        if (user == null || !"admin".equals(user.getVaiTro())) {
            response.sendRedirect("HomeController?error=unauthorized");
            return;
        }
        String action = request.getParameter("action");
        String thongbao = null;

        
        if ("duyetDon".equals(action)) {
            String idDonStr = request.getParameter("id_don");
            if (idDonStr != null) {
                int idDon = Integer.parseInt(idDonStr);
                boolean ok = donThuBO.duyetDonThu(idDon, user.getIdNguoiDung());
                if (ok) {
                    thongbao = "Duyệt đơn thành công!";
                } else {
                    thongbao = "Duyệt đơn thất bại!";
                }
            }
            request.setAttribute("thongbao", thongbao);
            doGet(request, response); 
            return;
        }

       

        if ("themUser".equals(action)) {
            NguoiDung newUser = new NguoiDung();
            newUser.setHoTen(request.getParameter("hoTen"));
            newUser.setEmail(request.getParameter("email"));
            newUser.setMatKhau(request.getParameter("matKhau"));
            newUser.setDiaChi(request.getParameter("diaChi"));
            newUser.setVaiTro(request.getParameter("vaiTro"));
            newUser.setIdCapDo(Integer.parseInt(request.getParameter("idCapDo")));
            newUser.setDiem(Integer.parseInt(request.getParameter("diem")));
            newUser.setTrangThai(request.getParameter("trangThai"));
            boolean ok = nguoiDungBO.dangKy(newUser);
            if (ok) {
                thongbao = "Thêm người dùng thành công!";
            } else {
                thongbao = "Thêm người dùng thất bại! (Email có thể đã tồn tại)";
            }
        } else if ("suaUser".equals(action)) {
            int idUser = Integer.parseInt(request.getParameter("id_user"));
            NguoiDung updateUser = nguoiDungBO.getById(idUser);
            if (updateUser != null) {
                updateUser.setHoTen(request.getParameter("hoTen"));
                updateUser.setEmail(request.getParameter("email"));
                String newPass = request.getParameter("matKhau");
                if (!newPass.isEmpty()) {
                    updateUser.setMatKhau(newPass);
                }
                updateUser.setDiaChi(request.getParameter("diaChi"));
                updateUser.setVaiTro(request.getParameter("vaiTro"));
                updateUser.setIdCapDo(Integer.parseInt(request.getParameter("idCapDo")));
                updateUser.setDiem(Integer.parseInt(request.getParameter("diem")));
                updateUser.setTrangThai(request.getParameter("trangThai"));
                boolean ok = nguoiDungBO.capNhatThongTin(updateUser);
                if (ok) {
                    thongbao = "Cập nhật người dùng thành công!";
                } else {
                    thongbao = "Cập nhật thất bại!";
                }
            } else {
                thongbao = "Không tìm thấy người dùng!";
            }
        } else if ("xoaUser".equals(action)) {
            int idUser = Integer.parseInt(request.getParameter("id_user"));
            NguoiDung deleteUser = nguoiDungBO.getById(idUser);
            if (deleteUser != null && deleteUser.getIdNguoiDung() != user.getIdNguoiDung()) {
                boolean ok = nguoiDungBO.xoaNguoiDung(idUser);
                if (ok) {
                    thongbao = "Xóa người dùng thành công! ";
                } else {
                    thongbao = "Xóa người dùng thất bại! (Kiểm tra lỗi CSDL hoặc ràng buộc khóa ngoại)";
                }
            } else {
                thongbao = "Không thể xóa (user không tồn tại hoặc là chính bạn)!";
            }
        }

        request.setAttribute("thongbao", thongbao);
        ArrayList<NguoiDung> dsUsers = nguoiDungBO.tatCaNguoiDung(); 
        request.setAttribute("dsUsers", dsUsers);
        request.getRequestDispatcher("quanlynguoidung.jsp").forward(request, response);
    }
}