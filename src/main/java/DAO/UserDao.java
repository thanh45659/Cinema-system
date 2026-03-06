package DAO;

import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import model.Booking;
import model.BookingDetail;
import model.Movie;
import model.PaymentMethod;
import model.Room;
import model.Seat;
import model.Showtime;
import model.User;
import utils.DBContext;

public class UserDao extends DBContext {

    public String hashMD5(String str) {
        try {
            MessageDigest mes = MessageDigest.getInstance("MD5");
            byte[] mesMD5 = mes.digest(str.getBytes());
            StringBuilder result = new StringBuilder();
            for (byte b : mesMD5) {
                String c = String.format("%02x", b);
                result.append(c);
            }
            return result.toString();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public User login(String user, String pass) {
        String sql = "SELECT * FROM [User] WHERE Username = ? AND Password = ?";
        User u = null;
        try (
                PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user);
            ps.setString(2, hashMD5(pass));

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    u = new User();
                    u.setId(rs.getInt("UserID"));
                    u.setUsername(rs.getString("Username"));
                    u.setFullName(rs.getString("FullName"));
                    u.setPassword(rs.getString("Password"));
                    u.setRole(rs.getString("Role"));
                    u.setEmail(rs.getString("Email"));
                    u.setPhone(rs.getString("Phone"));
                    u.setBalance(rs.getDouble("Balance"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return u;
    }

    public boolean register(User user) {
        String sql = "INSERT INTO [User] (Username, FullName, Email, [Password], Phone, Role) VALUES (?, ?, ?, ?, ?, ?)";

        try (
                PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getFullName());
            ps.setString(3, user.getEmail());
            ps.setString(4, hashMD5(user.getPassword()));
            ps.setString(5, user.getPhone());
            ps.setString(6, user.getRole());

            int rowsAffected = ps.executeUpdate();

            return rowsAffected > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public User getUserById(int id) {
        String sql = "select * from [user] where UserID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String username = rs.getString("Username");
                String fullname = rs.getString("FullName");
                String email = rs.getString("Email");
                String password = rs.getString("PassWord");
                String role = rs.getString("Role");
                String phone = rs.getString("Phone");
                Double balance = rs.getDouble("Balance");
                User u = new User(id, username, fullname, email, password, role, phone, balance);
                return u;
            }
        } catch (Exception e) {
        }
        return null;
    }

    public List<User> getAll() {
        String sql = "select * from [User]";
        List<User> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("UserID");
                String username = rs.getString("Username");
                String fullname = rs.getString("FullName");
                String email = rs.getString("Email");
                String password = rs.getString("Password");
                String role = rs.getString("Role");
                String phone = rs.getString("Phone");
                Double balance = rs.getDouble("Balance");
                list.add(new User(id, username, fullname, email, password, role, phone, balance));
            }
            return list;
        } catch (Exception e) {
        }
        return null;
    }

    /**
     * Kiểm tra username đã tồn tại chưa
     */
    public boolean isUsernameExists(String username) {
        String sql = "SELECT 1 FROM [User] WHERE Username = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Kiểm tra email đã tồn tại chưa
     */
    public boolean isEmailExists(String email) {
        String sql = "SELECT 1 FROM [User] WHERE Email = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Kiểm tra phone đã tồn tại chưa
     */
    public boolean isPhoneExists(String phone) {
        String sql = "SELECT 1 FROM [User] WHERE Phone = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Kiểm tra bất kỳ trường nào đã tồn tại (giữ lại để tương thích với code cũ)
     * @deprecated Sử dụng isUsernameExists, isEmailExists, isPhoneExists thay thế
     */
    @Deprecated
    public boolean isUserFieldExists(String username, String email, String phone) {
        String sql = "SELECT 1 FROM [User] WHERE Username = ? OR Email = ? OR Phone = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, phone);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static void main(String[] args) {
        UserDao u = new UserDao();
        System.out.println(u.addFunds(1, 1000));
    }

    public Boolean update(String fullName, String email, String hashedNewPassword, String phone, int id) {
        try {
            String sql = "UPDATE [User] SET FullName = ?, Email = ?, Phone = ?";
            if (hashedNewPassword != null && !hashedNewPassword.isEmpty()) {
                sql += ", [Password] = ?";
            }
            sql += " WHERE UserID = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            int paramIndex = 1;
            ps.setString(paramIndex++, fullName);
            ps.setString(paramIndex++, email);
            ps.setString(paramIndex++, phone);

            if (hashedNewPassword != null && !hashedNewPassword.isEmpty()) {
                ps.setString(paramIndex++, hashedNewPassword);
            }
            ps.setInt(paramIndex, id);
            int num = ps.executeUpdate();
            return num > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Booking> getBookingHistoryByUserId(int userId) {
        String sql = "SELECT b.BookingID, b.BookingDate, b.TotalAmount, b.Status, "
                + "       u.UserID, u.Username, u.FullName, u.Email, u.Phone, "
                + "       pm.PaymentMethodID, pm.MethodName, pm.Description "
                + "FROM Booking b "
                + "JOIN [User] u ON b.UserID = u.UserID "
                + "LEFT JOIN PaymentMethod pm ON b.PaymentMethodID = pm.PaymentMethodID "
                + "WHERE b.UserID = ? "
                + "ORDER BY b.BookingDate DESC";

        List<Booking> bookingList = new ArrayList<>();

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Booking booking = new Booking();
                booking.setBookingID(rs.getInt("BookingID"));

                Timestamp timestamp = rs.getTimestamp("BookingDate");
                if (timestamp != null) {
                    booking.setBookingDate(new java.sql.Date(timestamp.getTime()));
                }

                booking.setTotalAmount(rs.getDouble("TotalAmount"));
                booking.setStatus(rs.getString("Status"));

                // Set User
                User user = new User();
                user.setId(rs.getInt("UserID"));
                user.setUsername(rs.getString("Username"));
                user.setFullName(rs.getString("FullName"));
                user.setEmail(rs.getString("Email"));
                user.setPhone(rs.getString("Phone"));
                booking.setUser(user);

                // Set PaymentMethod
                int pmId = rs.getInt("PaymentMethodID");
                if (pmId > 0 && !rs.wasNull()) {
                    PaymentMethod pm = new PaymentMethod();
                    pm.setPaymentMethodID(pmId);
                    pm.setMethodName(rs.getString("MethodName"));
                    pm.setDescription(rs.getString("Description"));
                    booking.setPaymentMethod(pm);
                }

                // Lấy chi tiết booking
                List<BookingDetail> details = getBookingDetailsByBookingId(booking.getBookingID());
                booking.setBookingDetails(details);

                bookingList.add(booking);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            System.err.println("Error in getBookingHistoryByUserId: " + e.getMessage());
            e.printStackTrace();
        }

        return bookingList;
    }

    /**
     * Lấy chi tiết booking theo BookingID
     */
    public List<BookingDetail> getBookingDetailsByBookingId(int bookingId) {
        String sql = "SELECT "
                + "    bd.BookingDetailID, bd.Price, bd.BookingDetailStatus, "
                + "    s.SeatID, s.SeatNumber, s.Price AS SeatPrice, s.Status AS SeatStatus, "
                + "    st.ShowtimeID, st.StartTime, st.EndTime, st.RoomID AS ShowtimeRoomID, "
                + "    m.MovieID, m.Title, m.Duration, m.ReleaseDate, m.Poster, m.Status AS MovieStatus, m.Description, "
                + "    r.RoomID, r.RoomName, r.Capacity "
                + "FROM BookingDetail bd "
                + "JOIN Seat s ON bd.SeatID = s.SeatID "
                + "JOIN Showtime st ON bd.ShowtimeID = st.ShowtimeID "
                + "JOIN Movie m ON st.MovieID = m.MovieID "
                + "JOIN Room r ON st.RoomID = r.RoomID "
                + "WHERE bd.BookingID = ?";

        List<BookingDetail> detailList = new ArrayList<>();

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookingDetail detail = new BookingDetail();
                detail.setBookingDetailID(rs.getInt("BookingDetailID"));
                detail.setPrice(rs.getDouble("Price"));
                detail.setBookingDetailStatus(rs.getString("BookingDetailStatus"));

                // Set Room
                Room room = new Room();
                room.setRoomID(rs.getInt("RoomID"));
                room.setRoomName(rs.getString("RoomName"));
                room.setCapacity(rs.getInt("Capacity"));

                // Set Seat với Room
                Seat seat = new Seat();
                seat.setSeatID(rs.getInt("SeatID"));
                seat.setSeatNumber(rs.getString("SeatNumber"));
                seat.setPrice(rs.getDouble("SeatPrice"));
                seat.setStatus(rs.getString("SeatStatus"));
                seat.setRoom(room);
                detail.setSeat(seat);

                // Set Movie
                Movie movie = new Movie();
                movie.setMovieId(rs.getInt("MovieID"));
                movie.setTitle(rs.getString("Title"));
                movie.setDuration(rs.getInt("Duration"));
                movie.setReleaseDate(rs.getDate("ReleaseDate"));
                movie.setPoster(rs.getString("Poster"));
                movie.setStatus(rs.getString("MovieStatus"));
                movie.setDescription(rs.getString("Description"));

                // Set Showtime với Movie và RoomID
                Showtime showtime = new Showtime();
                showtime.setShowtimeId(rs.getInt("ShowtimeID"));
                showtime.setStartTime(rs.getTimestamp("StartTime"));
                showtime.setEndTime(rs.getTimestamp("EndTime"));
                showtime.setMovieId(movie);  // Set Movie object
                showtime.setRoomId(rs.getInt("ShowtimeRoomID"));  // Set RoomID integer
                detail.setShowtime(showtime);

                detailList.add(detail);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            System.err.println("Error in getBookingDetailsByBookingId: " + e.getMessage());
            e.printStackTrace();
        }

        return detailList;
    }

    /**
     * Lấy một booking theo ID (hữu ích cho việc xem chi tiết)
     */
    public Booking getBookingById(int bookingId) {
        String sql = "SELECT b.BookingID, b.BookingDate, b.TotalAmount, b.Status, "
                + "       u.UserID, u.Username, u.FullName, u.Email, u.Phone, "
                + "       pm.PaymentMethodID, pm.MethodName, pm.Description "
                + "FROM Booking b "
                + "JOIN [User] u ON b.UserID = u.UserID "
                + "LEFT JOIN PaymentMethod pm ON b.PaymentMethodID = pm.PaymentMethodID "
                + "WHERE b.BookingID = ?";

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Booking booking = new Booking();
                booking.setBookingID(rs.getInt("BookingID"));

                Timestamp timestamp = rs.getTimestamp("BookingDate");
                if (timestamp != null) {
                    booking.setBookingDate(new java.sql.Date(timestamp.getTime()));
                }

                booking.setTotalAmount(rs.getDouble("TotalAmount"));
                booking.setStatus(rs.getString("Status"));

                // Set User
                User user = new User();
                user.setId(rs.getInt("UserID"));
                user.setUsername(rs.getString("Username"));
                user.setFullName(rs.getString("FullName"));
                user.setEmail(rs.getString("Email"));
                user.setPhone(rs.getString("Phone"));
                booking.setUser(user);

                // Set PaymentMethod
                int pmId = rs.getInt("PaymentMethodID");
                if (pmId > 0 && !rs.wasNull()) {
                    PaymentMethod pm = new PaymentMethod();
                    pm.setPaymentMethodID(pmId);
                    pm.setMethodName(rs.getString("MethodName"));
                    pm.setDescription(rs.getString("Description"));
                    booking.setPaymentMethod(pm);
                }

                // Lấy chi tiết booking
                List<BookingDetail> details = getBookingDetailsByBookingId(booking.getBookingID());
                booking.setBookingDetails(details);

                rs.close();
                ps.close();
                return booking;
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            System.err.println("Error in getBookingById: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    public boolean addFunds(int userId, double amount) {
        String sql = "UPDATE [User] SET balance = balance + ? WHERE userid = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, amount);
            ps.setInt(2, userId);

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Trừ tiền từ tài khoản user (thanh toán bằng balance)
     *
     * @param userId ID của user
     * @param amount Số tiền cần trừ
     * @return true nếu thành công, false nếu thất bại hoặc balance không đủ
     */
    public boolean deductFunds(int userId, double amount) {
        String sql = "UPDATE [User] SET balance = balance - ? WHERE userid = ? AND balance >= ?";

        try ( PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, amount);
            ps.setInt(2, userId);
            ps.setDouble(3, amount);  // Đảm bảo balance đủ để trừ

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Lấy balance hiện tại của user
     *
     * @param userId ID của user
     * @return Balance của user, hoặc 0 nếu không tìm thấy
     */
    public double getUserBalance(int userId) {
        String sql = "SELECT balance FROM [User] WHERE userid = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getDouble("balance");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0.0;
    }

    /**
     * Cập nhật balance mới cho user (dùng khi admin điều chỉnh)
     *
     * @param userId ID của user
     * @param newBalance Balance mới
     * @return true nếu thành công, false nếu thất bại
     */
    public boolean updateBalance(int userId, double newBalance) {
        String sql = "UPDATE [User] SET balance = ? WHERE userid = ?";

        try (
                PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, newBalance);
            ps.setInt(2, userId);

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}