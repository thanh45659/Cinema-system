/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import java.sql.PreparedStatement;
import utils.DBContext;

/**
 *
 * @author ADMIN
 */
public class PaymentDAO extends DBContext {

    public boolean createPayment(int bookingID, int userID, int methodID,
            double amount, String transCode, String status) {
        String sql = "INSERT INTO Payment (BookingID, UserID, PaymentMethodID, Amount, TransactionCode, PaymentDate, PaymentStatus) "
                + "VALUES (?, ?, ?, ?, ?, GETDATE(), ?)";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, bookingID);
            ps.setInt(2, userID);
            ps.setInt(3, methodID);
            ps.setDouble(4, amount);
            ps.setString(5, transCode);
            ps.setString(6, status);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updatePaymentStatus(int bookingID, String status) {
        String sql = "UPDATE Payment SET PaymentStatus = ? WHERE BookingID = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, bookingID);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

}
