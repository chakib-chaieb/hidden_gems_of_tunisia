<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hidden Gems of Tunisia</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
</head>
<body>
<%@ include file="navbar.jsp" %>

<section class="hero">
    <div class="hero-eyebrow">🇹🇳 Discover Tunisia</div>
    <h1>Uncover the <span>Hidden Gems</span><br>of Tunisia</h1>
    <p>Secret places, untold stories, and breathtaking spots discovered by locals — away from the tourist crowds.</p>
    <div class="hero-actions">
        <a href="${pageContext.request.contextPath}/explore" class="btn btn-gold">Explore Gems</a>
        <a href="${pageContext.request.contextPath}/register" class="btn btn-outline">Share a Place</a>
    </div>
</section>

<section class="section">
    <div class="container">
        <div class="section-header">
            <h2 class="section-title">🔥 Top <span>Discoveries</span></h2>
            <a href="${pageContext.request.contextPath}/explore" class="btn btn-outline btn-sm">See all →</a>
        </div>
        <div class="gems-grid">
            <c:forEach var="gem" items="${topGems}">
                <a href="${pageContext.request.contextPath}/gem?id=${gem.id}" style="text-decoration:none;">
                    <div class="gem-card">
                        <c:choose>
                            <c:when test="${not empty gem.coverPhoto}">
                                <img class="gem-card-img" src="${pageContext.request.contextPath}/uploads/${gem.coverPhoto}" alt="${gem.title}">
                            </c:when>
                            <c:otherwise>
                                <div class="gem-card-img-placeholder">${gem.categoryIcon}</div>
                            </c:otherwise>
                        </c:choose>
                        <div class="gem-card-body">
                            <div class="gem-card-meta">
                                <span class="gem-tag">${gem.category}</span>
                                <span class="gem-votes">▲ ${gem.voteCount}</span>
                            </div>
                            <div class="gem-card-title">${gem.title}</div>
                            <div class="gem-card-desc">${gem.description}</div>
                            <div class="gem-card-footer">
                                <span>📍 ${gem.region}</span>
                                <span>by ${gem.username}</span>
                            </div>
                        </div>
                    </div>
                </a>
            </c:forEach>
        </div>
    </div>
</section>

<section class="section" style="padding-top:0;">
    <div class="container">
        <div class="section-header">
            <h2 class="section-title">🗺️ <span>Tunisia</span> on the Map</h2>
        </div>
        <div id="map"></div>
    </div>
</section>

<footer>
    <p>Made with <span>♥</span> for Tunisia — Hidden Gems Project</p>
</footer>

<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script>
    var map = L.map('map').setView([33.9, 9.5], 6);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '© OpenStreetMap contributors'
    }).addTo(map);
    var goldIcon = L.divIcon({
        className: '',
        html: '<div style="width:28px;height:28px;background:#c8922a;border:2px solid #e8b84b;border-radius:50% 50% 50% 0;transform:rotate(-45deg);"></div>',
        iconSize: [28, 28], iconAnchor: [14, 28]
    });
    var gems = [
        <c:forEach var="gem" items="${topGems}" varStatus="st">
        { lat: ${gem.latitude}, lng: ${gem.longitude}, title: "${gem.title}", id: ${gem.id} }<c:if test="${!st.last}">,</c:if>
        </c:forEach>
    ];
    gems.forEach(function(g) {
        L.marker([g.lat, g.lng], { icon: goldIcon }).addTo(map)
            .bindPopup('<b style="color:#e8b84b">' + g.title + '</b><br><a href="gem?id=' + g.id + '" style="color:#c8922a">View →</a>');
    });
</script>
</body>
</html>