package com.hgt.dao;

import com.hgt.model.Gem;
import com.hgt.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GemDAO {

    public List<Gem> getApproved(String category, String region, String sort) throws SQLException {
        StringBuilder sql = new StringBuilder(
            "SELECT g.*, u.username FROM gems g JOIN users u ON g.user_id = u.id WHERE g.status='approved'");
        List<Object> params = new ArrayList<>();
        if (category != null && !category.isEmpty()) {
            sql.append(" AND g.category = ?");
            params.add(category);
        }
        if (region != null && !region.isEmpty()) {
            sql.append(" AND g.region LIKE ?");
            params.add("%" + region + "%");
        }
        if ("oldest".equals(sort)) {
            sql.append(" ORDER BY g.created_at ASC");
        } else if ("votes".equals(sort)) {
            sql.append(" ORDER BY g.vote_count DESC");
        } else {
            sql.append(" ORDER BY g.created_at DESC");
        }
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) ps.setObject(i + 1, params.get(i));
            return extractList(ps.executeQuery());
        }
    }

    public List<Gem> getTopApproved(int limit) throws SQLException {
        String sql = "SELECT g.*, u.username FROM gems g JOIN users u ON g.user_id = u.id " +
                     "WHERE g.status='approved' ORDER BY g.vote_count DESC LIMIT ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, limit);
            return extractList(ps.executeQuery());
        }
    }

    public List<Gem> getByUser(int userId) throws SQLException {
        String sql = "SELECT g.*, u.username FROM gems g JOIN users u ON g.user_id = u.id " +
                     "WHERE g.user_id = ? ORDER BY g.created_at DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return extractList(ps.executeQuery());
        }
    }

    public List<Gem> getPending() throws SQLException {
        String sql = "SELECT g.*, u.username FROM gems g JOIN users u ON g.user_id = u.id " +
                     "WHERE g.status='pending' ORDER BY g.created_at ASC";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement()) {
            return extractList(st.executeQuery(sql));
        }
    }

    public Gem findById(int id) throws SQLException {
        String sql = "SELECT g.*, u.username FROM gems g JOIN users u ON g.user_id = u.id WHERE g.id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        }
        return null;
    }

    public int insert(Gem gem) throws SQLException {
        String sql = "INSERT INTO gems (user_id, title, description, category, region, latitude, longitude, cover_photo) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, gem.getUserId());
            ps.setString(2, gem.getTitle());
            ps.setString(3, gem.getDescription());
            ps.setString(4, gem.getCategory());
            ps.setString(5, gem.getRegion());
            ps.setDouble(6, gem.getLatitude());
            ps.setDouble(7, gem.getLongitude());
            ps.setString(8, gem.getCoverPhoto());
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) return keys.getInt(1);
        }
        return -1;
    }

    public boolean updateStatus(int gemId, String status) throws SQLException {
        String sql = "UPDATE gems SET status = ? WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, gemId);
            return ps.executeUpdate() > 0;
        }
    }

    public int countAll() throws SQLException {
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement()) {
            ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM gems");
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    public int countPending() throws SQLException {
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement()) {
            ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM gems WHERE status='pending'");
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    private List<Gem> extractList(ResultSet rs) throws SQLException {
        List<Gem> list = new ArrayList<>();
        while (rs.next()) list.add(mapRow(rs));
        return list;
    }

    private Gem mapRow(ResultSet rs) throws SQLException {
        Gem g = new Gem();
        g.setId(rs.getInt("id"));
        g.setUserId(rs.getInt("user_id"));
        g.setUsername(rs.getString("username"));
        g.setTitle(rs.getString("title"));
        g.setDescription(rs.getString("description"));
        g.setCategory(rs.getString("category"));
        g.setRegion(rs.getString("region"));
        g.setLatitude(rs.getDouble("latitude"));
        g.setLongitude(rs.getDouble("longitude"));
        g.setCoverPhoto(rs.getString("cover_photo"));
        g.setVoteCount(rs.getInt("vote_count"));
        g.setStatus(rs.getString("status"));
        g.setCreatedAt(rs.getTimestamp("created_at"));
        return g;
    }
}