<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile — Hidden Gems of Tunisia</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<section class="section">
    <div class="container">
        <c:if test="${not empty param.submitted}">
            <div class="alert alert-success" style="max-width:700px;margin:0 auto 1.5rem;">Your gem was submitted and is awaiting review. Thank you! 🎉</div>
        </c:if>
        <div class="profile-header" style="max-width:700px;margin:0 auto 2rem;">
            <div class="profile-avatar">
                ${profileUser.username.substring(0,1).toUpperCase()}
            </div>
            <div>
                <div class="profile-name">${profileUser.username}</div>
                <div class="profile-role">${profileUser.role}</div>
                <div style="color:var(--text-muted);font-size:.85rem;margin-top:.4rem;">${profileUser.email}</div>
            </div>
        </div>
        <div style="max-width:900px;margin:0 auto;">
            <div class="section-header">
                <h2 class="section-title">My <span>Submissions</span></h2>
                <a href="${pageContext.request.contextPath}/submit" class="btn btn-gold btn-sm">+ Share a Gem</a>
            </div>
            <c:choose>
                <c:when test="${empty myGems}">
                    <div class="empty-state">
                        <span class="icon">💎</span>
                        <p>You haven't submitted any gems yet.</p>
                        <a href="${pageContext.request.contextPath}/submit" class="btn btn-gold btn-sm mt-2">Share your first gem</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Category</th>
                                <th>Region</th>
                                <th>Votes</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="gem" items="${myGems}">
                                <tr>
                                    <td>
                                        <c:choose>
                                            <c:when test="${gem.status == 'approved'}">
                                                <a href="${pageContext.request.contextPath}/gem?id=${gem.id}">${gem.title}</a>
                                            </c:when>
                                            <c:otherwise>${gem.title}</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${gem.categoryIcon} ${gem.category}</td>
                                    <td>${gem.region}</td>
                                    <td>▲ ${gem.voteCount}</td>
                                    <td><span class="status-badge status-${gem.status}">${gem.status}</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>
<footer><p>Made with <span style="color:#c8922a">♥</span> for Tunisia</p></footer>
</body>
</html>