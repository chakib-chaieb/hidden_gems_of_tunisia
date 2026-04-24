package com.hgt.servlet;

import com.hgt.dao.*;
import com.hgt.model.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/gem")
public class GemDetailServlet extends HttpServlet {
    private final GemDAO     gemDAO     = new GemDAO();
    private final CommentDAO commentDAO = new CommentDAO();
    private final VoteDAO    voteDAO    = new VoteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) { resp.sendRedirect(req.getContextPath() + "/explore"); return; }
        try {
            int id = Integer.parseInt(idParam);
            Gem gem = gemDAO.findById(id);
            if (gem == null || !"approved".equals(gem.getStatus())) {
                resp.sendError(404, "Gem not found");
                return;
            }
            List<Comment> comments = commentDAO.getByGem(id);
            HttpSession session = req.getSession(false);
            boolean voted = false;
            if (session != null && session.getAttribute("userId") != null) {
                int userId = (int) session.getAttribute("userId");
                voted = voteDAO.hasVoted(userId, id);
            }
            req.setAttribute("gem", gem);
            req.setAttribute("comments", comments);
            req.setAttribute("voted", voted);
            req.getRequestDispatcher("/views/gem-detail.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}