/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.util.Date;

/**
 *
 * @author ADMIN
 */
public class Payment {
    private int PaymentID;
    private Booking booking;
    private User user;
    private PaymentMethod paymentMethod;
    private double amount;
    private String transactionCode;
    private Date paymentDate;
    private String PaymentStatus;

    public Payment() {
    }

    public Payment(int PaymentID, Booking booking, User user, PaymentMethod paymentMethod, double amount, String transactionCode, Date paymentDate, String PaymentStatus) {
        this.PaymentID = PaymentID;
        this.booking = booking;
        this.user = user;
        this.paymentMethod = paymentMethod;
        this.amount = amount;
        this.transactionCode = transactionCode;
        this.paymentDate = paymentDate;
        this.PaymentStatus = PaymentStatus;
    }

    public int getPaymentID() {
        return PaymentID;
    }

    public void setPaymentID(int PaymentID) {
        this.PaymentID = PaymentID;
    }

    public Booking getBooking() {
        return booking;
    }

    public void setBooking(Booking booking) {
        this.booking = booking;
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

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getTransactionCode() {
        return transactionCode;
    }

    public void setTransactionCode(String transactionCode) {
        this.transactionCode = transactionCode;
    }

    public Date getPaymentDate() {
        return paymentDate;
    }

    public void setPaymentDate(Date paymentDate) {
        this.paymentDate = paymentDate;
    }

    public String getPaymentStatus() {
        return PaymentStatus;
    }

    public void setPaymentStatus(String PaymentStatus) {
        this.PaymentStatus = PaymentStatus;
    }

    @Override
    public String toString() {
        return "Payment{" + "PaymentID=" + PaymentID + ", booking=" + booking + ", user=" + user + ", paymentMethod=" + paymentMethod + ", amount=" + amount + ", transactionCode=" + transactionCode + ", paymentDate=" + paymentDate + ", PaymentStatus=" + PaymentStatus + '}';
    }
    
}
