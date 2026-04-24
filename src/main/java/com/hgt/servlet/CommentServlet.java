package com.hgt.servlet;

import com.hgt.dao.CommentDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/comment")
public class CommentServlet extends HttpServlet {
    private final CommentDAO commentDAO = new CommentDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        int userId  = (int) session.getAttribute("userId");
        int gemId   = Integer.parseInt(req.getParameter("gemId"));
        String text = req.getParameter("content").trim();
        if (!text.isEmpty()) {
            try {
                commentDAO.addComment(userId, gemId, text);
            } catch (Exception e) {
                throw new ServletException(e);
            }
        }
        resp.sendRedirect(req.getContextPath() + "/gem?id=" + gemId);
    }
}