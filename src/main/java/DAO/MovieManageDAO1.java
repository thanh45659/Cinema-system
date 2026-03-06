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
import model.MovieManage1;
import utils.DBContext;

/**
 *
 * @author ADMIN
 */
public class MovieManageDAO1 extends DBContext {

    public List<MovieManage1> getAll() {
         String sql = "SELECT m.MovieID, m.Title, m.Duration, m.ReleaseDate, m.Poster, m.Status, m.Description, "
            + "STRING_AGG(g.GenreName, ', ') AS Genres "
            + "FROM Movie m "
            + "LEFT JOIN Movie_Genre mg ON m.MovieID = mg.MovieID "
            + "LEFT JOIN Genre g ON mg.GenreID = g.GenreID "
            + "WHERE (m.IsDeleted = 0 OR m.IsDeleted IS NULL) "  // ✅ THÊM DÒNG NÀY
            + "GROUP BY m.MovieID, m.Title, m.Duration, m.ReleaseDate, m.Poster, m.Status, m.Description "
            + "ORDER BY m.MovieID";
        List<MovieManage1> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("MovieID");
                String title = rs.getString("Title");
                String genre = rs.getString("Genres");
                String description = rs.getString("Description");
                int duration = rs.getInt("Duration");
                Date release = rs.getDate("ReleaseDate");
                String poster = rs.getString("Poster");
                String status = rs.getString("Status");
                list.add(new MovieManage1(id, title, genre, description, duration, release, poster, status));
            }
        } catch (Exception e) {
            System.out.println("...");
        }
        return list;
    }

    public static void main(String[] args) {
        MovieManageDAO1 dao = new MovieManageDAO1();
        List<MovieManage1> list = dao.getAll();
        for (MovieManage1 c : list) {
            System.out.println(c);
        }
    }
}
