package controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import bo.ThuBO;
import bo.BanBeBO; 
import modal.NguoiDung;


@WebServlet("/HopThuController")
public class HopThuController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        NguoiDung nd = (NguoiDung) session.getAttribute("nguoi_dung");

        if (nd == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }

        ThuBO bo = new ThuBO();
        request.setAttribute("dsThu", bo.layThuCuaNguoiNhan(nd.getIdNguoiDung()));

       
        BanBeBO banBeBO = new BanBeBO();
        ArrayList<Integer> dsFriendIds = banBeBO.layFriendIds(nd.getIdNguoiDung());
        request.setAttribute("dsFriendIds", dsFriendIds);

        request.getRequestDispatcher("hopthu.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}