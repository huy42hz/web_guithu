package controller;
import java.io.IOException;

import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import bo.ChanBO;
import modal.NguoiDung;
import modal.BlockedUser;

@WebServlet("/ChanController")
public class ChanController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ChanBO bo = new ChanBO();
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("nguoi_dung");
        if (user == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }
        String action = request.getParameter("action");
        if ("list".equals(action)) {
            ArrayList<BlockedUser> dsBlocked = bo.layDanhSachBiChan(user.getIdNguoiDung());
            request.setAttribute("dsBlocked", dsBlocked);
            request.getRequestDispatcher("danhsachchan.jsp").forward(request, response);
        } else {
            response.sendRedirect("HomeController");
        }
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
        String action = request.getParameter("action");
        try {
            if ("chan".equals(action)) {
                String idBiChanStr = request.getParameter("id_bi_chan");
                if (idBiChanStr == null || idBiChanStr.trim().isEmpty()) {
                    response.sendRedirect("KetBanController?action=banbe&chan=fail");
                    return;
                }
                int idBiChan = Integer.parseInt(idBiChanStr.trim());
                boolean ok = bo.chanNguoiDung(user.getIdNguoiDung(), idBiChan);
                response.sendRedirect("KetBanController?action=banbe&chan=" + (ok ? "ok" : "fail"));
            } else if ("unblock".equals(action)) {
                String idBiChanStr = request.getParameter("id_bi_chan");
                if (idBiChanStr == null || idBiChanStr.trim().isEmpty()) {
                    response.sendRedirect("ChanController?action=list&unblock=fail");
                    return;
                }
                int idBiChan = Integer.parseInt(idBiChanStr.trim());
                boolean ok = bo.boChanNguoiDung(user.getIdNguoiDung(), idBiChan);
                response.sendRedirect("ChanController?action=list&unblock=" + (ok ? "ok" : "fail"));
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("KetBanController?action=banbe&chan=fail");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("KetBanController?action=banbe&chan=fail");
        }
    }
}