package com.eticaret.controller;

import com.eticaret.dao.ProductDAO;
import com.eticaret.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ProductServlet", urlPatterns = {"/product"})
public class ProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idParam = request.getParameter("id");

        if (idParam != null && !idParam.isEmpty()) {
            try {
                int productId = Integer.parseInt(idParam);
                Product product = productDAO.getProductById(productId);

                if (product != null) {
                    // Ürün bulunduysa detay sayfasına gönder
                    request.setAttribute("product", product);
                    request.getRequestDispatcher("/product-detail.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                // ID sayısal değilse hata fırlatmasını engelle
                e.printStackTrace();
            }
        }

        // Ürün bulunamazsa veya ID hatalıysa ana sayfaya geri yolla
        response.sendRedirect(request.getContextPath() + "/home");
    }
}