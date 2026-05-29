package com.eticaret.controller;

import com.eticaret.dao.OrderDAO;
import com.eticaret.model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminOrderServlet", urlPatterns = {"/admin/orders"})
public class AdminOrderServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        if ("detail".equals(action)) {
            int orderId = Integer.parseInt(request.getParameter("id"));
            Order order = orderDAO.getOrderById(orderId);
            List<com.eticaret.model.OrderItem> orderItems = orderDAO.getOrderItemsByOrderId(orderId);

            // Tabloda ürün ve kullanıcı isimlerini eşleştirmek için diğer DAO'ları da kullanıyoruz
            com.eticaret.dao.ProductDAO productDAO = new com.eticaret.dao.ProductDAO();
            com.eticaret.dao.UserDAO userDAO = new com.eticaret.dao.UserDAO();

            request.setAttribute("order", order);
            request.setAttribute("orderItems", orderItems);
            request.setAttribute("products", productDAO.getAllProducts());
            request.setAttribute("users", userDAO.getAllUsers());

            request.getRequestDispatcher("/admin/order-detail.jsp").forward(request, response);
        } else {
            // Tüm siparişleri çek ve JSP'ye gönder (Varsayılan Listeleme)
            List<Order> listOrder = orderDAO.getAllOrders();
            request.setAttribute("listOrder", listOrder);
            request.getRequestDispatcher("/admin/orders.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Formdan gelen ID ve yeni durumu al
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String newStatus = request.getParameter("status");

        // Veritabanını güncelle
        orderDAO.updateOrderStatus(orderId, newStatus);

        // İşlem bitince listeye geri dön
        response.sendRedirect(request.getContextPath() + "/admin/orders");
    }
}