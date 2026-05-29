package com.eticaret.controller;

import com.eticaret.dao.CategoryDAO;
import com.eticaret.model.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminCategoryServlet", urlPatterns = {"/admin/categories"})
public class AdminCategoryServlet extends HttpServlet {

    private CategoryDAO categoryDAO;

    @Override
    public void init() throws ServletException {
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list"; // Varsayılan olarak listele

        switch (action) {
            case "new":
                // Yeni ekleme formunu göster
                request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
                break;
            case "edit":
                // Güncellenecek kategoriyi bul ve formu doldurmak için gönder
                int idToEdit = Integer.parseInt(request.getParameter("id"));
                Category existingCategory = categoryDAO.getCategoryById(idToEdit);
                request.setAttribute("category", existingCategory);
                request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
                break;
            case "delete":
                // Kategoriyi sil (pasife çek) ve listeye geri dön
                int idToDelete = Integer.parseInt(request.getParameter("id"));
                categoryDAO.deleteCategory(idToDelete);
                response.sendRedirect(request.getContextPath() + "/admin/categories");
                break;
            default:
                // Tüm kategorileri listele
                List<Category> listCategory = categoryDAO.getAllCategories();
                request.setAttribute("listCategory", listCategory);
                request.getRequestDispatcher("/admin/categories.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        // Checkbox seçiliyse "on" gelir, değilse null gelir
        boolean isActive = request.getParameter("isActive") != null;

        Category category = new Category();
        category.setName(name);
        category.setDescription(description);
        category.setActive(isActive);

        if (idStr == null || idStr.isEmpty()) {
            // ID yoksa Yeni Ekleme
            categoryDAO.insertCategory(category);
        } else {
            // ID varsa Güncelleme
            category.setId(Integer.parseInt(idStr));
            categoryDAO.updateCategory(category);
        }

        // İşlem bitince listeye yönlendir
        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }
}