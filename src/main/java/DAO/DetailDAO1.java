/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import model.Detail1;
import model.Seat1;
import utils.DBContext;

/**
 *
 * @author ADMIN
 */
public class DetailDAO1 extends DBContext {

    public List<Detail1> getAll() {
        String sql = "WITH DistinctGenres AS (\n"
                + "    SELECT \n"
                + "        m.MovieID,\n"
                + "        STRING_AGG(g.GenreName, ', ') AS Genres\n"
                + "    FROM Movie m\n"
                + "    LEFT JOIN Movie_Genre mg ON m.MovieID = mg.MovieID\n"
                + "    LEFT JOIN Genre g ON mg.GenreID = g.GenreID\n"
                + "    GROUP BY m.MovieID\n"
                + "),\n"
                + "SeatGroups AS (\n"
                + "    SELECT \n"
                + "        r.RoomID,\n"
                + "        s.Price,\n"
                + "        STRING_AGG(s.SeatNumber, ', ') AS SeatNumbers,\n"
                + "        COUNT(s.SeatID) AS TotalSeats,\n"
                + "        COUNT(CASE WHEN s.Status = 'Booked' THEN 1 END) AS SeatsBooked\n"
                + "    FROM Seat s\n"
                + "    JOIN Room r ON s.RoomID = r.RoomID\n"
                + "    GROUP BY r.RoomID, s.Price\n"
                + ")\n"
                + "SELECT \n"
                + "    m.MovieID, \n"
                + "    m.Title, \n"
                + "    m.Duration, \n"
                + "    m.ReleaseDate, \n"
                + "    m.Poster, \n"
                + "    m.Status, \n"
                + "    m.Description, \n"
                + "    r.RoomName, \n"
                + "    r.Capacity, \n"
                + "    ISNULL(dg.Genres, 'Chưa có thể loại') AS Genres,\n"
                + "    st.StartTime,\n"
                + "    st.EndTime,\n"
                + "    sg.Price,\n"
                + "    sg.TotalSeats,\n"
                + "    sg.SeatsBooked,\n"
                + "    sg.TotalSeats - sg.SeatsBooked AS SeatsAvailable,\n"
                + "    sg.SeatNumbers\n"
                + "FROM Movie m\n"
                + "LEFT JOIN DistinctGenres dg ON m.MovieID = dg.MovieID\n"
                + "LEFT JOIN Showtime st ON st.MovieID = m.MovieID\n"
                + "LEFT JOIN Room r ON st.RoomID = r.RoomID\n"
                + "LEFT JOIN SeatGroups sg ON r.RoomID = sg.RoomID\n"
                + "WHERE (m.IsDeleted = 0 OR m.IsDeleted IS NULL)\n"  // ✅ Lọc phim đã xóa
                + "ORDER BY m.MovieID, sg.Price;";

        List<Detail1> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int movieid = rs.getInt("MovieID");
                String name = rs.getString("Title");
                String genre = rs.getString("Genres");
                String description = rs.getString("Description");
                int duration = rs.getInt("Duration");
                String poster = rs.getString("Poster");
                String roomname = rs.getString("RoomName");
                String seat = rs.getString("SeatNumbers");
                double price = rs.getDouble("Price");
                String status = rs.getString("Status");
                Timestamp starttime = rs.getTimestamp("StartTime");
                Timestamp endtime = rs.getTimestamp("EndTime");
                int capacity = rs.getInt("Capacity");
                int totalseat = rs.getInt("TotalSeats");
                int seatbooked = rs.getInt("SeatsBooked");
                int seatavailable = rs.getInt("SeatsAvailable");

                Detail1 detail = new Detail1(movieid, name, genre, description, duration,
                        poster, roomname, seat, price, status,
                        starttime, endtime, capacity, totalseat, seatbooked, seatavailable);

                list.add(detail);
            }

        } catch (Exception e) {
            System.out.println("❌ Lỗi getAll(): " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public Detail1 getDetailById(int movieId) {
        String sql = "WITH DistinctGenres AS (\n"
                + "    SELECT \n"
                + "        m.MovieID,\n"
                + "        STRING_AGG(g.GenreName, ', ') AS Genres\n"
                + "    FROM Movie m\n"
                + "    LEFT JOIN Movie_Genre mg ON m.MovieID = mg.MovieID\n"
                + "    LEFT JOIN Genre g ON mg.GenreID = g.GenreID\n"
                + "    GROUP BY m.MovieID\n"
                + "),\n"
                + "SeatGroups AS (\n"
                + "    SELECT \n"
                + "        r.RoomID,\n"
                + "        s.Price,\n"
                + "        STRING_AGG(s.SeatNumber, ', ') AS SeatNumbers,\n"
                + "        COUNT(s.SeatID) AS TotalSeats,\n"
                + "        SUM(CASE WHEN s.Status = 'Booked' THEN 1 ELSE 0 END) AS SeatsBooked\n"
                + "    FROM Seat s\n"
                + "    JOIN Room r ON s.RoomID = r.RoomID\n"
                + "    GROUP BY r.RoomID, s.Price\n"
                + ")\n"
                + "SELECT \n"
                + "    m.MovieID, \n"
                + "    m.Title, \n"
                + "    m.Duration, \n"
                + "    m.ReleaseDate, \n"
                + "    m.Poster, \n"
                + "    m.Status, \n"
                + "    m.Description, \n"
                + "    r.RoomName, \n"
                + "    r.Capacity, \n"
                + "    ISNULL(dg.Genres, 'Chưa có thể loại') AS Genres,\n"
                + "    st.StartTime,\n"
                + "    st.EndTime,\n"
                + "    sg.Price,\n"
                + "    sg.TotalSeats,\n"
                + "    sg.SeatsBooked,\n"
                + "    sg.TotalSeats - sg.SeatsBooked AS SeatsAvailable,\n"
                + "    sg.SeatNumbers\n"
                + "FROM Movie m\n"
                + "LEFT JOIN DistinctGenres dg ON m.MovieID = dg.MovieID\n"
                + "LEFT JOIN Showtime st ON st.MovieID = m.MovieID\n"
                + "LEFT JOIN Room r ON st.RoomID = r.RoomID\n"
                + "LEFT JOIN SeatGroups sg ON r.RoomID = sg.RoomID\n"
                + "WHERE m.MovieID = ? AND (m.IsDeleted = 0 OR m.IsDeleted IS NULL)\n"  // ✅ Lọc phim đã xóa
                + "ORDER BY sg.Price;";

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int id = rs.getInt("MovieID");
                String name = rs.getString("Title");
                String genre = rs.getString("Genres");
                String description = rs.getString("Description");
                int duration = rs.getInt("Duration");
                String poster = rs.getString("Poster");
                String roomname = rs.getString("RoomName");
                String seat = rs.getString("SeatNumbers");
                double price = rs.getDouble("Price");
                String status = rs.getString("Status");
                Timestamp starttime = rs.getTimestamp("StartTime");
                Timestamp endtime = rs.getTimestamp("EndTime");
                int capacity = rs.getInt("Capacity");
                int totalseat = rs.getInt("TotalSeats");
                int seatbooked = rs.getInt("SeatsBooked");
                int seatavailable = rs.getInt("SeatsAvailable");

                return new Detail1(id, name, genre, description, duration,
                        poster, roomname, seat, price, status,
                        starttime, endtime, capacity, totalseat, seatbooked, seatavailable);
            }
        } catch (Exception e) {
            System.out.println("❌ Lỗi getDetailById(): " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public String insert(String title, String[] genreIds, String description, int duration,
            int roomId, String status, String startTime, String endTime, String poster) {
        System.out.println("=== [DAO.insert()] ===");
        System.out.println("title=" + title);
        System.out.println("genreId=" + genreIds);
        System.out.println("roomId=" + roomId);
        System.out.println("startTime=" + startTime);
        System.out.println("endTime=" + endTime);

        SimpleDateFormat uiFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
        SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm");
        Timestamp startTimestamp = null;
        Timestamp endTimestamp = null;

        try {
            java.util.Date startDate = uiFormat.parse(startTime);
            java.util.Date endDate = uiFormat.parse(endTime);

            startTimestamp = new Timestamp(startDate.getTime());
            endTimestamp = new Timestamp(endDate.getTime());

            // ✅ Kiểm tra thời gian trong tương lai
            Timestamp now = new Timestamp(System.currentTimeMillis());
            if (startTimestamp.before(now)) {
                System.out.println("❌ Thời gian bắt đầu phải là tương lai!");
                return "Thời gian bắt đầu phải là tương lai!";
            }
            // Kiểm tra Duration phải > 0
            if (duration <= 0) {
                System.out.println("❌ Thời lượng phải lớn hơn 0!");
                return "Thời lượng phải lớn hơn 0!";
            }
            List<String> conflicts = getRoomConflictDetails(roomId, startTimestamp, endTimestamp, 0);
            if (!conflicts.isEmpty()) {
                // Lấy tên phòng
                String roomName = getRoomNameById(roomId);

                StringBuilder errorMsg = new StringBuilder();
                errorMsg.append("❌ TRÙNG LỊCH CHIẾU!\n\n");
                errorMsg.append("🏠 Phòng: ").append(roomName).append("\n");
                errorMsg.append("🎬 Phim mới: ").append(title).append("\n");
                errorMsg.append("⏰ Thời gian: ").append(displayFormat.format(startTimestamp))
                        .append(" - ").append(displayFormat.format(endTimestamp)).append("\n\n");
                errorMsg.append("⚠️ Trùng với các phim sau (yêu cầu cách nhau ít nhất 5 phút):\n\n");

                for (int i = 0; i < conflicts.size(); i++) {
                    errorMsg.append(i + 1).append(". ").append(conflicts.get(i)).append("\n");
                }

                errorMsg.append("\n💡 Vui lòng chọn thời gian khác hoặc phòng chiếu khác!");

                return errorMsg.toString();
            }

        } catch (java.text.ParseException e) {
            System.out.println("❌ Lỗi định dạng thời gian: " + e.getMessage());
            e.printStackTrace();
            return "❌ Lỗi định dạng thời gian: " + e.getMessage();
        }

        String insertMovieSQL = "INSERT INTO Movie (Title, Duration, ReleaseDate, Poster, Status, Description) "
                + "VALUES (?, ?, GETDATE(), ?, ?, ?)";
        String insertMovieGenreSQL = "INSERT INTO Movie_Genre (MovieID, GenreID) VALUES (?, ?)";
        String insertShowtimeSQL = "INSERT INTO Showtime (MovieID, RoomID, StartTime, EndTime) VALUES (?, ?, ?, ?)";
        try {
            conn.setAutoCommit(false);

            PreparedStatement psMovie = conn.prepareStatement(insertMovieSQL, PreparedStatement.RETURN_GENERATED_KEYS);
            psMovie.setString(1, title);
            psMovie.setInt(2, duration);
            psMovie.setString(3, poster);
            psMovie.setString(4, status);
            psMovie.setString(5, description);
            int rows = psMovie.executeUpdate();

            ResultSet rs = psMovie.getGeneratedKeys();
            int movieId = 0;
            if (rs.next()) {
                movieId = rs.getInt(1);

            }

            if (movieId == 0) {
                conn.rollback();
                System.out.println("❌ Không lấy được MovieID mới, rollback!");
                return "Không lấy được MovieID mới!";
            }

            if (genreIds != null && genreIds.length > 0) {
                PreparedStatement psGenre = conn.prepareStatement(insertMovieGenreSQL);
                for (String gid : genreIds) {
                    try {
                        int genreId = Integer.parseInt(gid);
                        psGenre.setInt(1, movieId);
                        psGenre.setInt(2, genreId);
                        psGenre.executeUpdate();
                        System.out.println("✅ Thêm thể loại " + genreId + " cho phim " + movieId);
                    } catch (NumberFormatException ex) {
                        System.out.println("⚠️ GenreID không hợp lệ: " + gid);
                    }
                }
                psGenre.close();
            }

            PreparedStatement psShowtime = conn.prepareStatement(insertShowtimeSQL);
            psShowtime.setInt(1, movieId);
            psShowtime.setInt(2, roomId);

            psShowtime.setTimestamp(3, startTimestamp);
            psShowtime.setTimestamp(4, endTimestamp);
            psShowtime.executeUpdate();
            System.out.println("✅ Thêm showtime thành công");

            conn.commit();
            System.out.println("🎉 Insert thành công toàn bộ!");
            return null;
        } catch (SQLException e) {
            System.out.println("❌ SQL Error: " + e.getMessage());
            e.printStackTrace();
            try {
                conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return "Lỗi database: " + e.getMessage();
        } finally {
            try {
                conn.setAutoCommit(true);
            } catch (SQLException e) {
                System.out.println("❌ SQL Error: " + e.getMessage());
                e.printStackTrace();
            }
        }

    }

    public String getRoomNameById(int roomId) {
        String sql = "SELECT RoomName FROM Room WHERE RoomID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, roomId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("RoomName");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return "Phòng #" + roomId;
    }

    /**
     * ✅ SOFT DELETE - Đánh dấu phim là đã xóa thay vì xóa thật
     * Ưu điểm:
     * - Giữ lại lịch sử booking/payment
     * - Có thể khôi phục
     * - An toàn hơn
     */
    public boolean deleteMovie(int movieId) {
        String sql = "UPDATE Movie SET IsDeleted = 1, Status = N'Đã xóa' WHERE MovieID = ?";
        
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movieId);
            int affected = ps.executeUpdate();
            
            if (affected > 0) {
                System.out.println("✅ Đã đánh dấu xóa phim ID: " + movieId);
                return true;
            } else {
                System.out.println("⚠️ Không tìm thấy phim ID: " + movieId);
            }
        } catch (SQLException e) {
            System.out.println("❌ Lỗi soft delete: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    /**
     * ✅ Phương thức khôi phục phim đã xóa (nếu cần)
     */
    public boolean restoreMovie(int movieId) {
        String sql = "UPDATE Movie SET IsDeleted = 0, Status = N'Đang chiếu' WHERE MovieID = ?";
        
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movieId);
            int affected = ps.executeUpdate();
            
            if (affected > 0) {
                System.out.println("✅ Đã khôi phục phim ID: " + movieId);
                return true;
            }
        } catch (SQLException e) {
            System.out.println("❌ Lỗi restore: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public String update(int movieId, String title, String[] genreIds, String description,
            int duration, int roomId, String status, String startTime, String endTime, String poster) {

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
        Timestamp startTs = null, endTs = null;
        try {
            startTs = new Timestamp(sdf.parse(startTime).getTime());
            endTs = new Timestamp(sdf.parse(endTime).getTime());

            // ✅ Kiểm tra thời gian trong tương lai
            Timestamp now = new Timestamp(System.currentTimeMillis());
            if (startTs.before(now)) {
                System.out.println("❌ Thời gian bắt đầu phải là tương lai!");
                return "Thời gian bắt đầu phải là tương lai!";
            }
            // ✅ 2. Kiểm tra EndTime sau StartTime
            if (!endTs.after(startTs)) {
                System.out.println("❌ Thời gian kết thúc phải sau thời gian bắt đầu!");
                return "Thời gian kết thúc phải sau thời gian bắt đầu!";
            }
            // ✅ Kiểm tra xung đột phòng chiếu
            List<String> conflicts = getRoomConflictDetails(roomId, startTs, endTs, movieId);
            if (!conflicts.isEmpty()) {
                StringBuilder errorMsg = new StringBuilder("Phòng chiếu bị trùng lịch với:\n");
                for (String conflict : conflicts) {
                    errorMsg.append("• ").append(conflict).append("\n");
                }
                return errorMsg.toString();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return "Lỗi: " + e.getMessage();
        }

        String sqlUpdateMovie = "UPDATE Movie SET Title=?, Duration=?, Poster=?, Status=?, Description=? WHERE MovieID=?";
        String sqlDeleteGenre = "DELETE FROM Movie_Genre WHERE MovieID=?";
        String sqlInsertGenre = "INSERT INTO Movie_Genre (MovieID, GenreID) VALUES (?, ?)";
        String sqlUpdateShowtime = "UPDATE Showtime SET RoomID=?, StartTime=?, EndTime=? WHERE MovieID=?";

        try {
            conn.setAutoCommit(false);

            // 1. Cập nhật Movie
            try (PreparedStatement ps = conn.prepareStatement(sqlUpdateMovie)) {
                ps.setString(1, title);
                ps.setInt(2, duration);
                ps.setString(3, poster);
                ps.setString(4, status);
                ps.setString(5, description);
                ps.setInt(6, movieId);
                ps.executeUpdate();
            }

            // 2. Cập nhật Genre
            try (PreparedStatement psDel = conn.prepareStatement(sqlDeleteGenre)) {
                psDel.setInt(1, movieId);
                psDel.executeUpdate();
            }
            if (genreIds != null) {
                try (PreparedStatement psIns = conn.prepareStatement(sqlInsertGenre)) {
                    for (String g : genreIds) {
                        psIns.setInt(1, movieId);
                        psIns.setInt(2, Integer.parseInt(g));
                        psIns.executeUpdate();
                    }
                }
            }

            // 3. Cập nhật Showtime
            try (PreparedStatement psShow = conn.prepareStatement(sqlUpdateShowtime)) {
                psShow.setInt(1, roomId);
                psShow.setTimestamp(2, startTs);
                psShow.setTimestamp(3, endTs);
                psShow.setInt(4, movieId);
                int affected = psShow.executeUpdate();

                // Nếu chưa có Showtime, tự động insert
                if (affected == 0) {
                    String sqlInsertShowtime = "INSERT INTO Showtime (MovieID, RoomID, StartTime, EndTime) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement psIns = conn.prepareStatement(sqlInsertShowtime)) {
                        psIns.setInt(1, movieId);
                        psIns.setInt(2, roomId);
                        psIns.setTimestamp(3, startTs);
                        psIns.setTimestamp(4, endTs);
                        psIns.executeUpdate();
                    }
                }
            }

            conn.commit();
            return null;

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                conn.rollback();
            } catch (SQLException ignored) {
            }
            return "Lỗi database: " + e.getMessage();
        } finally {
            try {
                conn.setAutoCommit(true);
            } catch (SQLException ignored) {
            }
        }
    }

    public List<Integer> getGenreIdsByMovieId(int movieId) {
        String sql = "SELECT GenreID FROM Movie_Genre WHERE MovieID = ?";
        List<Integer> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(rs.getInt("GenreID"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<String> getRoomConflictDetails(int roomId, Timestamp startTime, Timestamp endTime, int excludeMovieId) {
        String sql = "SELECT m.Title, st.StartTime, st.EndTime "
                + "FROM Showtime st "
                + "JOIN Movie m ON st.MovieID = m.MovieID "
                + "WHERE st.RoomID = ? "
                + "AND st.MovieID != ? "
                + "AND (m.IsDeleted = 0 OR m.IsDeleted IS NULL) "  // ✅ Chỉ check phim chưa xóa
                + "AND NOT ("
                + "  ? >= DATEADD(MINUTE, 5, st.EndTime) OR "
                + "  DATEADD(MINUTE, 5, ?) <= st.StartTime"
                + ")";

        List<String> conflicts = new ArrayList<>();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, roomId);
            ps.setInt(2, excludeMovieId);
            ps.setTimestamp(3, startTime);
            ps.setTimestamp(4, endTime);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String title = rs.getString("Title");
                Timestamp st = rs.getTimestamp("StartTime");
                Timestamp et = rs.getTimestamp("EndTime");

                String conflictInfo = String.format("'%s' (%s - %s)",
                        title,
                        sdf.format(st),
                        sdf.format(et)
                );
                conflicts.add(conflictInfo);
            }
        } catch (SQLException e) {
            System.out.println("❌ Lỗi kiểm tra xung đột: " + e.getMessage());
            e.printStackTrace();
        }

        return conflicts;
    }

    public boolean hasRoomConflict(int roomId, Timestamp startTime, Timestamp endTime, int excludeMovieId) {
        String sql = "SELECT COUNT(*) as ConflictCount FROM Showtime st "
                + "JOIN Movie m ON st.MovieID = m.MovieID "
                + "WHERE st.RoomID = ? "
                + "AND st.MovieID != ? "
                + "AND (m.IsDeleted = 0 OR m.IsDeleted IS NULL) "  // ✅ Chỉ check phim chưa xóa
                + "AND NOT ("
                + "  ? >= DATEADD(MINUTE, 5, st.EndTime) OR "
                + "  DATEADD(MINUTE, 5, ?) <= st.StartTime"
                + ")";

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, roomId);
            ps.setInt(2, excludeMovieId);
            ps.setTimestamp(3, startTime);
            ps.setTimestamp(4, endTime);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                int count = rs.getInt("ConflictCount");
                System.out.println("🔍 Kiểm tra xung đột phòng " + roomId + ": " + count + " xung đột");
                return count > 0;
            }
        } catch (SQLException e) {
            System.out.println("❌ Lỗi kiểm tra xung đột: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
}