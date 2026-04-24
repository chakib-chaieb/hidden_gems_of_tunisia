package com.hgt.dao;

import com.hgt.model.Comment;
import com.hgt.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CommentDAO {

    public List<Comment> getByGem(int gemId) throws SQLException {
        String sql = "SELECT cm.*, u.username FROM comments cm JOIN users u ON cm.user_id=u.id " +
                     "WHERE cm.gem_id=? ORDER BY cm.created_at DESC";
        List<Comment> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, gemId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Comment co = new Comment();
                co.setId(rs.getInt("id"));
                co.setUserId(rs.getInt("user_id"));
                co.setGemId(rs.getInt("gem_id"));
                co.setUsername(rs.getString("username"));
                co.setContent(rs.getString("content"));
                co.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(co);
            }
        }
        return list;
    }

    public boolean addComment(int userId, int gemId, String content) throws SQLException {
        String sql = "INSERT INTO comments (user_id, gem_id, content) VALUES (?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, gemId);
            ps.setString(3, content);
            return ps.executeUpdate() > 0;
        }
    }
}