package Controller;

import DAO.UserDao;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

@WebServlet(name = "RegisterServelt", urlPatterns = {"/register"})
public class RegisterServelt extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("username").trim();
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullname").trim();
        String email = request.getParameter("email").trim();
        String phone = request.getParameter("phone").trim();

        UserDao dao = new UserDao();
        String error = null; 

        // 1. Kiểm tra các trường bắt buộc
        if (username.isEmpty() || password.isEmpty() || fullName.isEmpty() || email.isEmpty() || phone.isEmpty()) {
            error = "Please fill in all required fields.";
        } 
        
        // 2. Kiểm tra định dạng email
        else if (!email.matches("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,6}$")) {
            error = "Invalid email format.";
        }
        
        // 3. Kiểm tra độ dài mật khẩu (Tối thiểu 6 ký tự)
        else if (password.length() < 6) {
            error = "Password must be at least 6 characters long.";
        }
        
        // 4. Kiểm tra định dạng số điện thoại (Chính xác 10 chữ số)
        else if (!phone.matches("^[0-9]{10}$")) {
            error = "Phone number must be 10 digits.";
        }

        // 5. Kiểm tra trùng lặp từng trường cụ thể
        if (error == null) {
            // Kiểm tra username
            if (dao.isUsernameExists(username)) {
                error = "Username is already registered. Please choose another username.";
            }
            // Kiểm tra email
            else if (dao.isEmailExists(email)) {
                error = "Email is already registered. Please use another email.";
            }
            // Kiểm tra phone
            else if (dao.isPhoneExists(phone)) {
                error = "Phone number is already registered. Please use another phone number.";
            }
        }
        
        // 6. Nếu có lỗi, trả về form với thông báo lỗi
        if (error != null) {
            request.setAttribute("error", error);
            request.setAttribute("username", username);
            request.setAttribute("fullname", fullName);
            request.setAttribute("email", email);
            request.setAttribute("phone", phone);
            
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return; 
        }
        
        // 7. Tạo user mới và đăng ký
        User newUser = new User();
        newUser.setUsername(username);
        newUser.setPassword(password); // Password sẽ được hash trong UserDao.register()
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        newUser.setPhone(phone);
        newUser.setRole("Customer"); 

        boolean success = dao.register(newUser);

        if (success) {
            request.getSession().setAttribute("success", "Registration successful! You can now log in.");
            response.sendRedirect(request.getContextPath() + "/login");
        } else {
            request.setAttribute("error", "Registration failed due to a system error. Please try again.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}