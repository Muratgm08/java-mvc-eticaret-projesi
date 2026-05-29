package com.eticaret.controller;

import com.eticaret.dao.ProductDAO;
import com.eticaret.model.CartItem;
import com.eticaret.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    // Sepet sayfasını görüntüleme
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    // Sepete ekle, sil ve güncelle işlemleri
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "add"; // Varsayılan işlem sepete ekleme

        HttpSession session = request.getSession();

        // Session'da sepet yoksa yeni bir liste oluştur
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        int productId = Integer.parseInt(request.getParameter("productId"));

        if ("add".equals(action)) {
            Product product = productDAO.getProductById(productId);
            if (product != null && product.getStock() > 0) {
                boolean itemExists = false;
                // Ürün zaten sepette varsa miktarını artır
                for (CartItem item : cart) {
                    if (item.getProduct().getId() == productId) {
                        if (item.getQuantity() < product.getStock()) {
                            item.setQuantity(item.getQuantity() + 1);
                        }
                        itemExists = true;
                        break;
                    }
                }
                // Ürün sepette yoksa yeni ekle
                if (!itemExists) {
                    cart.add(new CartItem(product, 1));
                }
            }
        } else if ("update".equals(action)) {
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            for (CartItem item : cart) {
                if (item.getProduct().getId() == productId) {
                    // İstenen miktar stoktan fazla olamaz
                    if (quantity > 0 && quantity <= item.getProduct().getStock()) {
                        item.setQuantity(quantity);
                    }
                    break;
                }
            }
        } else if ("remove".equals(action)) {
            cart.removeIf(item -> item.getProduct().getId() == productId);
        }

        // Güncel sepeti session'a kaydet ve sepet sayfasına yönlendir
        session.setAttribute("cart", cart);
        response.sendRedirect(request.getContextPath() + "/cart");
    }
}