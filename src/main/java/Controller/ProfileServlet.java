package Controller;

import DAO.UserDao;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/profile"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        // Giả định bạn lưu UserID là Integer trong session
        Integer userId = (Integer) session.getAttribute("userId"); 
        
        // Hoặc lấy trực tiếp User object nếu bạn lưu nguyên object:
        User currentUser = (User) session.getAttribute("user");
        
        if (currentUser == null) {
            response.sendRedirect("login");
            return;
        }

        UserDao dao = new UserDao();
        // Lấy User object bằng ID từ User object hiện tại trong session
        User u = dao.getUserById(currentUser.getId()); 
        
        // Nếu bạn lấy ID qua session.getAttribute("userId")
        // User u = dao.getUserById(userId); 
        
        
        request.setAttribute("user", u); // Đã sửa thành "user" để khớp với JSP
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Không xử lý POST trong ProfileServlet
    }
}