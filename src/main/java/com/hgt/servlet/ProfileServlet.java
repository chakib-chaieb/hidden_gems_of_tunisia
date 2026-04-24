package com.hgt.servlet;

import com.hgt.dao.GemDAO;
import com.hgt.dao.UserDAO;
import com.hgt.model.Gem;
import com.hgt.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private final GemDAO  gemDAO  = new GemDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        int userId = (int) session.getAttribute("userId");
        try {
            User user        = userDAO.findById(userId);
            List<Gem> myGems = gemDAO.getByUser(userId);
            req.setAttribute("profileUser", user);
            req.setAttribute("myGems", myGems);
            req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}