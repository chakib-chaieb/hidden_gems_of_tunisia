<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:'Segoe UI',sans-serif;background:#0a0a0a;color:#f0ece4;min-height:100vh}
a{color:#e8b84b;text-decoration:none}
a:hover{color:#c8922a}
.navbar{display:flex;align-items:center;justify-content:space-between;padding:0 2rem;height:70px;background:rgba(10,10,10,0.97);border-bottom:1px solid #222;position:sticky;top:0;z-index:999}
.navbar-brand{font-size:1.3rem;font-weight:800;color:#f0ece4!important;text-decoration:none}
.brand-tn{color:#c8922a}
.nav-links{display:flex;align-items:center;gap:1.5rem;font-size:.9rem}
.nav-links a{color:#9a9080;text-decoration:none;transition:color .2s}
.nav-links a:hover{color:#f0ece4}
.btn-nav-submit{background:#c8922a!important;color:#0a0a0a!important;padding:.4rem 1rem;border-radius:6px;font-weight:700}
.nav-admin{color:#2ab8c8!important}
.hero{text-align:center;padding:8rem 2rem 6rem;background:radial-gradient(ellipse at center,#1a110a 0%,#0a0a0a 70%)}
.hero-eyebrow{display:inline-block;font-size:.75rem;font-weight:600;letter-spacing:.2em;text-transform:uppercase;color:#c8922a;border:1px solid #8a6118;padding:.3rem 1rem;border-radius:99px;margin-bottom:1.5rem}
.hero h1{font-size:clamp(2.5rem,6vw,4.5rem);font-weight:800;line-height:1.1;margin-bottom:1.2rem}
.hero h1 span{color:#c8922a}
.hero p{font-size:1.1rem;color:#9a9080;max-width:500px;margin:0 auto 2.5rem}
.hero-actions{display:flex;gap:1rem;justify-content:center;flex-wrap:wrap}
.btn{display:inline-flex;align-items:center;gap:.5rem;padding:.75rem 1.8rem;border-radius:8px;font-size:.95rem;font-weight:600;cursor:pointer;border:none;transition:all .25s;text-decoration:none;font-family:inherit}
.btn-gold{background:linear-gradient(135deg,#c8922a,#e8b84b);color:#0a0a0a}
.btn-gold:hover{background:linear-gradient(135deg,#e8b84b,#c8922a);color:#0a0a0a;transform:translateY(-2px);box-shadow:0 8px 25px #c8922a44}
.btn-outline{background:transparent;color:#f0ece4;border:1px solid #2a2a2a}
.btn-outline:hover{border-color:#c8922a;color:#c8922a;transform:translateY(-2px)}
.btn-danger{background:#c84040;color:#fff;border:none}
.btn-danger:hover{background:#a03030;color:#fff}
.btn-success{background:#3aaa6a;color:#fff;border:none}
.btn-success:hover{background:#2d8855;color:#fff}
.btn-sm{padding:.4rem 1rem;font-size:.82rem}
.btn-full{width:100%;justify-content:center}
.section{padding:5rem 2rem}
.section-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:2.5rem}
.section-title{font-size:1.6rem;font-weight:700}
.section-title span{color:#c8922a}
.container{max-width:1200px;margin:0 auto}
.gems-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(300px,1fr));gap:1.5rem}
.gem-card{background:#141414;border:1px solid #222;border-radius:16px;overflow:hidden;transition:all .3s ease}
.gem-card:hover{transform:translateY(-6px);border-color:#c8922a66;box-shadow:0 20px 40px #00000066,0 0 30px #c8922a22}
.gem-card-img{width:100%;height:210px;object-fit:cover;display:block}
.gem-card-img-placeholder{width:100%;height:210px;background:linear-gradient(135deg,#1a150a,#111);display:flex;align-items:center;justify-content:center;font-size:3.5rem}
.gem-card-body{padding:1.3rem}
.gem-card-meta{display:flex;align-items:center;justify-content:space-between;margin-bottom:.6rem}
.gem-tag{font-size:.7rem;font-weight:700;letter-spacing:.1em;text-transform:uppercase;color:#c8922a;background:#c8922a18;border:1px solid #8a6118;padding:.2rem .7rem;border-radius:99px}
.gem-votes{font-size:.85rem;color:#9a9080}
.gem-card-title{font-size:1.05rem;font-weight:700;margin-bottom:.4rem;color:#f0ece4;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.gem-card-desc{font-size:.85rem;color:#9a9080;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;margin-bottom:.9rem;line-height:1.6}
.gem-card-footer{display:flex;justify-content:space-between;font-size:.78rem;color:#5a5248;border-top:1px solid #222;padding-top:.9rem}
#map{height:500px;border-radius:16px;border:1px solid #222;overflow:hidden}
.gem-map-small{height:280px;border-radius:12px;border:1px solid #222;margin-bottom:2rem;overflow:hidden}
.leaflet-tile{filter:brightness(.7) saturate(.6)}
.leaflet-container{background:#0a0a0a!important}
.leaflet-popup-content-wrapper{background:#1a1a1a!important;color:#f0ece4!important;border:1px solid #333!important;border-radius:10px!important}
.leaflet-popup-tip{background:#1a1a1a!important}
.filters{display:flex;flex-wrap:wrap;gap:1rem;margin-bottom:2rem;padding:1.5rem;background:#141414;border:1px solid #222;border-radius:14px;align-items:flex-end}
.filter-group{display:flex;flex-direction:column;gap:.4rem}
.filter-group label{font-size:.72rem;font-weight:600;text-transform:uppercase;letter-spacing:.1em;color:#5a5248}
.filter-group select{background:#0a0a0a;border:1px solid #2a2a2a;border-radius:8px;color:#f0ece4;padding:.55rem .9rem;font-size:.88rem;font-family:inherit;outline:none;cursor:pointer}
.filter-group select:focus{border-color:#c8922a}
.form-card{background:#141414;border:1px solid #222;border-radius:20px;padding:2.5rem;max-width:520px;margin:3rem auto;box-shadow:0 20px 60px #00000099}
.form-title{font-size:1.7rem;font-weight:800;margin-bottom:.3rem}
.form-subtitle{color:#9a9080;margin-bottom:2rem;font-size:.92rem}
.form-group{margin-bottom:1.3rem}
.form-group label{display:block;font-size:.75rem;font-weight:600;text-transform:uppercase;letter-spacing:.1em;color:#9a9080;margin-bottom:.45rem}
.form-group input,.form-group textarea,.form-group select{width:100%;background:#0f0f0f;border:1px solid #2a2a2a;border-radius:8px;color:#f0ece4;padding:.75rem 1rem;font-size:.93rem;font-family:inherit;transition:border-color .2s,box-shadow .2s;outline:none}
.form-group input:focus,.form-group textarea:focus,.form-group select:focus{border-color:#c8922a;box-shadow:0 0 0 3px #c8922a22}
.form-group textarea{resize:vertical;min-height:120px}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:1rem}
.alert{padding:.9rem 1.1rem;border-radius:8px;margin-bottom:1.3rem;font-size:.88rem}
.alert-error{background:#c8404022;border:1px solid #c8404066;color:#f08080}
.alert-success{background:#3aaa6a22;border:1px solid #3aaa6a66;color:#80d8a8}
.gem-detail-hero{width:100%;max-height:450px;object-fit:cover;border-radius:16px;margin-bottom:2rem;border:1px solid #222;display:block}
.gem-detail-title{font-size:2.2rem;font-weight:800;margin-bottom:.6rem}
.gem-detail-meta{display:flex;flex-wrap:wrap;gap:.8rem;align-items:center;color:#9a9080;font-size:.9rem;margin-bottom:1.5rem}
.gem-detail-desc{font-size:1rem;color:#9a9080;line-height:1.85;margin-bottom:2rem}
.vote-btn{display:inline-flex;align-items:center;gap:.6rem;padding:.75rem 1.8rem;border-radius:8px;font-size:.95rem;font-weight:700;cursor:pointer;border:1px solid #8a6118;background:transparent;color:#e8b84b;transition:all .2s;font-family:inherit;margin-bottom:2rem}
.vote-btn:hover,.vote-btn.voted{background:linear-gradient(135deg,#c8922a,#e8b84b);color:#0a0a0a;border-color:#c8922a;box-shadow:0 8px 25px #c8922a44;transform:translateY(-2px)}
.comments-section{margin-top:2rem}
.comment-card{background:#141414;border:1px solid #222;border-radius:10px;padding:1rem 1.3rem;margin-bottom:.8rem}
.comment-author{font-size:.82rem;font-weight:700;color:#e8b84b;margin-bottom:.4rem;display:flex;justify-content:space-between}
.comment-date{font-size:.72rem;color:#5a5248;font-weight:400}
.comment-text{font-size:.9rem;color:#9a9080;line-height:1.6}
.comment-form textarea{width:100%;background:#0f0f0f;border:1px solid #2a2a2a;border-radius:8px;color:#f0ece4;padding:.75rem 1rem;font-size:.9rem;font-family:inherit;resize:vertical;min-height:100px;outline:none;margin-bottom:.8rem}
.comment-form textarea:focus{border-color:#c8922a}
.profile-header{display:flex;align-items:center;gap:1.5rem;padding:2rem;background:#141414;border:1px solid #222;border-radius:20px;margin-bottom:2.5rem;max-width:700px;margin-left:auto;margin-right:auto}
.profile-avatar{width:75px;height:75px;border-radius:50%;background:linear-gradient(135deg,#8a6118,#c8922a);display:flex;align-items:center;justify-content:center;font-size:2rem;font-weight:800;color:#0a0a0a;flex-shrink:0}
.profile-name{font-size:1.5rem;font-weight:800}
.profile-role{font-size:.75rem;color:#c8922a;text-transform:uppercase;letter-spacing:.12em;font-weight:600}
.admin-stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:1rem;margin-bottom:2.5rem}
.stat-card{background:#141414;border:1px solid #222;border-radius:14px;padding:1.8rem;text-align:center;transition:all .3s}
.stat-card:hover{border-color:#c8922a44;transform:translateY(-3px)}
.stat-number{font-size:2.5rem;font-weight:800;color:#c8922a}
.stat-label{font-size:.78rem;color:#9a9080;text-transform:uppercase;letter-spacing:.1em;margin-top:.3rem}
.admin-table{width:100%;border-collapse:collapse;font-size:.9rem}
.admin-table th{text-align:left;padding:.8rem 1rem;font-size:.72rem;text-transform:uppercase;letter-spacing:.12em;color:#5a5248;border-bottom:1px solid #222;font-weight:600}
.admin-table td{padding:.9rem 1rem;border-bottom:1px solid #1a1a1a;vertical-align:middle;color:#f0ece4}
.admin-table tr:hover td{background:#161616}
.status-badge{display:inline-block;font-size:.68rem;font-weight:700;padding:.22rem .7rem;border-radius:99px;text-transform:uppercase}
.status-pending{background:#c8922a22;color:#c8922a;border:1px solid #8a6118}
.status-approved{background:#3aaa6a22;color:#3aaa6a;border:1px solid #2d8855}
.status-rejected{background:#c8404022;color:#f08080;border:1px solid #a03030}
footer{text-align:center;padding:2.5rem;color:#5a5248;font-size:.85rem;border-top:1px solid #1a1a1a;margin-top:4rem}
footer span{color:#c8922a}
.text-muted{color:#5a5248}
.text-center{text-align:center}
.mt-1{margin-top:.5rem}.mt-2{margin-top:1rem}.mt-3{margin-top:1.5rem}.mb-2{margin-bottom:1rem}
.divider{border:none;border-top:1px solid #1a1a1a;margin:2rem 0}
.empty-state{text-align:center;padding:5rem 2rem;color:#5a5248}
.empty-state .icon{font-size:3.5rem;margin-bottom:1rem;display:block}
@media(max-width:640px){.navbar{padding:0 1rem}.nav-links{gap:.8rem;font-size:.8rem}.hero{padding:5rem 1rem 3rem}.section{padding:3rem 1rem}.form-row{grid-template-columns:1fr}.form-card{padding:1.5rem;margin:1.5rem 1rem}.gems-grid{grid-template-columns:1fr}}
</style>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/">
        <span class="brand-gem">💎</span> Hidden Gems <span class="brand-tn">Tunisia</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/explore">Explore</a>
        <c:choose>
            <c:when test="${not empty sessionScope.user}">
                <a href="${pageContext.request.contextPath}/submit" class="btn-nav-submit">+ Share a Gem</a>
                <c:if test="${sessionScope.userRole == 'admin'}">
                    <a href="${pageContext.request.contextPath}/admin" class="nav-admin">Admin</a>
                </c:if>
                <a href="${pageContext.request.contextPath}/profile">👤 ${sessionScope.username}</a>
                <a href="${pageContext.request.contextPath}/logout">Logout</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/login">Login</a>
                <a href="${pageContext.request.contextPath}/register" class="btn-nav-submit">Register</a>
            </c:otherwise>
        </c:choose>
    </div>
</nav>