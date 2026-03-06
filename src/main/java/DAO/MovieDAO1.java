package DAO;

import java.sql.*;
import java.util.*;
import model.Movie1;
import utils.DBContext;

public class MovieDAO1 extends DBContext {
    
    public List<Movie1> getMoviesByRoom(int roomId) {
        List<Movie1> list = new ArrayList<>();
        String sql = "SELECT DISTINCT m.MovieID, m.Title, m.Description, m.Duration " +
                     "FROM Movie m " +
                     "JOIN Showtime st ON m.MovieID = st.MovieID " +
                     "WHERE st.RoomID = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, roomId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int movieId = rs.getInt("MovieID");
                String movieName = rs.getString("Title");
                String description = rs.getString("Description");
                int duration = rs.getInt("Duration");
                list.add(new Movie1(movieId, movieName, description, duration));
            }
        } catch (Exception e) {
            System.out.println("Error getMoviesByRoom: " + e.getMessage());
        }
        return list;
    }
    
    public static void main(String[] args) {
        MovieDAO1 dao = new MovieDAO1();
        List<Movie1> movies = dao.getMoviesByRoom(1);
        System.out.println("Movies in Room 1:");
        for (Movie1 m : movies) {
            System.out.println(m);
        }
    }
}