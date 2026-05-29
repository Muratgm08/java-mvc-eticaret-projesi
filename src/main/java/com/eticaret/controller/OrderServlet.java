package com.eticaret.controller;

import com.eticaret.dao.OrderDAO;
import com.eticaret.model.CartItem;
import com.eticaret.model.Order;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "OrderServlet", urlPatterns = {"/order"})
public class OrderServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        // 1. KURAL: Kullanıcı giriş yapmamışsa login sayfasına yönlendir
        if (loggedInUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        // Sepet boşsa ana sayfaya gönder
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        // Toplam tutarı hesapla
        double totalAmount = 0;
        for (CartItem item : cart) {
            totalAmount += item.getSubtotal();
        }

        // Sipariş nesnesini oluştur
        Order newOrder = new Order();
        newOrder.setUserId(loggedInUser.getId());
        newOrder.setTotalAmount(totalAmount);

        // Veritabanına kaydet
        boolean isSuccess = orderDAO.createOrder(newOrder, cart);

        if (isSuccess) {
            // 2. KURAL: Sipariş başarılıysa sepeti temizle
            session.removeAttribute("cart");
            // Başarı sayfasına yönlendir
            response.sendRedirect(request.getContextPath() + "/order-success.jsp");
        } else {
            // Hata varsa sepet sayfasına geri döndür ve hata göster
            request.setAttribute("errorMessage", "Sipariş oluşturulurken bir hata oluştu. Lütfen tekrar deneyin.");
            request.getRequestDispatcher("/cart.jsp").forward(request, response);
        }
    }
}