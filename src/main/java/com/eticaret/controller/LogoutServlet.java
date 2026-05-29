package com.eticaret.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LogoutServlet", urlPatterns = {"/logout"})
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Mevcut oturumu (Session) al
        HttpSession session = request.getSession(false);
        if (session != null) {
            // Oturumu tamamen sonlandır (kullanıcı bilgilerini ve sepeti siler)
            session.invalidate();
        }
        // Çıkış yaptıktan sonra ana sayfaya yönlendir
        response.sendRedirect(request.getContextPath() + "/home");
    }
}
