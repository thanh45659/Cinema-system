/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author ADMIN
 */
public class Seat1 {

    private int seatId;
    private int roomid;
    private String seatNumber;
    private int price;
    private String booked;

    public Seat1() {
    }

    public Seat1(int roomid, String seatNumber, int price, String booked) {
        this.roomid = roomid;
        this.seatNumber = seatNumber;
        this.price = price;
        this.booked = booked;
    }

    public Seat1(int seatId, int roomid, String seatNumber, int price, String booked) {
        this.seatId = seatId;
        this.roomid = roomid;
        this.seatNumber = seatNumber;
        this.price = price;
        this.booked = booked;
    }

    public int getSeatId() {
        return seatId;
    }

    public void setSeatId(int seatId) {
        this.seatId = seatId;
    }
    

    public int getRoomid() {
        return roomid;
    }

    public void setRoomid(int roomid) {
        this.roomid = roomid;
    }

    public String getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(String seatNumber) {
        this.seatNumber = seatNumber;
    }

    public int getPrice() {
        return price;
    }

    public void setPrice(int price) {
        this.price = price;
    }

    public String getBooked() {
        return booked;
    }

    public void setBooked(String booked) {
        this.booked = booked;
    }

    @Override
    public String toString() {
        return "Seat{" + "roomid=" + roomid + ", seatNumber=" + seatNumber + ", price=" + price + ", booked=" + booked + '}';
    }

}
