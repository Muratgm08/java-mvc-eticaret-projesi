package com.eticaret.dao;

import com.eticaret.model.CartItem;
import com.eticaret.model.Order;
import com.eticaret.util.DBConnection;

import java.sql.*;
import java.util.List;
import java.util.ArrayList;

public class OrderDAO {

    public boolean createOrder(Order order, List<CartItem> cartItems) {
        Connection conn = null;
        boolean isSuccess = false;

        String insertOrderSql = "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, ?)";
        String insertOrderItemSql = "INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (?, ?, ?, ?, ?)";
        String updateStockSql = "UPDATE products SET stock = stock - ? WHERE id = ?";

        try {
            conn = DBConnection.getConnection();
            // Otomatik kaydetmeyi kapatıyoruz (Transaction başlatılıyor)
            conn.setAutoCommit(false);

            // 1. orders tablosuna siparişi ekle ve oluşan ID'yi al
            PreparedStatement orderStmt = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS);
            orderStmt.setInt(1, order.getUserId());
            orderStmt.setDouble(2, order.getTotalAmount());
            orderStmt.setString(3, "Beklemede"); // İlk sipariş durumu
            orderStmt.executeUpdate();

            ResultSet rs = orderStmt.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            // 2. Sepetteki her bir ürünü order_items tablosuna ekle ve stoklarını düş
            PreparedStatement itemStmt = conn.prepareStatement(insertOrderItemSql);
            PreparedStatement stockStmt = conn.prepareStatement(updateStockSql);

            for (CartItem item : cartItems) {
                // order_items kaydı
                itemStmt.setInt(1, orderId);
                itemStmt.setInt(2, item.getProduct().getId());
                itemStmt.setInt(3, item.getQuantity());
                itemStmt.setDouble(4, item.getProduct().getPrice());
                itemStmt.setDouble(5, item.getSubtotal());
                itemStmt.executeUpdate();

                // products tablosunda stok güncellemesi
                stockStmt.setInt(1, item.getQuantity());
                stockStmt.setInt(2, item.getProduct().getId());
                stockStmt.executeUpdate();
            }

            // Tüm işlemler hatasız bittiyse veritabanına kalıcı olarak kaydet
            conn.commit();
            isSuccess = true;

        } catch (SQLException e) {
            // Hata çıkarsa hiçbir işlemi kaydetme, geri al
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
        return isSuccess;
    }
    // Kullanıcının kendi siparişlerini listeleme
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orderList = new java.util.ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setOrderDate(rs.getTimestamp("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setStatus(rs.getString("status"));
                orderList.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orderList;
    }
    // Admin için sistemdeki tüm siparişleri listeleme
    public List<Order> getAllOrders() {
        List<Order> orderList = new java.util.ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY order_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setOrderDate(rs.getTimestamp("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setStatus(rs.getString("status"));
                orderList.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orderList;
    }

    // Admin'in sipariş durumunu güncellemesi
    public boolean updateOrderStatus(int orderId, String newStatus) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, newStatus);
            pstmt.setInt(2, orderId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    // Sipariş ID'sine göre tek bir siparişi getirme
    public Order getOrderById(int id) {
        Order order = null;
        String sql = "SELECT * FROM orders WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setOrderDate(rs.getTimestamp("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setStatus(rs.getString("status"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return order;
    }

    // Belirli bir siparişin içindeki ürünleri (order_items) getirme
    public List<com.eticaret.model.OrderItem> getOrderItemsByOrderId(int orderId) {
        List<com.eticaret.model.OrderItem> itemList = new java.util.ArrayList<>();
        String sql = "SELECT * FROM order_items WHERE order_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, orderId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                com.eticaret.model.OrderItem item = new com.eticaret.model.OrderItem();
                item.setId(rs.getInt("id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setProductId(rs.getInt("product_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setUnitPrice(rs.getDouble("unit_price"));
                item.setSubtotal(rs.getDouble("subtotal"));
                itemList.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return itemList;
    }
}