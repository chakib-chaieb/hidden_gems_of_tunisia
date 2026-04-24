package com.hgt.servlet;

import com.hgt.dao.VoteDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/vote")
public class VoteServlet extends HttpServlet {
    private final VoteDAO voteDAO = new VoteDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        int userId = (int) session.getAttribute("userId");
        int gemId  = Integer.parseInt(req.getParameter("gemId"));
        try {
            if (voteDAO.hasVoted(userId, gemId)) {
                voteDAO.removeVote(userId, gemId);
            } else {
                voteDAO.addVote(userId, gemId);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
        resp.sendRedirect(req.getContextPath() + "/gem?id=" + gemId);
    }
}