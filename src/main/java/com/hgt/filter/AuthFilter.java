package com.hgt.filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

import java.io.IOException;

@WebFilter(urlPatterns = {"/submit", "/vote", "/comment", "/admin/*", "/profile"})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        boolean loggedIn = (session != null && session.getAttribute("user") != null);

        if (!loggedIn) {
            res.sendRedirect(req.getContextPath() + "/login?redirect=" + req.getRequestURI());
        } else {
            String uri = req.getRequestURI();
            if (uri.contains("/admin")) {
                Object roleObj = session.getAttribute("userRole");
                if (!"admin".equals(roleObj)) {
                    res.sendRedirect(req.getContextPath() + "/");
                    return;
                }
            }
            chain.doFilter(request, response);
        }
    }
}