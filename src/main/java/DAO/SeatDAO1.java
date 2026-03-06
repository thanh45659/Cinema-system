package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Seat1;
import utils.DBContext;

public class SeatDAO1 extends DBContext {

    public List<Seat1> getAll() {
        String sql = "SELECT DISTINCT\n"
                + "s.RoomID,\n"
                + "    s.SeatNumber,\n"
                + "\n"
                + "    \n"
                + "    s.Price,\n"
                + "    s.Status\n"
                + "FROM Seat s\n"
                + "JOIN Room r ON s.RoomID = r.RoomID\n"
                + "JOIN Showtime st ON r.RoomID = st.RoomID\n"
                + "WHERE st.MovieID = 2\n"
                + "\n"
                + "";
        List<Seat1> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int roomid = rs.getInt("RoomID");
                String seatnumber = rs.getString("SeatNumber");
                int price = rs.getInt("Price");
                String status = rs.getString("Status");
                list.add(new Seat1(roomid, seatnumber, price, status));
            }
        } catch (Exception e) {
            System.out.println("...");
        }
        return list;
    }

    public static void main(String[] args) {
        SeatDAO1 dao = new SeatDAO1();
        List<Seat1> list = dao.getAll();
        for (Seat1 c : list) {
            System.out.println(c);
        }
    }

    public List<Seat1> getSeatsByRoom(int roomid) {
        String sql = "SELECT RoomID, SeatNumber, Price, Status "
                + "FROM Seat WHERE RoomID = ?";
        List<Seat1> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, roomid);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int rid = rs.getInt("RoomID");
                String seatnumber = rs.getString("SeatNumber");
                int price = rs.getInt("Price");
                String status = rs.getString("Status");
                list.add(new Seat1(rid, seatnumber, price, status));
            }
        } catch (Exception e) {
            System.out.println("Error getSeatsByRoom: " + e.getMessage());
        }
        return list;
    }

    public List<Seat1> getSeatsByRoomAndMovie(int roomId, int movieId) {
        String sql = "SELECT DISTINCT s.RoomID, s.SeatNumber, s.Price, s.Status "
                + "FROM Seat s "
                + "JOIN Room r ON s.RoomID = r.RoomID "
                + "JOIN Showtime st ON r.RoomID = st.RoomID "
                + "WHERE st.MovieID = ? AND s.RoomID = ?";
        List<Seat1> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movieId);
            ps.setInt(2, roomId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int rid = rs.getInt("RoomID");
                String seatnumber = rs.getString("SeatNumber");
                int price = rs.getInt("Price");
                String status = rs.getString("Status");
                list.add(new Seat1(rid, seatnumber, price, status));
            }
        } catch (Exception e) {
            System.out.println("Error getSeatsByRoomAndMovie: " + e.getMessage());
        }
        return list;
    }

    public boolean updateSeat(int roomId, String seatNumber, int price, String status) {
        String sql = "UPDATE Seat SET Price = ?, Status = ? WHERE RoomID = ? AND SeatNumber = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, price);
            ps.setString(2, status);
            ps.setInt(3, roomId);
            ps.setString(4, seatNumber);
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (Exception e) {
            System.out.println("Error updateSeat: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

// Method lấy thông tin 1 ghế cụ thể
    public Seat1 getSeatByRoomAndNumber(int roomId, String seatNumber) {
        String sql = "SELECT RoomID, SeatNumber, Price, Status FROM Seat WHERE RoomID = ? AND SeatNumber = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, roomId);
            ps.setString(2, seatNumber);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Seat1(
                        rs.getInt("RoomID"),
                        rs.getString("SeatNumber"),
                        rs.getInt("Price"),
                        rs.getString("Status")
                );
            }
        } catch (Exception e) {
            System.out.println("Error getSeatByRoomAndNumber: " + e.getMessage());
        }
        return null;
    }

    public Seat1 getSeatById(int seatId) {
        String sql = "SELECT SeatID, RoomID, SeatNumber, Price, Status FROM Seat WHERE SeatID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, seatId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Seat1(
                        rs.getInt("RoomID"),
                        rs.getString("SeatNumber"),
                        rs.getInt("Price"),
                        rs.getString("Status")
                );
            }
        } catch (Exception e) {
            System.out.println("Error getSeatById: " + e.getMessage());
        }
        return null;
    }

// Lấy ghế theo showtime (kết hợp với BookedSeat)
    public List<Seat1> getSeatsByShowtime(int showtimeId, int roomId) {
        String sql = "SELECT s.SeatID, s.RoomID, s.SeatNumber, s.Price, s.Status, "
                + "CASE WHEN bs.BookedSeatID IS NOT NULL THEN 'Booked' "
                + "     ELSE s.Status END AS FinalStatus "
                + "FROM Seat s "
                + "LEFT JOIN BookedSeat bs ON s.SeatID = bs.SeatID AND bs.ShowtimeID = ? "
                + "WHERE s.RoomID = ? "
                + "ORDER BY s.SeatNumber";

        List<Seat1> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, showtimeId);
            ps.setInt(2, roomId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int seatId = rs.getInt("SeatID");  // LẤY SeatID
                int rid = rs.getInt("RoomID");
                String seatNumber = rs.getString("SeatNumber");
                int price = rs.getInt("Price");
                String finalStatus = rs.getString("FinalStatus");
                // Dùng constructor mới có seatId
                list.add(new Seat1(seatId, rid, seatNumber, price, finalStatus));
            }
        } catch (Exception e) {
            System.out.println("Error getSeatsByShowtime: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }
}
