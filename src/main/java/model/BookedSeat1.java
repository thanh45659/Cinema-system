/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Date;

/**
 *
 * @author ADMIN
 */
public class BookedSeat1 {
     private int bookedSeatId;
    private int showtimeId;
    private int seatId;
    private Integer bookingDetailId;  // Có thể null
    private String status;
    private Date bookedDate;

    public BookedSeat1() {
    }

    public BookedSeat1(int bookedSeatId, int showtimeId, int seatId, 
                      Integer bookingDetailId, String status, Date bookedDate) {
        this.bookedSeatId = bookedSeatId;
        this.showtimeId = showtimeId;
        this.seatId = seatId;
        this.bookingDetailId = bookingDetailId;
        this.status = status;
        this.bookedDate = bookedDate;
    }

    // Getters and Setters
    public int getBookedSeatId() {
        return bookedSeatId;
    }

    public void setBookedSeatId(int bookedSeatId) {
        this.bookedSeatId = bookedSeatId;
    }

    public int getShowtimeId() {
        return showtimeId;
    }

    public void setShowtimeId(int showtimeId) {
        this.showtimeId = showtimeId;
    }

    public int getSeatId() {
        return seatId;
    }

    public void setSeatId(int seatId) {
        this.seatId = seatId;
    }

    public Integer getBookingDetailId() {
        return bookingDetailId;
    }

    public void setBookingDetailId(Integer bookingDetailId) {
        this.bookingDetailId = bookingDetailId;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Date getBookedDate() {
        return bookedDate;
    }

    public void setBookedDate(Date bookedDate) {
        this.bookedDate = bookedDate;
    }

    @Override
    public String toString() {
        return "BookedSeat{" +
                "bookedSeatId=" + bookedSeatId +
                ", showtimeId=" + showtimeId +
                ", seatId=" + seatId +
                ", status='" + status + '\'' +
                '}';
    }
}
