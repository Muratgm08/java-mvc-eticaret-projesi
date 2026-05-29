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

@WebServlet(name = "AdminProductServlet", urlPatterns = {"/admin/products"})
public class AdminProductServlet extends HttpServlet {

    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                // Formda kategorileri seçebilmek için aktif kategorileri gönderiyoruz
                request.setAttribute("categories", categoryDAO.getAllActiveCategories());
                request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
                break;
            case "edit":
                int idToEdit = Integer.parseInt(request.getParameter("id"));
                request.setAttribute("product", productDAO.getProductById(idToEdit));
                request.setAttribute("categories", categoryDAO.getAllActiveCategories());
                request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
                break;
            case "delete":
                int idToDelete = Integer.parseInt(request.getParameter("id"));
                productDAO.deleteProduct(idToDelete);
                response.sendRedirect(request.getContextPath() + "/admin/products");
                break;
            default:
                // Tüm ürünleri listele
                request.setAttribute("listProduct", productDAO.getAllProducts());
                // Kategori isimlerini tabloda göstermek için kategorileri de gönderiyoruz
                request.setAttribute("listCategory", categoryDAO.getAllCategories());
                request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String imageUrl = request.getParameter("imageUrl");
        boolean isActive = request.getParameter("isActive") != null;

        // Ödev İsteri: Sunucu Tarafı Form Doğrulama (Server-side validation)
        double price = 0;
        int stock = 0;
        int categoryId = 0;

        try {
            price = Double.parseDouble(request.getParameter("price"));
            stock = Integer.parseInt(request.getParameter("stock"));
            categoryId = Integer.parseInt(request.getParameter("categoryId"));
        } catch (NumberFormatException e) {
            // Sayısal değerlere metin girilirse hatayı yakala
        }

        // Doğrulama Kuralları: Ad boş olamaz, fiyat 0'dan büyük olmalı, stok negatif olamaz, kategori seçilmeli
        if (name == null || name.trim().isEmpty() || price <= 0 || stock < 0 || categoryId <= 0) {
            // Hata varsa form sayfasına geri gönder
            request.setAttribute("errorMessage", "Hata: Ürün adı boş olamaz, Fiyat 0'dan büyük olmalı, Stok negatif olamaz ve Kategori seçilmelidir!");
            request.setAttribute("categories", categoryDAO.getAllActiveCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
            return;
        }

        Product product = new Product();
        product.setCategoryId(categoryId);
        product.setName(name);
        product.setDescription(description);
        product.setPrice(price);
        product.setStock(stock);
        product.setImageUrl(imageUrl);
        product.setActive(isActive);

        if (idStr == null || idStr.isEmpty()) {
            productDAO.insertProduct(product);
        } else {
            product.setId(Integer.parseInt(idStr));
            productDAO.updateProduct(product);
        }

        response.sendRedirect(request.getContextPath() + "/admin/products");
    }
}