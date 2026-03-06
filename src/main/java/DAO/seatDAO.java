/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import model.Room;
import model.Seat;
import utils.DBContext;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author ADMIN
 */
public class seatDAO extends DBContext {

    private final String LIST_SEAT_BY_SHOWTIME = "SELECT s.SeatID, s.SeatNumber, s.Price, s.Status, s.RoomID\n"
            + "        FROM Seat s\n"
            + "        JOIN Showtime st ON s.RoomID = st.RoomID\n"
            + "        WHERE st.ShowtimeID = ?";
    private final String GET_ROOM_BY_ID = "SELECT * FROM Room WHERE RoomID = ?";
    private final String UPDATE_STATUS_SEAT = "UPDATE Seat SET Status = ? WHERE SeatID = ?";
    private final String LIST_ROOM = "select * from Room";

    public Room getRoomById(int RoomID) {
        try {
            PreparedStatement st = conn.prepareStatement(GET_ROOM_BY_ID);
            st.setInt(1, RoomID);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                int roomId = rs.getInt("RoomID");
                String roomName = rs.getString("RoomName");
                int capacity = rs.getInt("Capacity");
                return new Room(roomId, roomName, capacity);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // lấy cái list phòng để quả bên JSP hiển đúng tên phòng qua id
    public List<Room> getListRoom() {
        List<Room> listRoom = new ArrayList<>();
        try {
            PreparedStatement st = conn.prepareStatement(LIST_ROOM);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                int roomId = rs.getInt("RoomID");
                String roomName = rs.getString("RoomName");
                int cap = rs.getInt("Capacity");
                Room r = new Room(roomId, roomName, cap);
                listRoom.add(r);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return listRoom;
    }

    public List<Seat> getAvailableSeatsByShowtime(int showtimeId) {
        List<Seat> listSeat = new ArrayList<>();

        try {
            PreparedStatement st = conn.prepareStatement(LIST_SEAT_BY_SHOWTIME);
            st.setInt(1, showtimeId);
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                int seatID = rs.getInt("SeatID");
                String seatNumber = rs.getString("SeatNumber");
                double price = rs.getDouble("Price");
                String status = rs.getString("Status");
                int roomID = rs.getInt("RoomID");
                Room room = getRoomById(roomID);

                Seat s = new Seat(seatID, room, seatNumber, price, status);
                listSeat.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return listSeat;
    }

    public boolean bookSeat(int seatId) {
        return updateSeatStatus(seatId, "Booked");
    }

    public boolean cancelSeat(int seatId) {
        return updateSeatStatus(seatId, "Available");
    }

    public boolean updateSeatStatus(int seatId, String status) {

        try {
            PreparedStatement st = conn.prepareStatement(UPDATE_STATUS_SEAT);
            st.setString(1, status);
            st.setInt(2, seatId);
            return st.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static void main(String[] args) {
        seatDAO dao = new seatDAO();

         

    }

       // lấy ghế cho servlet gửi qua selectSeat.jsp thông qua Id
//    public List<Seat> getSeat(int RoomID) {
//        List<Seat> listSeat = new ArrayList<>();
//        try {
//            PreparedStatement st = conn.prepareStatement(LIST_SEAT_BY_ROOM);
//            st.setInt(1, RoomID);
//            ResultSet rs = st.executeQuery();
//            Room roomid = getRoomById(RoomID);
//            while (rs.next()) {
//                //int seatID, String seatNumber, String seatType, Room room
//                int seatID = rs.getInt("SeatID");
//                String seat = rs.getString("SeatNumber");
//                double price = rs.getDouble("Price");
//                String seatStatus = rs.getString("Status");
//
//                Seat s = new Seat(seatID, roomid, seat, price, seatStatus);
//                listSeat.add(s);
//            }
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return listSeat;
//    }
    public Seat getSeatByNumberAndRoom(String seatNumber, int roomId) {
        Seat seat = null;
        String sql = "SELECT * FROM Seat WHERE SeatNumber = ? AND RoomID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, seatNumber);
            ps.setInt(2, roomId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                seat = new Seat();
                seat.setSeatID(rs.getInt("SeatID"));
                seat.setSeatNumber(rs.getString("SeatNumber"));
                seat.setPrice(rs.getDouble("Price"));
                seat.setStatus(rs.getString("Status"));
                // nếu m có set Room thì lấy luôn
                Room room = getRoomById(roomId);
                seat.setRoom(room);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return seat;
    }

}
