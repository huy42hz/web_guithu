package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import bo.ThuBO;
import bo.BanBeBO;
import modal.NguoiDung;
import modal.Thu;
import dao.NguoiDungDAO;

import java.util.ArrayList;


@WebServlet("/ChiTietThuController")
public class ChiTietThuController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        NguoiDung nd = (NguoiDung) session.getAttribute("nguoi_dung");

        if (nd == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect("HopThuController");
            return;
        }

        int idThu = Integer.parseInt(idParam);
        ThuBO bo = new ThuBO();
        Thu thu = bo.layThuTheoId(idThu);

        if (thu == null) {
            request.setAttribute("thongbao", "Thư không tồn tại!");
            request.getRequestDispatcher("hopthu.jsp").forward(request, response);
            return;
        }

        
        String tenNguoiGui = "Ẩn danh";
        if (!thu.isLaAnDanh()) {
            NguoiDungDAO userDao = new NguoiDungDAO();
            NguoiDung nguoiGui = userDao.getById(thu.getIdGui());
            if (nguoiGui != null) {
                tenNguoiGui = nguoiGui.getHoTen();
            }
        }

        BanBeBO banBeBO = new BanBeBO();
        ArrayList<Integer> dsFriendIds = banBeBO.layFriendIds(nd.getIdNguoiDung());
       
        request.setAttribute("thu", thu);
        request.setAttribute("tenNguoiGui", tenNguoiGui);
        request.setAttribute("dsFriendIds", dsFriendIds);

        request.getRequestDispatcher("chitietthu.jsp").forward(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}
}