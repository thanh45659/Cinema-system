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
public class Transaction {

    private int transactionID;
    private Payment payment;
    private Date transactionDate;
    private double amount;
    private String transactionStatus;
    private String transactionCode;
    private String responseMessage;

    public Transaction() {
    }

    public Transaction(int transactionID, Payment payment, Date transactionDate, double amount, String transactionStatus, String transactionCode, String responseMessage) {
        this.transactionID = transactionID;
        this.payment = payment;
        this.transactionDate = transactionDate;
        this.amount = amount;
        this.transactionStatus = transactionStatus;
        this.transactionCode = transactionCode;
        this.responseMessage = responseMessage;
    }

    public int getTransactionID() {
        return transactionID;
    }

    public void setTransactionID(int transactionID) {
        this.transactionID = transactionID;
    }

    public Payment getPayment() {
        return payment;
    }

    public void setPayment(Payment payment) {
        this.payment = payment;
    }

    public Date getTransactionDate() {
        return transactionDate;
    }

    public void setTransactionDate(Date transactionDate) {
        this.transactionDate = transactionDate;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getTransactionStatus() {
        return transactionStatus;
    }

    public void setTransactionStatus(String transactionStatus) {
        this.transactionStatus = transactionStatus;
    }

    public String getTransactionCode() {
        return transactionCode;
    }

    public void setTransactionCode(String transactionCode) {
        this.transactionCode = transactionCode;
    }

    public String getResponseMessage() {
        return responseMessage;
    }

    public void setResponseMessage(String responseMessage) {
        this.responseMessage = responseMessage;
    }

    @Override
    public String toString() {
        return "Transaction{" + "transactionID=" + transactionID + ", payment=" + payment + ", transactionDate=" + transactionDate + ", amount=" + amount + ", transactionStatus=" + transactionStatus + ", transactionCode=" + transactionCode + ", responseMessage=" + responseMessage + '}';
    }
    
}
