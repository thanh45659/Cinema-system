/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Timestamp;

/**
 *
 * @author DELL
 */
public class Showtime {

    private int showtimeId;
    private Movie movieId;
    private int RoomId;
    private Timestamp startTime;
    private Timestamp endTime;

    public Showtime() {
    }

    public Showtime(int showtimeId, Movie movieId, int RoomId, Timestamp startTime, Timestamp endTime) {
        this.showtimeId = showtimeId;
        this.movieId = movieId;
        this.RoomId = RoomId;
        this.startTime = startTime;
        this.endTime = endTime;
    }

    public int getShowtimeId() {
        return showtimeId;
    }

    public void setShowtimeId(int showtimeId) {
        this.showtimeId = showtimeId;
    }

    public Movie getMovieId() {
        return movieId;
    }

    public void setMovieId(Movie movieId) {
        this.movieId = movieId;
    }

    public int getRoomId() {
        return RoomId;
    }

    public void setRoomId(int RoomId) {
        this.RoomId = RoomId;
    }

    public Timestamp getStartTime() {
        return startTime;
    }

    public void setStartTime(Timestamp startTime) {
        this.startTime = startTime;
    }

    public Timestamp getEndTime() {
        return endTime;
    }

    public void setEndTime(Timestamp endTime) {
        this.endTime = endTime;
    }

    @Override
    public String toString() {
        return "Showtime{" + "showtimeId=" + showtimeId + ", movieId=" + movieId + ", RoomId=" + RoomId + ", startTime=" + startTime + ", endTime=" + endTime + '}';
    }

}
