package Controller;
import DAO.UserDao;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Booking;
import model.User;

/**
 * Servlet xử lý hiển thị lịch sử booking
 */
@WebServlet(name = "BookingHistoryServlet", urlPatterns = {"/historybooking"})
public class BookingHistoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Kiểm tra session user
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            // Chưa đăng nhập, chuyển về trang login
            response.sendRedirect("login.jsp");
            return;
        }
        
        // ===== QUAN TRỌNG: Giữ lại message từ session (nếu có) =====
        String message = (String) session.getAttribute("message");
        if (message != null) {
            // Message vẫn sẽ ở trong session, JSP sẽ tự động lấy và xóa
            // Không cần làm gì thêm ở đây
        }
        
        try {
            // Khởi tạo UserDAO
            UserDao userDao = new UserDao();
            
            // Lấy lịch sử booking của user
            List<Booking> bookingHistory = userDao.getBookingHistoryByUserId(user.getId());
            
            // Set attribute để hiển thị trong JSP
            request.setAttribute("bookingHistory", bookingHistory);
            request.setAttribute("totalBookings", bookingHistory.size());
            
            // Tính tổng số tiền đã chi tiêu và thống kê trạng thái
            // CHÚ Ý: 
            // - Paid = Đã thanh toán online (chuyển khoản)
            // - Pending = Chờ thanh toán (tiền mặt tại quầy)
            // - Cancelled = Đã hủy
            double totalSpent = 0;
            int paidCount = 0;
            int pendingCount = 0;
            int cancelledCount = 0;
            
            for (Booking booking : bookingHistory) {
                String status = booking.getStatus();
                if (status != null) {
                    if ("Paid".equalsIgnoreCase(status)) {
                        totalSpent += booking.getTotalAmount();
                        paidCount++;
                    } else if ("Pending".equalsIgnoreCase(status)) {
                        pendingCount++;
                    } else if ("Cancelled".equalsIgnoreCase(status)) {
                        cancelledCount++;
                    }
                }
            }
            
            request.setAttribute("totalSpent", totalSpent);
            request.setAttribute("paidCount", paidCount);
            request.setAttribute("pendingCount", pendingCount);
            request.setAttribute("cancelledCount", cancelledCount);
            
            // Forward đến trang JSP
            request.getRequestDispatcher("historybooking.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.err.println("Error in BookingHistoryServlet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("errorMessage", "Có lỗi xảy ra khi tải lịch sử booking. Vui lòng thử lại!");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect về GET
        doGet(request, response);
    }
    
    @Override
    public String getServletInfo() {
        return "Servlet xử lý lịch sử booking của user";
    }
}