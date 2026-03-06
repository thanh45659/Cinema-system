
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

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("userId") != null) {
            response.sendRedirect("home");
            return;
        }
        
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("user");
        String password = request.getParameter("pass");
        
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        UserDao dao = new UserDao();
        User user = dao.login(username.trim(), password);
        
        if (user == null || user.getId() == -1) {
            System.out.println("=== LOGIN FAILED ===");
            System.out.println("Username: " + username);
            
            request.setAttribute("error", "Invalid username or password!");
            request.setAttribute("username", username); 
            request.getRequestDispatcher("login.jsp").forward(request, response);
            
        } else {

            System.out.println("=== LOGIN SUCCESS ===");
            System.out.println("User ID: " + user.getId());
            System.out.println("Username: " + user.getUsername());
            System.out.println("Role: " + user.getRole());
            System.out.println("Full Name: " + user.getFullName());

            HttpSession session = request.getSession(true);
            
            session.setAttribute("user", user);                  
            session.setAttribute("userId", user.getId());          
            session.setAttribute("username", user.getUsername());   
            session.setAttribute("fullName", user.getFullName());   
            session.setAttribute("email", user.getEmail());         
            session.setAttribute("phone", user.getPhone());         
            session.setAttribute("role", user.getRole());          
            session.setAttribute("balance", user.getBalance());    
            session.setMaxInactiveInterval(30 * 60); 
            
            System.out.println("Session created successfully!");
            System.out.println("Session timeout: 30 minutes");
            response.sendRedirect("home");
        }
    }
    
    @Override
    public String getServletInfo() {
        return "Login Servlet - Handle user authentication";
    }
}