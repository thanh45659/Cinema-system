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
import model.Admin_Users1;
import utils.DBContext;

/**
 *
 * @author ADMIN
 */
public class Admin_UsersDAO1 extends DBContext {

    public List<Admin_Users1> getAll() {
        String sql = "select * from [CINEMA].[dbo].[User]";
        List<Admin_Users1> list = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("UserID");
                String username = rs.getString("Username");
                String fullname = rs.getString("FullName");
                String email = rs.getString("Email");
                String role = rs.getString("Role");
                String phone = rs.getString("Phone");
                Date date = rs.getDate("CreatedAt");
                Double balance = rs.getDouble("Balance");
                list.add(new Admin_Users1(id, username, fullname, email, role, phone, date, balance));
            }
        } catch (Exception e) {
            System.out.println("...");
        }
        return list;
    }

    public static void main(String[] args) {
        Admin_UsersDAO1 dao = new Admin_UsersDAO1();
        List<Admin_Users1> list = dao.getAll();
        for (Admin_Users1 c : list) {
            System.out.println(c);
        }

    }
}
