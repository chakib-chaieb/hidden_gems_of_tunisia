package com.hgt.dao;

import com.hgt.util.DBConnection;

import java.sql.*;

public class VoteDAO {

    public boolean hasVoted(int userId, int gemId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM votes WHERE user_id=? AND gem_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, gemId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1) > 0;
        }
        return false;
    }

    public boolean addVote(int userId, int gemId) throws SQLException {
        String sql = "INSERT IGNORE INTO votes (user_id, gem_id) VALUES (?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, gemId);
            int rows = ps.executeUpdate();
            if (rows > 0) {
                updateCount(c, gemId);
                return true;
            }
        }
        return false;
    }

    public boolean removeVote(int userId, int gemId) throws SQLException {
        String sql = "DELETE FROM votes WHERE user_id=? AND gem_id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, gemId);
            int rows = ps.executeUpdate();
            if (rows > 0) {
                updateCount(c, gemId);
                return true;
            }
        }
        return false;
    }

    private void updateCount(Connection c, int gemId) throws SQLException {
        String sql = "UPDATE gems SET vote_count=(SELECT COUNT(*) FROM votes WHERE gem_id=?) WHERE id=?";
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, gemId);
            ps.setInt(2, gemId);
            ps.executeUpdate();
        }
    }
}