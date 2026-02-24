package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import bo.ThuBO;
import modal.NguoiDung;

@WebServlet("/ReplyController")
public class ReplyController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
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

        int idThuGoc = Integer.parseInt(request.getParameter("id_thu_goc"));
        String noiDung = request.getParameter("noi_dung_reply");
        String tieuDe = request.getParameter("tieude_reply");
        boolean anDanh = request.getParameter("anDanhReply") != null;

        ThuBO bo = new ThuBO();
        boolean ok = bo.guiThuTraLoi(user.getIdNguoiDung(), idThuGoc, tieuDe, noiDung, anDanh);

        response.sendRedirect("ChiTietThuController?id=" + idThuGoc + "&reply=" + (ok ? "ok" : "fail"));
    }
}
