<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Explore — Hidden Gems of Tunisia</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
</head>
<body>
<%@ include file="navbar.jsp" %>
<section class="section">
    <div class="container">
        <h1 class="section-title" style="margin-bottom:1.5rem;">Explore <span>Hidden Gems</span></h1>
        <form method="get" action="${pageContext.request.contextPath}/explore">
            <div class="filters">
                <div class="filter-group">
                    <label>Category</label>
                    <select name="category" onchange="this.form.submit()">
                        <option value="">All categories</option>
                        <option value="beach"    ${param.category=='beach'    ? 'selected' : ''}>Beach</option>
                        <option value="mountain" ${param.category=='mountain' ? 'selected' : ''}>Mountain</option>
                        <option value="historic" ${param.category=='historic' ? 'selected' : ''}>Historic</option>
                        <option value="nature"   ${param.category=='nature'   ? 'selected' : ''}>Nature</option>
                        <option value="food"     ${param.category=='food'     ? 'selected' : ''}>Food</option>
                        <option value="village"  ${param.category=='village'  ? 'selected' : ''}>Village</option>
                        <option value="other"    ${param.category=='other'    ? 'selected' : ''}>Other</option>
                    </select>
                </div>
                <div class="filter-group">
                    <label>Region</label>
                    <select name="region" onchange="this.form.submit()">
                        <option value="">All regions</option>
                        <option value="Tunis">Tunis</option>
                        <option value="Nabeul">Nabeul</option>
                        <option value="Bizerte">Bizerte</option>
                        <option value="Sousse">Sousse</option>
                        <option value="Sfax">Sfax</option>
                        <option value="Gabès">Gabès</option>
                        <option value="Tozeur">Tozeur</option>
                        <option value="Medenine">Medenine</option>
                        <option value="Tataouine">Tataouine</option>
                        <option value="Kairouan">Kairouan</option>
                    </select>
                </div>
                <div class="filter-group">
                    <label>Sort by</label>
                    <select name="sort" onchange="this.form.submit()">
                        <option value="newest" ${param.sort=='newest' || empty param.sort ? 'selected' : ''}>Newest</option>
                        <option value="votes"  ${param.sort=='votes'  ? 'selected' : ''}>Most voted</option>
                        <option value="oldest" ${param.sort=='oldest' ? 'selected' : ''}>Oldest</option>
                    </select>
                </div>
                <a href="${pageContext.request.contextPath}/explore" class="btn btn-outline btn-sm" style="margin-left:auto;">Clear</a>
            </div>
        </form>
        <div id="map" style="margin-bottom:2.5rem;"></div>
        <c:choose>
            <c:when test="${empty gems}">
                <div class="empty-state">
                    <span class="icon">🔍</span>
                    <p>No gems found.</p>
                </div>
            </c:when>
            <c:otherwise>
                <p class="text-muted mb-2">${gems.size()} gem(s) found</p>
                <div class="gems-grid">
                    <c:forEach var="gem" items="${gems}">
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
            </c:otherwise>
        </c:choose>
    </div>
</section>
<footer><p>Made with <span style="color:#c8922a">♥</span> for Tunisia</p></footer>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script>
    var map = L.map('map').setView([33.9, 9.5], 6);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { attribution: '© OpenStreetMap' }).addTo(map);
    var goldIcon = L.divIcon({
        className: '',
        html: '<div style="width:24px;height:24px;background:#c8922a;border:2px solid #e8b84b;border-radius:50% 50% 50% 0;transform:rotate(-45deg);"></div>',
        iconSize: [24, 24], iconAnchor: [12, 24]
    });
    var gems = [
        <c:forEach var="gem" items="${gems}" varStatus="st">
        { lat:${gem.latitude}, lng:${gem.longitude}, title:"${gem.title}", id:${gem.id} }<c:if test="${!st.last}">,</c:if>
        </c:forEach>
    ];
    gems.forEach(function(g) {
        L.marker([g.lat, g.lng], { icon: goldIcon }).addTo(map)
            .bindPopup('<b style="color:#e8b84b">' + g.title + '</b><br><a href="gem?id=' + g.id + '" style="color:#c8922a">View →</a>');
    });
</script>
</body>
</html>