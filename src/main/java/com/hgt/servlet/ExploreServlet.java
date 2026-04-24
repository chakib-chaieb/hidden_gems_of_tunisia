package com.hgt.servlet;

import com.hgt.dao.GemDAO;
import com.hgt.model.Gem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/explore")
public class ExploreServlet extends HttpServlet {
    private final GemDAO gemDAO = new GemDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String category = req.getParameter("category");
        String region   = req.getParameter("region");
        String sort     = req.getParameter("sort");
        try {
            List<Gem> gems = gemDAO.getApproved(category, region, sort);
            req.setAttribute("gems", gems);
            req.setAttribute("category", category);
            req.setAttribute("region", region);
            req.setAttribute("sort", sort);
            req.getRequestDispatcher("/views/explore.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}