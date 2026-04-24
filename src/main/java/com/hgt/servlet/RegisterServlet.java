package com.hgt.servlet;

import com.hgt.dao.UserDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/views/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String username = req.getParameter("username").trim();
        String email    = req.getParameter("email").trim();
        String password = req.getParameter("password");
        String confirm  = req.getParameter("confirm");
        try {
            if (!password.equals(confirm)) {
                req.setAttribute("error", "Passwords do not match.");
                req.getRequestDispatcher("/views/register.jsp").forward(req, resp);
                return;
            }
            if (userDAO.emailExists(email)) {
                req.setAttribute("error", "Email already registered.");
                req.getRequestDispatcher("/views/register.jsp").forward(req, resp);
                return;
            }
            if (userDAO.usernameExists(username)) {
                req.setAttribute("error", "Username already taken.");
                req.getRequestDispatcher("/views/register.jsp").forward(req, resp);
                return;
            }
            userDAO.register(username, email, password);
            resp.sendRedirect(req.getContextPath() + "/login?success=1");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}