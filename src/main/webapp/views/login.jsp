<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — Hidden Gems of Tunisia</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="form-card">
    <div class="form-title">Welcome back 👋</div>
    <div class="form-subtitle">Login to discover and share hidden gems</div>
    <c:if test="${not empty param.success}">
        <div class="alert alert-success">Account created! You can now login.</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>
    <form method="post" action="${pageContext.request.contextPath}/login">
        <c:if test="${not empty param.redirect}">
            <input type="hidden" name="redirect" value="${param.redirect}">
        </c:if>
        <div class="form-group">
            <label>Email address</label>
            <input type="email" name="email" placeholder="your@email.com" required autofocus>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="••••••••" required>
        </div>
        <button type="submit" class="btn btn-gold btn-full">Login</button>
    </form>
    <p class="text-center mt-3" style="color:var(--text-muted);font-size:.9rem;">
        No account? <a href="${pageContext.request.contextPath}/register">Register here</a>
    </p>
    <p class="text-center mt-1" style="color:var(--text-muted);font-size:.82rem;">
        Admin: admin@hgt.tn / admin123
    </p>
</div>
</body>
</html>