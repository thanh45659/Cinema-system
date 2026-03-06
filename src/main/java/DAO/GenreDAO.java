/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Genre;
import model.Movie;
import utils.DBContext;

/**
 *
 * @author DELL
 */
public class GenreDAO extends DBContext {

    public List<Genre> getGenre() {
        List<Genre> list = new ArrayList<>();
        String sql = "Select * from Genre";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int genreId = rs.getInt("GenreID");
                String genreName = rs.getString("GenreName");

                Genre ge = new Genre(genreId, genreName);
                list.add(ge);
            }
        } catch (Exception e) {
        }
        return list;
    }

    public List<Movie> getMoviesByGenreName(String genreName) {
        List<Movie> list = new ArrayList<>();
        String sql = " SELECT m.MovieID, m.Title, m.Description, m.Duration, m.ReleaseDate, m.Poster, m.Status\n"
                + "            FROM Movie m\n"
                + "            JOIN Movie_Genre mg ON m.MovieID = mg.MovieID\n"
                + "            JOIN Genre g ON g.GenreID = mg.GenreID\n"
                + "            WHERE g.GenreName LIKE ?\n"
                + "            ORDER BY m.Title";

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + genreName + "%"); // ví dụ: "Action", "Horror", "Drama"
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Movie mo = new Movie(
                        rs.getInt("MovieID"),
                        rs.getString("Title"),
                        rs.getString("Description"),
                        rs.getInt("Duration"),
                        rs.getDate("ReleaseDate"),
                        rs.getString("Poster"),
                        rs.getString("Status")
                );
                list.add(mo);
            }
        } catch (Exception e) {
        }
        return list;
    }
}
