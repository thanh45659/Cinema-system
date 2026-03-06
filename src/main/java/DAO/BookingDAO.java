/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import model.Booking;
import model.PaymentMethod;
import model.User;
import utils.DBContext;

/**
 *
 * @author ADMIN
 */
public class BookingDAO extends DBContext {

    UserDao user = new UserDao();
    private final String CREATEBOOK = "INSERT INTO [dbo].[Booking]([UserID],[BookingDate],[TotalAmount],[PaymentMethodID],[Status]) VALUES (?,?,?,?,?)";
    private final String GET_BOOKING = "SELECT * FROM Booking WHERE bookingID = ?";
    private final String GET_ALL_BOOKING = "SELECT * FROM Booking WHERE userID = ?";
    private final String GET_PAYMENT_METHOD_BY_ID = "SELECT PaymentMethodID, MethodName, Description FROM PaymentMethod WHERE PaymentMethodID = ?";
    private final String UPDATE_BOOKING_STATUS = "UPDATE Booking SET Status = ? WHERE BookingID = ?";
    private final String UPDATE_PAYMENT_METHOD = "UPDATE Booking SET PaymentMethodID = ? WHERE BookingID = ?";
    private final String DELETE_BOOKING = "DELETE FROM Booking WHERE BookingID = ?";
    private final String GET_PAYMENTMETHOD = "SELECT * FROM [CINEMA].[dbo].[PaymentMethod] WHERE PaymentMethodID = ?";
    private final String GET_LIST_PAYMENTMETHOD = "SELECT * FROM [CINEMA].[dbo].[PaymentMethod]";

    //
    public PaymentMethod getPaymentMethodById(int paymentMethodID) {
        try {
            PreparedStatement st = conn.prepareStatement(GET_PAYMENT_METHOD_BY_ID);
            st.setInt(1, paymentMethodID);
            ResultSet rs = st.executeQuery();

            if (rs.next()) {
                int id = rs.getInt("PaymentMethodID");
                String name = rs.getString("MethodName");
                String desc = rs.getString("Description");
                return new PaymentMethod(id, name, desc);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }


    /*
   Thêm đơn đặt vé mới (khi người dùng chọn ghế và xác nhận)
     */
    public int createBooking(int userID, Timestamp BookingDate, double totalAmount, String status, int paymentMethodID) {
        int bookingID = -1;
        try {
            //Statement.RETURN_GENERATED_KEYS yêu cầu JDBC trả về khóa tự tăng.
            PreparedStatement st = conn.prepareStatement(CREATEBOOK, Statement.RETURN_GENERATED_KEYS);
            st.setInt(1, userID);
            st.setTimestamp(2, BookingDate);
            st.setDouble(3, totalAmount);
            st.setInt(4, paymentMethodID);
            st.setString(5, status);
            int row = st.executeUpdate();
            if (row > 0) {
                ResultSet rs = st.getGeneratedKeys();
                //Lấy ResultSet chứa ID mới tạo
                if (rs.next()) {
                    bookingID = rs.getInt(1);// trả về BookingID
                }
            }
        } catch (Exception e) {
        }
        return bookingID;
    }

    // Lấy thông tin chi tiết 1 đơn đặt vé (dùng trong BookingConfirm);
    public Booking getBookingById(int bookingID) {
        try {
            PreparedStatement st = conn.prepareStatement(GET_BOOKING);
            st.setInt(1, bookingID);
            ResultSet rs = st.executeQuery();

            if (rs.next()) {
                // --- Lấy dữ liệu Booking ---
                int bookingId = rs.getInt("bookingID");
                int userId = rs.getInt("userID");
                Date bookingDate = rs.getDate("bookingDate");
                double totalAmount = rs.getDouble("totalAmount");
                String status = rs.getString("status");

                User u = user.getUserById(userId);
                // --- Lấy dữ liệu PaymentMethod ---
                int paymentMethodID = rs.getInt("PaymentMethodID");
                PaymentMethod pmt = getPaymentMethodById(paymentMethodID);
                // --- Tạo đối tượng Booking ---
                //int bookingID, Date bookingDate, double totalAmount, String status, User user, PaymentMethod paymentMethod
                return new Booking(bookingId, bookingDate, totalAmount, status, u, pmt);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    //Lấy danh sách các vé mà người dùng đã đặt (xem lịch sử)
    public List<Booking> getBookingsByUserId(int userID) {
        List<Booking> list = new ArrayList<>();
        try {
            PreparedStatement st = conn.prepareStatement(GET_ALL_BOOKING);
            st.setInt(1, userID);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                int bookingId = rs.getInt("bookingID");
                Date bookingDate = rs.getDate("bookingDate");
                double totalAmount = rs.getDouble("totalAmount");
                String status = rs.getString("status");
                int paymentMethodId = rs.getInt("paymentMethodID");

                // Lấy user và phương thức thanh toán
                User u = user.getUserById(userID);
                PaymentMethod pmt = getPaymentMethodById(paymentMethodId);

                // Tạo đối tượng Booking
                Booking b = new Booking(bookingId, bookingDate, totalAmount, status, u, pmt);
                list.add(b);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    //Cập nhật trạng thái đơn (Pending → Paid / Cancelled)
    public boolean UpdateBookingStatus(int bookingID, String status) {
        try {
            PreparedStatement st = conn.prepareStatement(UPDATE_BOOKING_STATUS);
            st.setString(1, status);
            st.setInt(2, bookingID);
            int rowsUpdated = st.executeUpdate();
            return rowsUpdated > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    //Cập nhật phương thức thanh toán (VD: Momo, ZaloPay...)
    public boolean UpdatePaymentMethod(int bookingID, int paymentMethodID) {
        try {
            PreparedStatement st = conn.prepareStatement(UPDATE_PAYMENT_METHOD);
            st.setInt(1, paymentMethodID);
            st.setInt(2, bookingID);
            int rowsUpdated = st.executeUpdate();
            return rowsUpdated > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<PaymentMethod> getListPayment() {
        List<PaymentMethod> list = new ArrayList<>();
        try {
            PreparedStatement st = conn.prepareStatement(GET_LIST_PAYMENTMETHOD);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("PaymentMethodID");
                String name = rs.getString("MethodName");
                String desc = rs.getString("Description");
                list.add(new PaymentMethod(id, name, desc));
            }
        } catch (Exception e) {
        }
        return list;
    }

    //Xóa đơn (nếu bị hủy)
    public boolean deleteBooking(int bookingID) {
        try {
            PreparedStatement st = conn.prepareStatement(DELETE_BOOKING);
            st.setInt(1, bookingID);

            int rowsDeleted = st.executeUpdate();
            return rowsDeleted > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static void main(String[] args) {
        BookingDAO dao = new BookingDAO();
        Timestamp bookingDate = Timestamp.valueOf(LocalDateTime.now());
        //int userID, Date BookingDate, double totalAmount, String status, int paymentMethod
        int bookingid = dao.createBooking(6, bookingDate, 270000, "Paid", 1);
        
        System.out.println(bookingid);
    }
}
