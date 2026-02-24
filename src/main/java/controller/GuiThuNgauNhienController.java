package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import bo.ThuBO;
import modal.NguoiDung;
import modal.Thu;

@WebServlet("/GuiThuNgauNhienController")
public class GuiThuNgauNhienController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoi_dung");
        if (nguoiDung == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }
        request.getRequestDispatcher("GuiThuNgauNhien.jsp").forward(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoi_dung");

        if (nguoiDung == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }

        String tieude = request.getParameter("tieude");
        String noidung = request.getParameter("noidung");
        String loai = request.getParameter("loai");
        boolean anDanh = request.getParameter("anDanh") != null;

        ThuBO bo = new ThuBO();
        Thu thu = new Thu();
        thu.setIdGui(nguoiDung.getIdNguoiDung());
        thu.setLoai(loai);
        thu.setLaAnDanh(anDanh);
        thu.setTieuDe(tieude); 
        thu.setNoiDung(noidung);
        thu.setIdTrangTri(1);
       
        thu.setTrangThai("da_gui");

       
        NguoiDung nguoiNhan = bo.guiThuNgauNhien(thu);
        if (nguoiNhan != null) {
            request.setAttribute("thongbao", " Thư đã gửi thành công!");
            request.setAttribute("nguoiNhan", nguoiNhan);
        } else {
            request.setAttribute("thongbao", "Không thể gửi thư đến người đã chặn bạn!");
        }

        request.getRequestDispatcher("GuiThuNgauNhien.jsp").forward(request, response);
    }
   
   
}