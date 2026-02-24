package controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import bo.ThuBO;
import modal.NguoiDung;
import modal.Thu;
@WebServlet("/GuiThuChoBanBeController")
public class GuiThuChoBanBeController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ThuBO bo = new ThuBO();
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung nguoiDung = (NguoiDung) session.getAttribute("nguoi_dung");
        if (nguoiDung == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }
        String idNhanStr = request.getParameter("id_nhan");
        if (idNhanStr != null && !idNhanStr.trim().isEmpty()) {
            try {
                request.setAttribute("idNhanMacDinh", Integer.parseInt(idNhanStr.trim()));
            } catch (NumberFormatException e) {
                request.setAttribute("thongbao", "ID người nhận không hợp lệ!");
            }
        }
        request.getRequestDispatcher("guithuchobanbe.jsp").forward(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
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
        String idNhanStr = request.getParameter("id_nhan");
        if (idNhanStr == null || idNhanStr.trim().isEmpty()) {
            request.setAttribute("thongbao", " ID người nhận không hợp lệ!");
            request.getRequestDispatcher("guithuchobanbe.jsp").forward(request, response);
            return;
        }
        int idNhan;
        try {
            idNhan = Integer.parseInt(idNhanStr.trim());
        } catch (NumberFormatException e) {
            request.setAttribute("thongbao", " ID người nhận không hợp lệ!");
            request.getRequestDispatcher("guithuchobanbe.jsp").forward(request, response);
            return;
        }
        Thu thu = new Thu();
        thu.setIdGui(nguoiDung.getIdNguoiDung());
        thu.setIdNhan(idNhan);
        thu.setLoai(loai);
        thu.setLaAnDanh(anDanh);
        thu.setTieuDe(tieude);
        thu.setNoiDung(noidung);
        thu.setIdTrangTri(1);
        thu.setTrangThai("da_gui");
        boolean ok = bo.guiThuChoBanBe(thu);
        if (ok) {
            request.setAttribute("thongbao", " Thư đã gửi thành công đến bạn bè!");
        } else {
            request.setAttribute("thongbao", " Không thể gửi thư đến người đã chặn bạn!");
        }
        request.getRequestDispatcher("guithuchobanbe.jsp").forward(request, response);
    }
}