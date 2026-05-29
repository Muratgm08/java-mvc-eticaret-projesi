package com.eticaret.controller;

import com.eticaret.dao.UserDAO;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    // Kayıt sayfasını görüntüler
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    // Kayıt formundan gelen verileri işler
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Türkçe karakter sorunu yaşamamak için UTF-8 ayarı
        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String rawPassword = request.getParameter("password");
        String password = com.eticaret.util.SecurityUtil.hashPassword(rawPassword);
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // E-posta sistemde var mı kontrolü
        if (userDAO.checkEmailExists(email)) {
            request.setAttribute("errorMessage", "Bu e-posta adresi zaten kullanılıyor!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Yeni kullanıcıyı oluştur ve kaydet
        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        newUser.setPassword(password);
        newUser.setPhone(phone);
        newUser.setAddress(address);

        boolean isRegistered = userDAO.registerUser(newUser);

        if (isRegistered) {
            // Başarılı kayıt sonrası login sayfasına yönlendir
            response.sendRedirect(request.getContextPath() + "/login?registered=true");
        } else {
            request.setAttribute("errorMessage", "Kayıt işlemi sırasında bir hata oluştu.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}