package com.eticaret.dao;

import com.eticaret.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDAO {

    // Verilen tablodaki toplam kayıt sayısını bulur
    public int getTotalCount(String tableName) {
        int count = 0;
        String sql = "SELECT COUNT(id) FROM " + tableName;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return count;
    }

    // Sadece "Beklemede" olan siparişleri sayar
    public int getPendingOrdersCount() {
        int count = 0;
        String sql = "SELECT COUNT(id) FROM orders WHERE status = 'Beklemede'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return count;
    }
}