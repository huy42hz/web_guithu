package controller;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import bo.NguoiDungBO;
import modal.NguoiDung;
@WebServlet("/DangNhapController")
public class DangNhapController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher("dangnhap.jsp");
        rd.forward(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String email = request.getParameter("email");
        String matKhau = request.getParameter("matkhau");
        if (email != null) email = email.trim();
        if (matKhau != null) matKhau = matKhau.trim();
        NguoiDungBO bo = new NguoiDungBO();
        NguoiDung nd = bo.dangNhap(email, matKhau);
        if (nd != null) {
            HttpSession session = request.getSession();
            session.setAttribute("nguoi_dung", nd);
          
            if ("admin".equals(nd.getVaiTro())) {
                RequestDispatcher adminRd = request.getRequestDispatcher("AdminController");
                adminRd.forward(request, response);
            } else {
                RequestDispatcher homeRd = request.getRequestDispatcher("HomeController");
                homeRd.forward(request, response);
            }
        } else {
            request.setAttribute("thongbao", "Sai email hoặc mật khẩu!");
            request.getRequestDispatcher("dangnhap.jsp").forward(request, response);
          
        }
    }
}