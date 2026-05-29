package com.eticaret.controller;

import com.eticaret.dao.CategoryDAO;
import com.eticaret.dao.ProductDAO;
import com.eticaret.model.Category;
import com.eticaret.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

// Bu Servlet, "/home" adresine veya boş adrese gelen istekleri karşılar
@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. Veritabanından tüm aktif kategorileri çek
        List<Category> categories = categoryDAO.getAllActiveCategories();
        request.setAttribute("categories", categories);

        // 2. Kategori filtresi var mı kontrol et (?category=1 gibi)
        String categoryIdParam = request.getParameter("category");
        List<Product> products;

        if (categoryIdParam != null && !categoryIdParam.isEmpty()) {
            // Belirli bir kategoriye tıklandıysa sadece o ürünleri getir
            int categoryId = Integer.parseInt(categoryIdParam);
            products = productDAO.getProductsByCategoryId(categoryId);
        } else {
            // Kategori seçilmediyse tüm ürünleri getir
            products = productDAO.getAllActiveProducts();
        }
        request.setAttribute("products", products);

        // 3. Verileri home.jsp sayfasına gönder (Forward)
        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }
}