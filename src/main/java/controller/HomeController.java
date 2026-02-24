package controller;

import java.io.IOException;
import java.util.List;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ThuDAO;
import bo.NguoiDungBO;  // THÊM: Import để reload user từ DB
import modal.NguoiDung;
import modal.Thu;

/**
 * Servlet implementation class HomeController
 */
@WebServlet("/HomeController")
public class HomeController extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public HomeController() {
        super();
        // TODO Auto-generated constructor stub
    }

    /**
     * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung sessionUser = (NguoiDung) session.getAttribute("nguoi_dung");
        if (sessionUser == null) {
            response.sendRedirect("dangnhap.jsp");
            return;
        }

        NguoiDungBO nguoiDungBO = new NguoiDungBO();
        NguoiDung nguoiDung = nguoiDungBO.getById(sessionUser.getIdNguoiDung());  
        if (nguoiDung == null) {
            session.invalidate();  
            response.sendRedirect("dangnhap.jsp");
            return;
        }
     
        session.setAttribute("nguoi_dung", nguoiDung);

        ThuDAO thuDAO = new ThuDAO();
        List<Thu> allThu = thuDAO.getAllThu();
        int soThuNhan = 0;
      
        for (Thu t : allThu) {
            if (t.getIdNhan() != null && t.getIdNhan() == nguoiDung.getIdNguoiDung()) soThuNhan++;
           
        }

        String danhHieu = "Người Truyền Cảm Xúc";
       

        String[] quotes = {
            "“Yêu là khi hạnh phúc của người khác quan trọng hơn hạnh phúc của chính mình.” — H. Jackson Brown",
            "“Thư là cách trái tim nói chuyện khi lời nói không đủ.”",
            "“Đôi khi, một lá thư có thể thay đổi cả một cuộc đời.”",
            "“Cảm xúc là ngôn ngữ của tâm hồn.”",
            "“Nếu bạn muốn được yêu, hãy bắt đầu bằng việc yêu người khác.” — Seneca"
        };
        String quote = quotes[new Random().nextInt(quotes.length)];

        request.setAttribute("nguoiDung", nguoiDung);  
        request.setAttribute("soThuNhan", soThuNhan);
        request.setAttribute("danhHieu", danhHieu);
        request.setAttribute("quote", quote); 

        request.getRequestDispatcher("trangchu.jsp").forward(request, response);
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // TODO Auto-generated method stub
        doGet(request, response);
    }
}