<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${gem.title} — Hidden Gems of Tunisia</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
</head>
<body>
<%@ include file="navbar.jsp" %>
<section class="section">
    <div class="container" style="max-width:860px;">
        <a href="${pageContext.request.contextPath}/explore" style="color:var(--text-muted);font-size:.88rem;">← Back to explore</a>
        <div style="margin-top:1.5rem;">
            <c:choose>
                <c:when test="${not empty gem.coverPhoto}">
                    <img class="gem-detail-hero" src="${pageContext.request.contextPath}/uploads/${gem.coverPhoto}" alt="${gem.title}">
                </c:when>
                <c:otherwise>
                    <div style="width:100%;height:300px;background:linear-gradient(135deg,#1a150a,#0f0f0f);border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:5rem;margin-bottom:2rem;border:1px solid var(--border);">
                        ${gem.categoryIcon}
                    </div>
                </c:otherwise>
            </c:choose>
            <div class="gem-detail-header">
                <h1 class="gem-detail-title">${gem.title}</h1>
                <div class="gem-detail-meta">
                    <span class="gem-tag">${gem.category}</span>
                    <span>📍 ${gem.region}</span>
                    <span>👤 ${gem.username}</span>
                </div>
            </div>
            <p class="gem-detail-desc">${gem.description}</p>
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <form method="post" action="${pageContext.request.contextPath}/vote" style="margin-bottom:2rem;">
                        <input type="hidden" name="gemId" value="${gem.id}">
                        <button type="submit" class="vote-btn ${voted ? 'voted' : ''}">
                            ▲ ${voted ? 'Voted' : 'Upvote'} — ${gem.voteCount} votes
                        </button>
                    </form>
                </c:when>
                <c:otherwise>
                    <p style="margin-bottom:2rem;color:var(--text-muted);">▲ ${gem.voteCount} votes — <a href="${pageContext.request.contextPath}/login">Login to vote</a></p>
                </c:otherwise>
            </c:choose>
            <hr class="divider">
            <h3 style="margin-bottom:1rem;">📍 Location</h3>
            <div id="gem-map" class="gem-map-small"></div>
            <hr class="divider">
            <div class="comments-section">
                <h3 style="margin-bottom:1.2rem;">💬 Comments (${comments.size()})</h3>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <form method="post" action="${pageContext.request.contextPath}/comment" class="comment-form" style="margin-bottom:1.5rem;">
                            <input type="hidden" name="gemId" value="${gem.id}">
                            <textarea name="content" placeholder="Share your experience..." required></textarea>
                            <button type="submit" class="btn btn-gold btn-sm mt-1">Post Comment</button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <p style="margin-bottom:1.5rem;color:var(--text-muted);"><a href="${pageContext.request.contextPath}/login">Login</a> to comment.</p>
                    </c:otherwise>
                </c:choose>
                <c:forEach var="comment" items="${comments}">
                    <div class="comment-card">
                        <div class="comment-author">${comment.username}<span class="comment-date">${comment.createdAt}</span></div>
                        <div class="comment-text">${comment.content}</div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</section>
<footer><p>Made with <span style="color:#c8922a">♥</span> for Tunisia</p></footer>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script>
    var map = L.map('gem-map').setView([${gem.latitude}, ${gem.longitude}], 12);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { attribution: '© OpenStreetMap' }).addTo(map);
    var goldIcon = L.divIcon({
        className: '',
        html: '<div style="width:28px;height:28px;background:#c8922a;border:2px solid #e8b84b;border-radius:50% 50% 50% 0;transform:rotate(-45deg);"></div>',
        iconSize:[28,28], iconAnchor:[14,28]
    });
    L.marker([${gem.latitude}, ${gem.longitude}], { icon: goldIcon }).addTo(map).bindPopup('<b style="color:#e8b84b">${gem.title}</b>').openPopup();
</script>
</body>
</html>