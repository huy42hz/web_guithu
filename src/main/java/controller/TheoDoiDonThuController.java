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
import modal.NguoiDung;
import modal.DonThu;
@WebServlet("/TheoDoiDonThuController")
public class TheoDoiDonThuController extends HttpServlet {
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
        ArrayList<DonThu> dsDon = bo.layDonThuCuaUser(user.getIdNguoiDung());
        request.setAttribute("dsDon", dsDon);
        request.getRequestDispatcher("theodoithu.jsp").forward(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}