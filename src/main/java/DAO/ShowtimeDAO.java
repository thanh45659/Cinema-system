/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import model.Movie;
import model.Showtime;
import utils.DBContext;

/**
 *
 * @author DELL
 */
public class ShowtimeDAO extends DBContext {

    MovieDAO mdao = new MovieDAO();

    public List<Showtime> getShowtimeByMovieId(int movieId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT * FROM Showtime WHERE MovieID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int showtimeId = rs.getInt("showtimeID");
                int RoomId = rs.getInt("RoomID");
                Timestamp startTime = rs.getTimestamp("StartTime");
                Timestamp endTime = rs.getTimestamp("EndTime");

                Movie mv = new Movie();
                mv.setMovieId(movieId);

                Showtime st = new Showtime(showtimeId, mv, RoomId, startTime, endTime);
                list.add(st);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Showtime getShowtimeById(int showtimeid, int movieId) {

        String sql = "SELECT * FROM Showtime WHERE ShowtimeID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, showtimeid);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                int showtimeId = rs.getInt("showtimeID");
                int RoomId = rs.getInt("RoomID");
                Timestamp startTime = rs.getTimestamp("StartTime");
                Timestamp endTime = rs.getTimestamp("EndTime");
                Movie m = mdao.getMovieById(movieId);
                return new Showtime(showtimeId, m, RoomId, startTime, endTime);

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
