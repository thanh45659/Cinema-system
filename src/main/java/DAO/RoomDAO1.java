package DAO;

import java.sql.*;
import java.util.*;
import model.Room1;
import utils.DBContext;

public class RoomDAO1 extends DBContext {
    public List<Room1> getAllRoom() {
        List<Room1> list = new ArrayList<>();
        String sql = "SELECT * FROM Room";
        try {
            PreparedStatement st = conn.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(new Room1(rs.getInt("RoomID"), rs.getString("RoomName")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
