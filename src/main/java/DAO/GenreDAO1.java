package DAO;

import java.sql.*;
import java.util.*;
import model.Genre1;
import utils.DBContext;

public class GenreDAO1 extends DBContext {
    public List<Genre1> getAllGenre() {
        List<Genre1> list = new ArrayList<>();
        String sql = "SELECT * FROM Genre";
        try {
            PreparedStatement st = conn.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(new Genre1(rs.getInt("GenreID"), rs.getString("GenreName")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
