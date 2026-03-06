package Controller;

import DAO.UserDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

import java.io.IOException;

@WebServlet(name = "EditProfile", urlPatterns = {"/edit"})
public class EditProfile extends HttpServlet {
    
    // Giữ nguyên doGet()
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        UserDao dao = new UserDao();
        User user = dao.getUserById(currentUser.getId());

        if (user != null) {
            request.setAttribute("user", user);
        }

        request.getRequestDispatcher("editProfile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "update";
        }

        UserDao dao = new UserDao();
        User currentUser = (User) session.getAttribute("user");

        int userId;
        try {
            userId = Integer.parseInt(request.getParameter("userId"));
        } catch (NumberFormatException e) {
            session.setAttribute("error", "Invalid user ID provided.");
            response.sendRedirect("home");
            return;
        }
        
        String error = null;

        if ("update".equals(action) && currentUser.getId() == userId) {
            String fullname = request.getParameter("fullname").trim();
            String email = request.getParameter("email").trim();
            String phone = request.getParameter("phone").trim();
            String currentPassword = request.getParameter("currentPassword").trim();
            String newPassword = request.getParameter("newPassword").trim();

            
            // --- BƯỚC 1: VALIDATION CƠ BẢN ---
            
            if (fullname.isEmpty() || email.isEmpty() || phone.isEmpty()) {
                error = "Full Name, Email, and Phone fields cannot be empty.";
            } else if (!email.matches("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,6}$")) {
                error = "Invalid email format.";
            } else if (!phone.matches("^[0-9]{10}$")) {
                error = "Phone number must be 10 digits.";
            } else if (!newPassword.isEmpty() && newPassword.length() < 6) {
                error = "New Password must be at least 6 characters long.";
            }

            // --- BƯỚC 2: KIỂM TRA TRÙNG LẶP ---
            if (error == null) {
                
                // 2.1. Kiểm tra trùng lặp Email
                if (!email.equalsIgnoreCase(currentUser.getEmail())) {
                    if (dao.isUserFieldExists("", email, "")) { 
                        error = "Email is already registered by another user.";
                    }
                }

                // 2.2. Kiểm tra trùng lặp Phone
                if (error == null && !phone.equals(currentUser.getPhone())) {
                    if (dao.isUserFieldExists("", "", phone)) {
                        error = "Phone number is already registered by another user.";
                    }
                }
            }
            
            // --- BƯỚC 3: XỬ LÝ LỖI VALIDATION/TRÙNG LẶP ---
            if (error != null) {
                session.setAttribute("error", error);
                response.sendRedirect("edit");
                return;
            }
            
            // --- BƯỚC 4: LOGIC THAY ĐỔI MẬT KHẨU ---
            String hashedNewPassword = null;
            if (!newPassword.isEmpty()) {
                if (!currentPassword.isEmpty()) {
                    String hashedCurrent = dao.hashMD5(currentPassword);
                    if (hashedCurrent.equals(currentUser.getPassword())) {
                        hashedNewPassword = dao.hashMD5(newPassword);
                    } else {
                        session.setAttribute("error", "Current password is incorrect! Password was not changed.");
                        response.sendRedirect("edit");
                        return;
                    }
                } else {
                    session.setAttribute("error", "Please enter your current password to change the new password!");
                    response.sendRedirect("edit");
                    return;
                }
            }

            // --- BƯỚC 5: THỰC HIỆN CẬP NHẬT ---
            boolean success = dao.update(fullname, email, hashedNewPassword, phone, userId);
            if (success) {
                User updatedUser = dao.getUserById(userId);
                if (updatedUser != null) {
                    session.setAttribute("user", updatedUser);
                    session.setAttribute("fullname", updatedUser.getFullName());
                }
                session.setAttribute("success", "Profile updated successfully!");
                
                // ********* ĐÃ SỬA CHỖ NÀY *********
                response.sendRedirect("profile"); // Redirect sang trang profile để hiển thị thông tin mới
                
            } else {
                session.setAttribute("error", "Profile update failed!");
                response.sendRedirect("edit");
            }
        } else {
            response.sendRedirect("home");
        }
    }
}