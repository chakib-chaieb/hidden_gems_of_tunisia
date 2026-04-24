<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register — Hidden Gems of Tunisia</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="form-card">
    <div class="form-title">Join the community 💎</div>
    <div class="form-subtitle">Create an account to share your secret spots</div>
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>
    <form method="post" action="${pageContext.request.contextPath}/register">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" placeholder="your_name" required minlength="3">
        </div>
        <div class="form-group">
            <label>Email address</label>
            <input type="email" name="email" placeholder="your@email.com" required>
        </div>
        <div class="form-row">
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="••••••••" required minlength="6">
            </div>
            <div class="form-group">
                <label>Confirm password</label>
                <input type="password" name="confirm" placeholder="••••••••" required minlength="6">
            </div>
        </div>
        <button type="submit" class="btn btn-gold btn-full">Create Account</button>
    </form>
    <p class="text-center mt-3" style="color:var(--text-muted);font-size:.9rem;">
        Already have an account? <a href="${pageContext.request.contextPath}/login">Login</a>
    </p>
</div>
</body>
</html>