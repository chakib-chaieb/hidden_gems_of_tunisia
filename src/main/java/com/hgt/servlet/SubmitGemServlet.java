package com.hgt.servlet;

import com.hgt.dao.GemDAO;
import com.hgt.model.Gem;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.*;
import java.nio.file.*;

@WebServlet("/submit")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class SubmitGemServlet extends HttpServlet {
    private final GemDAO gemDAO = new GemDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/views/submit.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        int userId = (int) session.getAttribute("userId");
        String title       = req.getParameter("title").trim();
        String description = req.getParameter("description").trim();
        String category    = req.getParameter("category");
        String region      = req.getParameter("region").trim();
        String latStr      = req.getParameter("latitude");
        String lngStr      = req.getParameter("longitude");
        if (title.isEmpty() || description.isEmpty() || region.isEmpty() || latStr.isEmpty() || lngStr.isEmpty()) {
            req.setAttribute("error", "Please fill in all required fields.");
            req.getRequestDispatcher("/views/submit.jsp").forward(req, resp);
            return;
        }
        try {
            double lat = Double.parseDouble(latStr);
            double lng = Double.parseDouble(lngStr);
            String coverPhotoName = null;
            Part photoPart = req.getPart("photo");
            if (photoPart != null && photoPart.getSize() > 0) {
                String originalName = Paths.get(photoPart.getSubmittedFileName()).getFileName().toString();
                String ext = originalName.substring(originalName.lastIndexOf('.'));
                coverPhotoName = "gem_" + System.currentTimeMillis() + ext;
                String uploadDir = getServletContext().getRealPath("/uploads/");
                new File(uploadDir).mkdirs();
                photoPart.write(uploadDir + File.separator + coverPhotoName);
            }
            Gem gem = new Gem();
            gem.setUserId(userId);
            gem.setTitle(title);
            gem.setDescription(description);
            gem.setCategory(category);
            gem.setRegion(region);
            gem.setLatitude(lat);
            gem.setLongitude(lng);
            gem.setCoverPhoto(coverPhotoName);
            gemDAO.insert(gem);
            resp.sendRedirect(req.getContextPath() + "/profile?submitted=1");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}