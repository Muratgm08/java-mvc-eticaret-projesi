package com.eticaret.controller;

import com.eticaret.dao.AdminDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/admin/dashboard"})
public class AdminDashboardServlet extends HttpServlet {

    private AdminDAO adminDAO;

    @Override
    public void init() throws ServletException {
        adminDAO = new AdminDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Özet istatistikleri çek
        int totalProducts = adminDAO.getTotalCount("products");
        int totalCategories = adminDAO.getTotalCount("categories");
        int totalUsers = adminDAO.getTotalCount("users");
        int totalOrders = adminDAO.getTotalCount("orders");
        int pendingOrders = adminDAO.getPendingOrdersCount();

        // JSP sayfasına gönder
        request.setAttribute("totalProducts", totalProducts);
        request.setAttribute("totalCategories", totalCategories);
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("pendingOrders", pendingOrders);

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}