/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author ADMIN
 */
public class Seat {
    private int seatID;
    private Room room;
    private String seatNumber;
    private double price;
    private String status;

    public Seat() {
    }

    public Seat(int seatID, Room room, String seatNumber, double price, String status) {
        this.seatID = seatID;
        this.room = room;
        this.seatNumber = seatNumber;
        this.price = price;
        this.status = status;
    }

    public int getSeatID() {
        return seatID;
    }

    public void setSeatID(int seatID) {
        this.seatID = seatID;
    }

    public Room getRoom() {
        return room;
    }

    public void setRoom(Room room) {
        this.room = room;
    }

    public String getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(String seatNumber) {
        this.seatNumber = seatNumber;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Seat{" + "seatID=" + seatID + ", room=" + room + ", seatNumber=" + seatNumber + ", price=" + price + ", status=" + status + '}';
    }

   
    
}

     