<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Share a Gem — Hidden Gems of Tunisia</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
</head>
<body>
<%@ include file="navbar.jsp" %>
<section class="section">
    <div class="container" style="max-width:700px;">
        <div class="form-card" style="max-width:100%;margin:0 auto;">
            <div class="form-title">Share a Hidden Gem 💎</div>
            <div class="form-subtitle">Your submission will be reviewed before going live.</div>
            <c:if test="${not empty error}">
                <div class="alert alert-error">${error}</div>
            </c:if>
            <form method="post" action="${pageContext.request.contextPath}/submit" enctype="multipart/form-data">
                <div class="form-group">
                    <label>Place title *</label>
                    <input type="text" name="title" placeholder="e.g. Secret Waterfall of Ain Draham" required maxlength="150">
                </div>
                <div class="form-group">
                    <label>Description *</label>
                    <textarea name="description" placeholder="Tell the story of this place..." required minlength="30"></textarea>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Category *</label>
                        <select name="category" required>
                            <option value="">Select...</option>
                            <option value="beach">🏖 Beach</option>
                            <option value="mountain">⛰ Mountain</option>
                            <option value="historic">🏛 Historic</option>
                            <option value="nature">🌿 Nature</option>
                            <option value="food">🍽 Food</option>
                            <option value="village">🏘 Village</option>
                            <option value="other">💎 Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Region *</label>
                        <select name="region" required>
                            <option value="">Select...</option>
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
                </div>
                <div class="form-group">
                    <label>Cover photo (optional)</label>
                    <input type="file" name="photo" accept="image/*">
                </div>
                <div class="form-group">
                    <label>📍 Click on the map to pin location *</label>
                    <div id="pick-map" style="height:320px;border-radius:8px;border:1px solid var(--border);margin-bottom:.5rem;"></div>
                    <div style="display:flex;gap:1rem;">
                        <div style="flex:1;">
                            <label style="font-size:.75rem;color:var(--text-muted);">Latitude</label>
                            <input type="number" id="lat" name="latitude" step="any" placeholder="Click map..." required readonly style="background:var(--bg-elevated);">
                        </div>
                        <div style="flex:1;">
                            <label style="font-size:.75rem;color:var(--text-muted);">Longitude</label>
                            <input type="number" id="lng" name="longitude" step="any" placeholder="Click map..." required readonly style="background:var(--bg-elevated);">
                        </div>
                    </div>
                </div>
                <button type="submit" class="btn btn-gold btn-full">Submit for Review</button>
            </form>
        </div>
    </div>
</section>
<footer><p>Made with <span style="color:#c8922a">♥</span> for Tunisia</p></footer>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script>
    var map = L.map('pick-map').setView([33.9, 9.5], 6);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { attribution: '© OpenStreetMap' }).addTo(map);
    var goldIcon = L.divIcon({
        className: '',
        html: '<div style="width:28px;height:28px;background:#c8922a;border:2px solid #e8b84b;border-radius:50% 50% 50% 0;transform:rotate(-45deg);"></div>',
        iconSize:[28,28], iconAnchor:[14,28]
    });
    var marker = null;
    map.on('click', function(e) {
        var lat = e.latlng.lat.toFixed(6);
        var lng = e.latlng.lng.toFixed(6);
        document.getElementById('lat').value = lat;
        document.getElementById('lng').value = lng;
        if (marker) map.removeLayer(marker);
        marker = L.marker([lat, lng], { icon: goldIcon }).addTo(map);
    });
</script>
</body>
</html>