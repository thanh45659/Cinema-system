/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import model.Booking;
import model.BookingDetail;
import model.Movie;
import model.Room;
import model.Seat;
import model.Showtime;
import utils.DBContext;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import java.time.LocalDate;

/**
 *
 * @author ADMIN
 */
public class BookingDetailDAO extends DBContext {

    BookingDAO bDAO = new BookingDAO();
    private final String CREATE_BOOKINGDETAIL = "INSERT INTO [dbo].[BookingDetail] ([BookingID],[ShowtimeID],[SeatID],[Price] ,[BookingDetailStatus]) VALUES (?,?,?,?,?)";

    public boolean createBookingDetail(BookingDetail detail) {
        try {
            PreparedStatement st = conn.prepareStatement(CREATE_BOOKINGDETAIL);
            st.setInt(1, detail.getBooking().getBookingID());
            st.setInt(2, detail.getShowtime().getShowtimeId());
            st.setInt(3, detail.getSeat().getSeatID());
            st.setDouble(4, detail.getPrice());
            st.setString(5, detail.getBookingDetailStatus());
            int row = st.executeUpdate();
            if (row > 0) {
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static void main(String[] args) {
        
    
  }
}
