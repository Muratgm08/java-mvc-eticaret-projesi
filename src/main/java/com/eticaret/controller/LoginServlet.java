package com.eticaret.controller;

import com.eticaret.dao.UserDAO;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String rawPassword = request.getParameter("password");
        String password = com.eticaret.util.SecurityUtil.hashPassword(rawPassword);

        User user = userDAO.loginUser(email, password);

        if (user != null) {
            // Kullanıcı bulundu, Session (Oturum) başlat
            HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", user);

            // Rolüne göre yönlendirme yap
            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard"); // İleride admin paneli yapacağız
            } else {
                response.sendRedirect(request.getContextPath() + "/home");
            }
        } else {
            // Kullanıcı bulunamadı
            request.setAttribute("errorMessage", "E-posta veya şifre hatalı!");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}