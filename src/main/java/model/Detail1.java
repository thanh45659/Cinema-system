/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Timestamp;

/**
 *
 * @author ADMIN
 */
public class Detail1 {

    private int movieId;
    private String title;
    private String genre;
    private String description;
    private int duration;
    private String poster;
    private String roomname;
    private String seat;
    private double price;
    private String status;
    private Timestamp starttime;
    private Timestamp endtime;
    private int capacity;

    // 🆕 Thêm 2 thuộc tính mới:
    private int totalseat;
    private int seatsBooked;
    private int seatsAvailable;

    

    public Detail1() {
    }

    public Detail1(int movieId, String title, String genre, String description, int duration, String poster, String roomname, String seat, double price, String status, Timestamp starttime, Timestamp endtime, int capacity, int totalseat, int seatsBooked, int seatsAvailable) {
        this.movieId = movieId;
        this.title = title;
        this.genre = genre;
        this.description = description;
        this.duration = duration;
        this.poster = poster;
        this.roomname = roomname;
        this.seat = seat;
        this.price = price;
        this.status = status;
        this.starttime = starttime;
        this.endtime = endtime;
        this.capacity = capacity;
        this.totalseat = totalseat;
        this.seatsBooked = seatsBooked;
        this.seatsAvailable = seatsAvailable;
    }

    public int getMovieId() {
        return movieId;
    }

    public void setMovieId(int movieId) {
        this.movieId = movieId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getDuration() {
        return duration;
    }

    public void setDuration(int duration) {
        this.duration = duration;
    }

    public String getPoster() {
        return poster;
    }

    public void setPoster(String poster) {
        this.poster = poster;
    }

    public String getRoomname() {
        return roomname;
    }

    public void setRoomname(String roomname) {
        this.roomname = roomname;
    }

    public String getSeat() {
        return seat;
    }

    public void setSeat(String seat) {
        this.seat = seat;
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

    public Timestamp getStarttime() {
        return starttime;
    }

    public void setStarttime(Timestamp starttime) {
        this.starttime = starttime;
    }

    public Timestamp getEndtime() {
        return endtime;
    }

    public void setEndtime(Timestamp endtime) {
        this.endtime = endtime;
    }

    public int getCapacity() {
        return capacity;
    }

    public void setCapacity(int capacity) {
        this.capacity = capacity;
    }

    public int getTotalseat() {
        return totalseat;
    }

    public void setTotalseat(int totalseat) {
        this.totalseat = totalseat;
    }

    public int getSeatsBooked() {
        return seatsBooked;
    }

    public void setSeatsBooked(int seatsBooked) {
        this.seatsBooked = seatsBooked;
    }

    public int getSeatsAvailable() {
        return seatsAvailable;
    }

    public void setSeatsAvailable(int seatsAvailable) {
        this.seatsAvailable = seatsAvailable;
    }

    @Override
    public String toString() {
        return "Detail{" + "movieId=" + movieId + ", title=" + title + ", genre=" + genre + ", description=" + description + ", duration=" + duration + ", poster=" + poster + ", roomname=" + roomname + ", seat=" + seat + ", price=" + price + ", status=" + status + ", starttime=" + starttime + ", endtime=" + endtime + ", capacity=" + capacity + ", totalseat=" + totalseat + ", seatsBooked=" + seatsBooked + ", seatsAvailable=" + seatsAvailable + '}';
    }

   

    

}
