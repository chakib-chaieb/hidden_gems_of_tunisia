package com.hgt.model;

import java.sql.Timestamp;

public class Gem {
    private int id;
    private int userId;
    private String username;
    private String title;
    private String description;
    private String category;
    private String region;
    private double latitude;
    private double longitude;
    private String coverPhoto;
    private int voteCount;
    private String status;
    private Timestamp createdAt;

    public Gem() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getRegion() { return region; }
    public void setRegion(String region) { this.region = region; }

    public double getLatitude() { return latitude; }
    public void setLatitude(double latitude) { this.latitude = latitude; }

    public double getLongitude() { return longitude; }
    public void setLongitude(double longitude) { this.longitude = longitude; }

    public String getCoverPhoto() { return coverPhoto; }
    public void setCoverPhoto(String coverPhoto) { this.coverPhoto = coverPhoto; }

    public int getVoteCount() { return voteCount; }
    public void setVoteCount(int voteCount) { this.voteCount = voteCount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public String getCoverPhotoUrl() {
        return (coverPhoto != null && !coverPhoto.isEmpty())
            ? "uploads/" + coverPhoto
            : null;
    }

    public String getCategoryIcon() {
        switch (category != null ? category : "") {
            case "beach":    return "🏖️";
            case "mountain": return "⛰️";
            case "historic": return "🏛️";
            case "nature":   return "🌿";
            case "food":     return "🍽️";
            case "village":  return "🏘️";
            default:         return "💎";
        }
    }
}