package com.hgt.servlet;

import com.hgt.dao.GemDAO;
import com.hgt.dao.UserDAO;
import com.hgt.model.Gem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private final GemDAO  gemDAO  = new GemDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<Gem> pendingGems = gemDAO.getPending();
            req.setAttribute("pendingGems",  pendingGems);
            req.setAttribute("totalGems",    gemDAO.countAll());
            req.setAttribute("totalUsers",   userDAO.countAll());
            req.setAttribute("pendingCount", gemDAO.countPending());
            req.getRequestDispatcher("/views/admin/dashboard.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        int    gemId  = Integer.parseInt(req.getParameter("gemId"));
        try {
            if ("approve".equals(action))     gemDAO.updateStatus(gemId, "approved");
            else if ("reject".equals(action)) gemDAO.updateStatus(gemId, "rejected");
        } catch (Exception e) {
            throw new ServletException(e);
        }
        resp.sendRedirect(req.getContextPath() + "/admin");
    }
}