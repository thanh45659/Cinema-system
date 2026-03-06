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
import model.MovieManage;
import utils.DBContext;

/**
 *
 * @author ADMIN
 */
public class MovieManageDAO extends DBContext {

    public List<MovieManage> getAll() {
        String sql = "SELECT \n"
                + "    m.MovieID,\n"
                + "    m.Title,\n"
                + "    ISNULL(STRING_AGG(g.GenreName, ', '), 'Chưa có thể loại') AS Genres,\n"
                + "    m.Description,\n"
                + "    m.Duration,\n"
                + "    m.ReleaseDate,\n"
                + "    m.Poster,\n"
                + "    m.Status\n"
                + "FROM Movie m\n"
                + "LEFT JOIN Movie_Genre mg ON m.MovieID = mg.MovieID\n"
                + "LEFT JOIN Genre g ON mg.GenreID = g.GenreID\n"
                + "GROUP BY \n"
                + "    m.MovieID, \n"
                + "    m.Title, \n"
                + "    m.Description, \n"
                + "    m.Duration, \n"
                + "    m.ReleaseDate, \n"
                + "    m.Poster, \n"
                + "    m.Status\n"
                + "ORDER BY m.MovieID;";
        List<MovieManage> list = new ArrayList<>();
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
                list.add(new MovieManage(id, title, genre, description, duration, release, poster, status));
            }
        } catch (Exception e) {
            System.out.println("...");
        }
        return list;
    }

    public static void main(String[] args) {
        MovieManageDAO dao = new MovieManageDAO();
        List<MovieManage> list = dao.getAll();
        for (MovieManage c : list) {
            System.out.println(c);
        }
    }
}
