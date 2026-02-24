package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import bo.PhanHoiBO;
import modal.NguoiDung;
import modal.PhanHoi;

@WebServlet("/PhanHoiController")
public class PhanHoiController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        NguoiDung nd = (NguoiDung) session.getAttribute("nguoi_dung");

        if (nd == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }

        String idThuStr = request.getParameter("id_thu");
        String noiDung = request.getParameter("noi_dung");

        if (idThuStr == null || noiDung == null || noiDung.trim().isEmpty()) {
            response.sendRedirect("ChiTietThuController?id=" + idThuStr);
            return;
        }

        int idThu = Integer.parseInt(idThuStr);

        PhanHoi p = new PhanHoi();
        p.setIdThuCha(idThu);
        p.setIdGui(nd.getIdNguoiDung());
        p.setNoiDung(noiDung);

        PhanHoiBO bo = new PhanHoiBO();
        bo.themPhanHoi(p);

        response.sendRedirect("ChiTietThuController?id=" + idThu);
    }
}
