package Controller;

import DAO.BookingDAO;
import DAO.PaymentDAO;
import DAO.UserDao;
import model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "PaymentServlet", urlPatterns = {"/payment"})
public class PaymentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Kiểm tra xem có booking đang chờ thanh toán không
        HttpSession session = request.getSession();
        if (session.getAttribute("bookingID") == null) {
            response.sendRedirect("home");
            return;
        }
        request.getRequestDispatcher("payment.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer bookingIDObj = (Integer) session.getAttribute("bookingID");
        Double totalAmountObj = (Double) session.getAttribute("totalAmount");
        User user = (User) session.getAttribute("user");
        Integer paymentMethodIDObj = (Integer) session.getAttribute("paymentMethodID");

        // === VALIDATE SESSION ===
        if (bookingIDObj == null || totalAmountObj == null || user == null || paymentMethodIDObj == null) {
            request.setAttribute("error", "Phiên thanh toán không hợp lệ! Vui lòng đặt vé lại.");
            request.getRequestDispatcher("payment.jsp").forward(request, response);
            return;
        }

        int bookingID = bookingIDObj;
        double totalAmount = totalAmountObj;  // Số tiền cần thanh toán (đã trừ balance)
        int userID = user.getId();
        int paymentMethodID = paymentMethodIDObj;
        
        System.out.println("=== PAYMENT DEBUG ===");
        System.out.println("BookingID: " + bookingID);
        System.out.println("Total Amount Required: " + totalAmount);
        System.out.println("UserID: " + userID);
        System.out.println("Current Balance: " + user.getBalance());

        // === KIỂM TRA SỐ TIỀN NHẬP ===
        String amountStr = request.getParameter("amount");
        if (amountStr == null || amountStr.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập số tiền cần chuyển khoản!");
            request.getRequestDispatcher("payment.jsp").forward(request, response);
            return;
        }

        double inputAmount;
        try {
            inputAmount = Double.parseDouble(amountStr.replace(",", "").trim());
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Số tiền không hợp lệ! Vui lòng nhập số.");
            request.getRequestDispatcher("payment.jsp").forward(request, response);
            return;
        }

        System.out.println("Input Amount: " + inputAmount);

        // === VALIDATE SỐ TIỀN ===
        if (inputAmount <= 0) {
            request.setAttribute("error", "Số tiền phải lớn hơn 0!");
            request.getRequestDispatcher("payment.jsp").forward(request, response);
            return;
        }

        // Không cho phép chuyển thiếu
        if (inputAmount < totalAmount) {
            request.setAttribute("error", String.format(
                "Số tiền chuyển thiếu! Cần: %,.0f VNĐ - Đã nhập: %,.0f VNĐ", 
                totalAmount, inputAmount
            ));
            request.getRequestDispatcher("payment.jsp").forward(request, response);
            return;
        }

        // === XỬ LÝ THANH TOÁN ===
        UserDao userDAO = new UserDao();
        PaymentDAO paymentDAO = new PaymentDAO();
        BookingDAO bookingDAO = new BookingDAO();

        try {
            // Tính tiền dư (nếu có)
            double excessAmount = inputAmount - totalAmount;
            System.out.println("Excess Amount: " + excessAmount);
            
            // === CẬP NHẬT PAYMENT VÀ BOOKING TRƯỚC ===
            boolean paymentUpdated = paymentDAO.updatePaymentStatus(bookingID, "Completed");
            
            if (!paymentUpdated) {
                System.out.println("ERROR: Payment update failed!");
                request.setAttribute("error", "Lỗi ghi nhận thanh toán! Vui lòng thử lại.");
                request.getRequestDispatcher("payment.jsp").forward(request, response);
                return;
            }
            System.out.println("✓ Payment updated successfully");

            // Cập nhật Booking status
            boolean bookingUpdated = bookingDAO.UpdateBookingStatus(bookingID, "Paid");
            
            if (!bookingUpdated) {
                System.out.println("ERROR: Booking update failed!");
                request.setAttribute("error", "Lỗi xác nhận đặt vé! Vui lòng liên hệ hỗ trợ.");
                request.getRequestDispatcher("payment.jsp").forward(request, response);
                return;
            }
            System.out.println("✓ Booking updated successfully");

            // === XỬ LÝ TIỀN DƯ (NẾU CÓ) ===
            if (excessAmount > 0) {
                System.out.println("Processing excess amount: " + excessAmount);
                
                // Cộng tiền dư vào balance
                boolean balanceUpdated = userDAO.addFunds(userID, excessAmount);
                
                if (balanceUpdated) {
                    System.out.println("✓ Balance updated successfully");
                    
                    // Lấy balance mới từ database để đảm bảo chính xác
                    double newBalance = userDAO.getUserBalance(userID);
                    user.setBalance(newBalance);
                    session.setAttribute("user", user);
                    
                    System.out.println("New Balance: " + newBalance);
                } else {
                    System.out.println("WARNING: Balance update failed, but payment completed");
                    // Không fail toàn bộ giao dịch, chỉ cảnh báo
                }
            }

            // === THÀNH CÔNG - XÓA SESSION ===
            session.removeAttribute("bookingID");
            session.removeAttribute("totalAmount");
            session.removeAttribute("paymentMethodID");
            session.removeAttribute("qrCodeBase64");
            session.removeAttribute("uniqueCode");
            session.removeAttribute("movieName");

            // Tạo thông báo thành công CHI TIẾT
            String successMsg = "✅ Thanh toán thành công! Vé đã được xác nhận.";
            if (excessAmount > 0) {
                // Lấy balance mới để hiển thị
                double newBalance = user.getBalance();
                successMsg += String.format(" Tiền dư %,.0f VNĐ đã được cộng vào tài khoản. Số dư hiện tại: %,.0f VNĐ", 
                    excessAmount, newBalance);
            }
            
            session.setAttribute("success", successMsg);
            System.out.println("✓ Payment process completed successfully");
            System.out.println("=====================");
            
            response.sendRedirect("historybooking");
            
        } catch (Exception e) {
            System.out.println("ERROR: Exception in payment process");
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra trong quá trình thanh toán: " + e.getMessage());
            request.getRequestDispatcher("payment.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet xử lý thanh toán với logic balance và tiền dư";
    }
}