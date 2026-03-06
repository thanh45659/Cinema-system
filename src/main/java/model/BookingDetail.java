/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author ADMIN
 */
public class BookingDetail {
    private int bookingDetailID;
    private double price;
    private String bookingDetailStatus;
    private Booking booking;
    private Showtime showtime;
    private Seat seat;

    public BookingDetail() {
    }

    public BookingDetail(int bookingDetailID, double price, String bookingDetailStatus, Booking booking, Showtime showtime, Seat seat) {
        this.bookingDetailID = bookingDetailID;
        this.price = price;
        this.bookingDetailStatus = bookingDetailStatus;
        this.booking = booking;
        this.showtime = showtime;
        this.seat = seat;
    }

    public int getBookingDetailID() {
        return bookingDetailID;
    }

    public void setBookingDetailID(int bookingDetailID) {
        this.bookingDetailID = bookingDetailID;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getBookingDetailStatus() {
        return bookingDetailStatus;
    }

    public void setBookingDetailStatus(String bookingDetailStatus) {
        this.bookingDetailStatus = bookingDetailStatus;
    }

    public Booking getBooking() {
        return booking;
    }

    public void setBooking(Booking booking) {
        this.booking = booking;
    }

    public Showtime getShowtime() {
        return showtime;
    }

    public void setShowtime(Showtime showtime) {
        this.showtime = showtime;
    }

    public Seat getSeat() {
        return seat;
    }

    public void setSeat(Seat seat) {
        this.seat = seat;
    }

    @Override
    public String toString() {
        return "BookingDetail{" + "bookingDetailID=" + bookingDetailID + ", price=" + price + ", bookingDetailStatus=" + bookingDetailStatus + ", booking=" + booking + ", showtime=" + showtime + ", seat=" + seat + '}';
    }
    
}
