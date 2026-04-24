<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard — Hidden Gems of Tunisia</title>
    <link rel="stylesheet" href="/HiddenGemsTunisiaa/style.css">
</head>
<body>
<%@ include file="/views/navbar.jsp" %>
<section class="section">
    <div class="container">
        <h1 class="section-title" style="margin-bottom:1.5rem;">⚙️ Admin <span>Dashboard</span></h1>
        <div class="admin-stats">
            <div class="stat-card">
                <div class="stat-number">${totalGems}</div>
                <div class="stat-label">Total Gems</div>
            </div>
            <div class="stat-card">
                <div class="stat-number" style="color:var(--gold);">${pendingCount}</div>
                <div class="stat-label">Pending Review</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${totalUsers}</div>
                <div class="stat-label">Users</div>
            </div>
        </div>
        <h2 class="section-title" style="margin-bottom:1.2rem;">Pending <span>Review</span></h2>
        <c:choose>
            <c:when test="${empty pendingGems}">
                <div class="empty-state">
                    <span class="icon">✅</span>
                    <p>No pending submissions!</p>
                </div>
            </c:when>
            <c:otherwise>
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Title</th>
                            <th>Category</th>
                            <th>Region</th>
                            <th>By</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="gem" items="${pendingGems}">
                            <tr>
                                <td><strong>${gem.title}</strong></td>
                                <td>${gem.categoryIcon} ${gem.category}</td>
                                <td>${gem.region}</td>
                                <td>${gem.username}</td>
                                <td>
                                    <div style="display:flex;gap:.5rem;">
                                        <form method="post" action="${pageContext.request.contextPath}/admin">
                                            <input type="hidden" name="gemId" value="${gem.id}">
                                            <input type="hidden" name="action" value="approve">
                                            <button type="submit" class="btn btn-success btn-sm">✓ Approve</button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/admin">
                                            <input type="hidden" name="gemId" value="${gem.id}">
                                            <input type="hidden" name="action" value="reject">
                                            <button type="submit" class="btn btn-danger btn-sm">✗ Reject</button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</section>
<footer><p>Made with <span style="color:#c8922a">♥</span> for Tunisia</p></footer>
</body>
</html>