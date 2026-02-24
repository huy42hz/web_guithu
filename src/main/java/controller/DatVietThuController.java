package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import bo.DonThuBO;
import modal.NguoiDung;
import modal.ChuDeThu;
import modal.MauTrangTri;

import java.util.List;

@WebServlet("/DatVietThuController")
public class DatVietThuController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DonThuBO bo = new DonThuBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("nguoi_dung");
        if (user == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }

       
        List<ChuDeThu> dsChuDe = bo.layChuDe();
        List<MauTrangTri> dsMau = bo.layMauTrangTri();
        request.setAttribute("dsChuDe", dsChuDe);
        request.setAttribute("dsMau", dsMau);

        request.getRequestDispatcher("datvietthu.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("nguoi_dung");
        if (user == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }

        String idChuDeStr = request.getParameter("id_chu_de");
        String idTrangTriStr = request.getParameter("id_trang_tri");
        if (idChuDeStr == null || idChuDeStr.trim().isEmpty() || idTrangTriStr == null || idTrangTriStr.trim().isEmpty()) {
            request.setAttribute("thongbao", " Vui lòng chọn chủ đề và mẫu trang trí!");
           
            return;
        }

        int idChuDe = 0;
        int idTrangTri = 0;
        try {
            idChuDe = Integer.parseInt(idChuDeStr.trim());
            idTrangTri = Integer.parseInt(idTrangTriStr.trim());
        } catch (NumberFormatException e) {
            request.setAttribute("thongbao", " ID chủ đề/mẫu không hợp lệ (phải là số)!");
            return;
        }

        String tenNguoiNhan = request.getParameter("ten_nguoi_nhan");
        String diaChiNhan = request.getParameter("dia_chi_nhan");
        String noiDung = request.getParameter("noi_dung");

        boolean ok = bo.datVietThuTay(user.getIdNguoiDung(), idChuDe, idTrangTri, tenNguoiNhan, diaChiNhan, noiDung);
        if (ok) {
            response.sendRedirect("TheoDoiDonThuController"); 
        } else {
            request.setAttribute("thongbao", "Đặt viết thư thất bại!");
          
        }
    }
}