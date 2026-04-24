package com.hgt.servlet;

import com.hgt.dao.GemDAO;
import com.hgt.model.Gem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/")
public class HomeServlet extends HttpServlet {
    private final GemDAO gemDAO = new GemDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<Gem> topGems = gemDAO.getTopApproved(6);
            req.setAttribute("topGems", topGems);
            req.getRequestDispatcher("/views/index.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}