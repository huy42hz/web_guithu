package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import bo.NguoiDungBO;
import modal.NguoiDung;

@WebServlet("/DangKyController")
public class DangKyController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	RequestDispatcher rd = request.getRequestDispatcher("dangky.jsp");
    	rd.forward(request, response);

    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String hoten = request.getParameter("hoten");
        String email = request.getParameter("email");
        String matkhau = request.getParameter("matkhau");
        String diachi = request.getParameter("diachi");

        NguoiDung nd = new NguoiDung();
        nd.setHoTen(hoten);
        nd.setEmail(email);
        nd.setMatKhau(matkhau);
        nd.setDiaChi(diachi);
        nd.setVaiTro("user");
        nd.setIdCapDo(1);
        nd.setDiem(0);
        nd.setTrangThai("active");

        NguoiDungBO bo = new NguoiDungBO();
        boolean kq = bo.dangKy(nd);

        if (kq) {
            request.setAttribute("thongbao", "Đăng ký thành công! Hãy đăng nhập nhé.");
            request.getRequestDispatcher("dangnhap.jsp").forward(request, response);
        } else {
            request.setAttribute("thongbao", " Đăng ký thất bại! Email có thể đã tồn tại.");
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
        }
    }
}
