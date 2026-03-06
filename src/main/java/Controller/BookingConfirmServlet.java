package Controller;

import DAO.BookingDAO;
import DAO.BookingDetailDAO;
import DAO.MovieDAO;
import DAO.PaymentDAO;
import DAO.ShowtimeDAO;
import DAO.UserDao;
import DAO.seatDAO;
import model.Booking;
import model.BookingDetail;
import model.Movie;
import model.Seat;
import model.Showtime;
import model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Timestamp;
import java.time.LocalDateTime;

@WebServlet(name = "BookingConfirmServlet", urlPatterns = {"/bookingconfirm"})
public class BookingConfirmServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        
        if ("confirm".equals(action)) {
            // Lấy dữ liệu từ form
            int paymentMethodID = Integer.parseInt(request.getParameter("paymentMethodID"));
            int roomid = Integer.parseInt(request.getParameter("roomID"));
            int showTimeId = Integer.parseInt(request.getParameter("showtimeId"));
            int movieId = Integer.parseInt(request.getParameter("movieId"));
            String[] selectedSeats = request.getParameterValues("selectedSeats");
            double originalTotal = Double.parseDouble(request.getParameter("total"));

            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");

            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            // Khởi tạo DAO
            BookingDAO bookingDAO = new BookingDAO();
            BookingDetailDAO bookingDetailDAO = new BookingDetailDAO();
            seatDAO seatDAO = new seatDAO();
            MovieDAO movieDAO = new MovieDAO();
            ShowtimeDAO showtimeDAO = new ShowtimeDAO();
            UserDao userDAO = new UserDao();

            // Lấy thông tin phim + showtime
            Movie movie = movieDAO.getMovieById(movieId);
            Showtime showtime = showtimeDAO.getShowtimeById(showTimeId, movieId);
            
            if (showtime == null) {
                request.setAttribute("error", "Suất chiếu không tồn tại!");
                request.getRequestDispatcher("payment.jsp").forward(request, response);
                return;
            }

            // ========== XỬ LÝ BALANCE CHO CHUYỂN KHOẢN ==========
            double currentBalance = user.getBalance();
            double amountToTransfer = originalTotal;  // Số tiền cần chuyển khoản
            double balanceUsed = 0;  // Số dư đã dùng
            
            if (paymentMethodID != 1 && currentBalance > 0) {
                // Nếu chuyển khoản và có balance
                if (currentBalance >= originalTotal) {
                    // Balance đủ để trừ hết
                    balanceUsed = originalTotal;
                    amountToTransfer = 0;
                } else {
                    // Balance không đủ, trừ hết balance
                    balanceUsed = currentBalance;
                    amountToTransfer = originalTotal - currentBalance;
                }
                
                // Trừ balance ngay lập tức
                if (balanceUsed > 0) {
                    boolean deducted = userDAO.deductFunds(user.getId(), balanceUsed);
                    if (!deducted) {
                        request.setAttribute("error", "Lỗi trừ số dư! Vui lòng thử lại.");
                        request.getRequestDispatcher("error.jsp").forward(request, response);
                        return;
                    }
                    // Cập nhật user trong session
                    user.setBalance(currentBalance - balanceUsed);
                    session.setAttribute("user", user);
                }
            }

            // ========== XÁC ĐỊNH TRẠNG THÁI DỰA VÀO PHƯƠNG THỨC THANH TOÁN ==========
            String bookingStatus;
            String paymentStatus;
            
            if (paymentMethodID == 1) {
                // TIỀN MẶT (Cash) → Ghế đã booked, chờ thanh toán tại quầy
                bookingStatus = "Pending";
                paymentStatus = "Pending";
            } else if (amountToTransfer == 0) {
                // CHUYỂN KHOẢN nhưng đã trừ hết bằng balance
                bookingStatus = "Paid";
                paymentStatus = "Completed";
            } else {
                // CHUYỂN KHOẢN nhưng còn phải chuyển thêm
                bookingStatus = "Pending";
                paymentStatus = "Pending";
            }

            // Tạo Booking với trạng thái phù hợp
            Timestamp bookingDate = Timestamp.valueOf(LocalDateTime.now());
            int bookingId = bookingDAO.createBooking(
                user.getId(), 
                bookingDate, 
                originalTotal,  // Lưu tổng tiền gốc
                bookingStatus,
                paymentMethodID
            );

            if (bookingId <= 0) {
                request.setAttribute("error", "Không thể tạo booking!");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }

            // Tạo Booking object
            Booking booking = bookingDAO.getBookingById(bookingId);

            // ========== TẠO BOOKINGDETAIL VÀ CẬP NHẬT GHẾ NGAY LẬP TỨC ==========
            for (String seatNumber : selectedSeats) {
                Seat seat = seatDAO.getSeatByNumberAndRoom(seatNumber, roomid);
                if (seat != null) {
                    BookingDetail detail = new BookingDetail();
                    detail.setBooking(booking);
                    detail.setSeat(seat);
                    detail.setShowtime(showtime);
                    detail.setPrice(seat.getPrice());
                    detail.setBookingDetailStatus("Booked");

                    if (bookingDetailDAO.createBookingDetail(detail)) {
                        // CẬP NHẬT GHẾ THÀNH BOOKED NGAY
                        seatDAO.updateSeatStatus(seat.getSeatID(), "Booked");
                    }
                }
            }

            // Tạo Payment record
            PaymentDAO paymentDAO = new PaymentDAO();
            String transCode = "BK" + bookingId + "_" + System.currentTimeMillis();

            if (!paymentDAO.createPayment(bookingId, user.getId(), paymentMethodID, originalTotal, transCode, paymentStatus)) {
                request.setAttribute("error", "Lỗi ghi nhận thanh toán!");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }

            // ========== XỬ LÝ THEO PHƯƠNG THỨC THANH TOÁN ==========
            if (paymentMethodID == 1) {
                // TIỀN MẶT → Chuyển về historybooking với thông báo INFO
                session.setAttribute("message", "Đặt vé thành công! Vui lòng thanh toán tại quầy trước giờ chiếu.");
                response.sendRedirect("historybooking");
                
            } else if (amountToTransfer == 0) {
                // ĐÃ TRỪ HẾT BẰNG BALANCE → Hoàn tất luôn với thông báo SUCCESS
                if (balanceUsed > 0) {
                    session.setAttribute("success", String.format(
                        "Đặt vé thành công! Đã sử dụng %,.0f VNĐ từ số dư tài khoản. Số dư còn lại: %,.0f VNĐ", 
                        balanceUsed, user.getBalance()
                    ));
                } else {
                    session.setAttribute("success", "Đặt vé thành công!");
                }
                response.sendRedirect("historybooking");
                
            } else {
                // CHUYỂN KHOẢN (CÒN PHẢI CHUYỂN THÊM) → Chuyển sang trang payment
                session.setAttribute("paymentMethodID", paymentMethodID);
                session.setAttribute("showtimeId", showTimeId);
                session.setAttribute("bookingID", bookingId);
                session.setAttribute("totalAmount", amountToTransfer);  // Số tiền CẦN chuyển khoản
                session.setAttribute("movieName", movie.getTitle());
                
                // BỎ THÔNG BÁO - Không hiển thị message ở trang payment.jsp
                // User sẽ thấy thông tin rõ ràng trên giao diện payment
                
                // Tạo mã unique code để đối soát
                String uniqueCode = "CINEMA" + bookingId + user.getId();
                session.setAttribute("uniqueCode", uniqueCode);

                response.sendRedirect("payment");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("home");
    }

    @Override
    public String getServletInfo() {
        return "Servlet xử lý xác nhận booking với logic balance và thanh toán đúng";
    }
}