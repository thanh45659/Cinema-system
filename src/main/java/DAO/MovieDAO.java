/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Movie;
import utils.DBContext;

/**
 *
 * @author DELL
 */
public class MovieDAO extends DBContext {

    public List<Movie> getMovie() {
        List<Movie> list = new ArrayList<>();
        String sql = "Select * from Movie";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);//câu lệnh cb câu truy vấn
            ResultSet rs = ps.executeQuery();//dạng như mình click nút execute dạng giống bên sql á
            while (rs.next()) {
                int movieId = rs.getInt("MovieID");
                String title = rs.getString("Title");
                String description = rs.getString("Description");
                int duration = rs.getInt("Duration");
                Date releaseDate = rs.getDate("ReleaseDate");
                String poster = rs.getString("Poster");
                String status = rs.getString("Status");

                Movie mo = new Movie(movieId, title, description, duration,
                        releaseDate, poster, status);
                list.add(mo);
            }

        } catch (Exception e) {
        }
        return list;
    }

    public List<Movie> searchByKeyword(String keyword) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM [dbo].[Movie] WHERE UPPER(LTRIM(RTRIM([Title]))) LIKE UPPER(?)";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int movieId = rs.getInt("MovieID");
                String title = rs.getString("Title");
                String description = rs.getString("Description");
                int duration = rs.getInt("Duration");
                Date releaseDate = rs.getDate("ReleaseDate");
                String poster = rs.getString("Poster");
                String status = rs.getString("Status");

                Movie mo1 = new Movie(movieId, title, description,
                        duration, releaseDate, poster, status);
                list.add(mo1);
            }

        } catch (Exception e) {
        }
        return list;
    }

    public static void main(String[] args) {
        MovieDAO dao = new MovieDAO();
        List<Movie> result = dao.searchByKeyword("S");
        for (Movie m : result) {
            System.out.println(m.getTitle());
        }
    }

    public Movie getMovieById(int id) {
        String sql = "SELECT * FROM Movie WHERE movieId = ?";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Movie(
                        rs.getInt("movieId"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getInt("duration"),
                        rs.getDate("releaseDate"),
                        rs.getString("poster"),
                        rs.getString("status")
                );
            }
        } catch (Exception e) {
        }
        return null;
    }

}
