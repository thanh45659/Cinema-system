package DAO;

import java.sql.*;
import java.util.*;
import model.Genre;
import utils.DBContext;

public class GenreDAO_1 extends DBContext {
    public List<Genre> getAllGenre() {
        List<Genre> list = new ArrayList<>();
        String sql = "SELECT * FROM Genre";
        try {
            PreparedStatement st = conn.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(new Genre(rs.getInt("GenreID"), rs.getString("GenreName")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
