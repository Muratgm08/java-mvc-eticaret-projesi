package com.eticaret.util;

import com.eticaret.model.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

// Sadece /admin/ ile başlayan URL'leri filtreler
@WebFilter(filterName = "AdminFilter", urlPatterns = {"/admin/*"})
public class AdminFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        boolean isLoggedIn = (session != null && session.getAttribute("loggedInUser") != null);

        if (isLoggedIn) {
            User user = (User) session.getAttribute("loggedInUser");
            if ("ADMIN".equals(user.getRole())) {
                // Kullanıcı giriş yapmış ve rolü ADMIN ise geçişine izin ver
                chain.doFilter(request, response);
                return;
            }
        }

        // Şartlar sağlanmıyorsa ana sayfaya veya login sayfasına geri postala
        res.sendRedirect(req.getContextPath() + "/login");
    }

    @Override
    public void destroy() {}
}