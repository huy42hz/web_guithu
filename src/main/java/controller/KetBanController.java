package controller;
import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import bo.BanBeBO;
import modal.NguoiDung;
import modal.YeuCauBanBe;
import modal.FriendWithStatus;

@WebServlet("/KetBanController")
public class KetBanController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BanBeBO bo = new BanBeBO();
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("nguoi_dung");
        if (user == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }
        String action = request.getParameter("action");
        if ("yeucau".equals(action)) {
            ArrayList<YeuCauBanBe> dsYeuCau = bo.layYeuCauCuaToi(user.getIdNguoiDung());
            request.setAttribute("dsYeuCau", dsYeuCau);
            request.getRequestDispatcher("yeucaubanbe.jsp").forward(request, response);
        } else if ("banbe".equals(action)) {
            ArrayList<FriendWithStatus> dsFriends = bo.layBanBeCuaToi(user.getIdNguoiDung());
            request.setAttribute("dsFriends", dsFriends);
            String chanParam = request.getParameter("chan");
            if ("ok".equals(chanParam)) {
                request.setAttribute("thongBao", "Đã chặn thành công! Danh sách đã cập nhật.");
            } else if ("fail".equals(chanParam)) {
                request.setAttribute("thongBao", "Chặn thất bại!");
            }
            request.getRequestDispatcher("danhsabanbe.jsp").forward(request, response);
        } else {
            response.sendRedirect("HopThuController");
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
        if ("guiyeucau".equals(action)) {
            int idNguoiNhan = Integer.parseInt(request.getParameter("id_nhan"));
            boolean ok = bo.guiYeuCau(user.getIdNguoiDung(), idNguoiNhan);
            String idThu = request.getParameter("id_thu");
            if (idThu != null) {
                response.sendRedirect("ChiTietThuController?id=" + idThu + "&ketban=" + (ok ? "ok" : "fail"));
            } else {
                response.sendRedirect("HopThuController?ketban=" + (ok ? "ok" : "fail"));
            }
        } else if ("chapnhan".equals(action)) {
            int idYeuCau = Integer.parseInt(request.getParameter("id_yeu_cau"));
            boolean ok = bo.chapNhanYeuCau(idYeuCau);
            if (ok) {
                response.sendRedirect("KetBanController?action=banbe&refresh=true");
            } else {
                response.sendRedirect("KetBanController?action=yeucau");
            }
        } else if ("choi".equals(action)) {
            int idYeuCau = Integer.parseInt(request.getParameter("id_yeu_cau"));
            bo.choiYeuCau(idYeuCau);
            response.sendRedirect("KetBanController?action=yeucau");
        }
    }
}