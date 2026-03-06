/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Date;
import java.util.List;

/**
 *
 * @author ADMIN
 */
public class Booking {

    private int bookingID;
    private Date bookingDate;
    private double totalAmount;
    private String status;
    private User user;
    private PaymentMethod paymentMethod;
    private List<BookingDetail> bookingDetails;

    public Booking() {
    }

    public Booking(int bookingID, Date bookingDate, double totalAmount, String status, User user, PaymentMethod paymentMethod) {
        this.bookingID = bookingID;
        this.bookingDate = bookingDate;
        this.totalAmount = totalAmount;
        this.status = status;
        this.user = user;
        this.paymentMethod = paymentMethod;
    }

    public int getBookingID() {
        return bookingID;
    }

    public void setBookingID(int bookingID) {
        this.bookingID = bookingID;
    }

    public Date getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(Date bookingDate) {
        this.bookingDate = bookingDate;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public PaymentMethod getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(PaymentMethod paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public List<BookingDetail> getBookingDetails() {
        return bookingDetails;
    }

    public void setBookingDetails(List<BookingDetail> bookingDetails) {
        this.bookingDetails = bookingDetails;
    }

    @Override
    public String toString() {
        return "Booking{" + "bookingID=" + bookingID + ", bookingDate=" + bookingDate + ", totalAmount=" + totalAmount + ", status=" + status + ", user=" + user + ", paymentMethod=" + paymentMethod + '}';
    }

}
