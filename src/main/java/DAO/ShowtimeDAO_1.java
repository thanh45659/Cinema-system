/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import utils.DBContext;

/**
 *
 * @author ADMIN
 */
    public class ShowtimeDAO_1 extends DBContext {
    
    // Lấy ShowtimeID dựa trên MovieID và RoomID
    public int getShowtimeByMovieAndRoom(int movieId, int roomId) {
        String sql = "SELECT ShowtimeID FROM Showtime WHERE MovieID = ? AND RoomID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movieId);
            ps.setInt(2, roomId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("ShowtimeID");
            }
        } catch (Exception e) {
            System.out.println("Error getShowtimeByMovieAndRoom: " + e.getMessage());
        }
        return 0; // Không tìm thấy
    }
    
    // Kiểm tra ghế có bị đặt cho showtime này không
    public boolean isSeatBooked(int showtimeId, int seatId) {
        String sql = "SELECT COUNT(*) FROM BookedSeat WHERE ShowtimeID = ? AND SeatID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, showtimeId);
            ps.setInt(2, seatId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (Exception e) {
            System.out.println("Error isSeatBooked: " + e.getMessage());
        }
        return false;
    }
    
    // Đặt ghế cho showtime
    public boolean bookSeat(int showtimeId, int seatId) {
        String sql = "INSERT INTO BookedSeat (ShowtimeID, SeatID, Status) VALUES (?, ?, 'Booked')";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, showtimeId);
            ps.setInt(2, seatId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("Error bookSeat: " + e.getMessage());
        }
        return false;
    }
    
    // Hủy đặt ghế
    public boolean cancelBookedSeat(int showtimeId, int seatId) {
        String sql = "DELETE FROM BookedSeat WHERE ShowtimeID = ? AND SeatID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, showtimeId);
            ps.setInt(2, seatId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("Error cancelBookedSeat: " + e.getMessage());
        }
        return false;
    }
}
