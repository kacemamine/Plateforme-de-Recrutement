<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Mon Profil | Espace De Recrutement</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            <style>
                body {
                    font-family: 'Inter', sans-serif;
                    background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 50%, #f5f3ff 100%);
                    min-height: 100vh;
                }

                .profile-premium-card {
                    background: white;
                    border-radius: 24px;
                    overflow: hidden;
                    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.08);
                    border: 1px solid rgba(255, 255, 255, 0.8);
                }

                .profile-banner-animated {
                    height: 140px;
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 40%, #f093fb 100%);
                    background-size: 300% 300%;
                    animation: gradientShift 8s ease infinite;
                    position: relative;
                }

                .profile-banner-animated::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.1'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
                }

                .avatar-container {
                    margin-top: -65px;
                    position: relative;
                    z-index: 10;
                    display: flex;
                    justify-content: center;
                }

                .avatar-glow-ring {
                    padding: 5px;
                    background: linear-gradient(135deg, #667eea 0%, #f093fb 100%);
                    border-radius: 50%;
                    box-shadow: 0 0 30px rgba(102, 126, 234, 0.4);
                    animation: pulseGlow 3s infinite;
                }

                .avatar-glow-ring img {
                    width: 110px;
                    height: 110px;
                    border-radius: 50%;
                    border: 5px solid white;
                    object-fit: cover;
                    background: white;
                }

                .profile-content {
                    padding: 24px 28px 32px;
                    text-align: center;
                }

                .profile-name-premium {
                    font-size: 1.6rem;
                    font-weight: 800;
                    color: #1e293b;
                    margin-bottom: 6px;
                }

                .profile-title-premium {
                    font-size: 1rem;
                    color: #6366f1;
                    font-weight: 600;
                    margin-bottom: 16px;
                }

                .contact-badge {
                    display: inline-flex;
                    align-items: center;
                    gap: 8px;
                    background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 100%);
                    padding: 10px 18px;
                    border-radius: 30px;
                    font-size: 0.9rem;
                    color: #4f46e5;
                    font-weight: 500;
                }

                .section-premium {
                    background: white;
                    border-radius: 20px;
                    padding: 28px;
                    margin-bottom: 24px;
                    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.04);
                    border: 1px solid #e2e8f0;
                    transition: all 0.3s ease;
                }

                .section-premium:hover {
                    box-shadow: 0 20px 50px rgba(99, 102, 241, 0.08);
                    transform: translateY(-2px);
                }

                .section-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 20px;
                }

                .section-title-premium {
                    font-size: 1.2rem;
                    font-weight: 700;
                    color: #1e293b;
                    display: flex;
                    align-items: center;
                    gap: 10px;
                }

                .section-title-premium i {
                    color: #6366f1;
                }

                .edit-btn-float {
                    width: 40px;
                    height: 40px;
                    border-radius: 12px;
                    background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 100%);
                    border: none;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: #6366f1;
                    transition: all 0.3s ease;
                }

                .edit-btn-float:hover {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    color: white;
                    transform: rotate(15deg);
                }

                .stats-row {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 20px;
                }

                .stat-box-premium {
                    background: linear-gradient(135deg, #f8fafc 0%, #f0f4ff 100%);
                    border-radius: 16px;
                    padding: 24px;
                    text-align: center;
                    border: 1px solid #e0e7ff;
                    transition: all 0.3s ease;
                }

                .stat-box-premium:hover {
                    transform: translateY(-4px);
                    box-shadow: 0 12px 30px rgba(99, 102, 241, 0.12);
                }

                .stat-number {
                    font-size: 2.2rem;
                    font-weight: 800;
                    background: linear-gradient(135deg, #6366f1 0%, #a855f7 100%);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .stat-label-text {
                    font-size: 0.85rem;
                    color: #64748b;
                    font-weight: 600;
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                .bio-text {
                    color: #475569;
                    line-height: 1.8;
                    font-size: 1rem;
                }

                .bio-placeholder {
                    color: #94a3b8;
                    font-style: italic;
                }

                .interview-card {
                    background: linear-gradient(135deg, #ecfdf5 0%, #d1fae5 100%);
                    border-radius: 16px;
                    padding: 20px;
                    border-left: 4px solid #10b981;
                }

                .btn-edit-profile {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    border: none;
                    padding: 12px 28px;
                    border-radius: 30px;
                    color: white;
                    font-weight: 600;
                    transition: all 0.3s ease;
                    box-shadow: 0 8px 20px rgba(99, 102, 241, 0.3);
                }

                .btn-edit-profile:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 12px 30px rgba(99, 102, 241, 0.4);
                    color: white;
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom fixed-top shadow-sm">
                <div class="container">
                    <a class="navbar-brand fw-bold d-flex align-items-center gap-2"
                        href="${pageContext.request.contextPath}/candidate/profile">
                        <span style="font-size: 1.5rem;">🎯</span>
                        <span
                            style="background: linear-gradient(135deg, #6366f1, #8b5cf6); -webkit-background-clip: text; -webkit-text-fill-color: transparent; font-size: 1.3rem;">
                            Espace De Recrutement
                        </span>
                    </a>

                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                        <span class="navbar-toggler-icon"></span>
                    </button>

                    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                        <ul class="navbar-nav align-items-center gap-2">
                            <li class="nav-item">
                                <a class="nav-link px-3 py-2 rounded-pill"
                                    href="${pageContext.request.contextPath}/candidate/offers">
                                    <i class="bi bi-briefcase me-1"></i> Offres
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link px-3 py-2 rounded-pill active"
                                    href="${pageContext.request.contextPath}/candidate/profile"
                                    style="background: linear-gradient(135deg, #f0f4ff, #e0e7ff); color: #6366f1;">
                                    <i class="bi bi-person me-1"></i> Mon Profil
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link px-3 py-2 rounded-pill"
                                    href="${pageContext.request.contextPath}/candidate/messages">
                                    <i class="bi bi-chat-dots me-1"></i> Messagerie
                                </a>
                            </li>
                            <li class="nav-item ms-2">
                                <a href="${pageContext.request.contextPath}/auth?action=logout"
                                    class="btn btn-outline-danger btn-sm rounded-pill px-3">
                                    <i class="bi bi-box-arrow-right"></i> Déconnexion
                                </a>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>

            <div class="container" style="margin-top: 100px; margin-bottom: 60px;">
                <div class="row">

                    <!-- LEFT SIDEBAR - Profile Card -->
                    <div class="col-lg-4 mb-4">
                        <div class="profile-premium-card">
                            <div class="profile-banner-animated"></div>

                            <div class="avatar-container">
                                <div class="avatar-glow-ring">
                                    <c:choose>
                                        <c:when test="${not empty candidat.photo}">
                                            <img src="${pageContext.request.contextPath}/uploads/${candidat.photo}"
                                                alt="Photo">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://ui-avatars.com/api/?name=${candidat.prenom}+${candidat.nom}&background=6366f1&color=fff&size=128"
                                                alt="Avatar">
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <div class="profile-content">
                                <h1 class="profile-name-premium">
                                    <c:out value="${candidat.prenom}" />
                                    <c:out value="${candidat.nom}" />
                                </h1>
                                <p class="profile-title-premium">
                                    ${candidat.titreProfil != null ? candidat.titreProfil : '✨ Talent à découvrir'}
                                </p>

                                <div class="contact-badge mb-4">
                                    <i class="bi bi-envelope-fill"></i>
                                    ${candidat.email}
                                </div>

                                <a href="profile/edit" class="btn btn-edit-profile w-100">
                                    <i class="bi bi-pencil-square me-2"></i> Modifier le profil
                                </a>
                            </div>
                        </div>

                        <!-- INTERVIEWS SECTION -->
                        <c:if test="${not empty interviews}">
                            <div class="section-premium mt-4">
                                <div class="section-header">
                                    <h3 class="section-title-premium">
                                        <i class="bi bi-calendar-check"></i> Mes Entretiens
                                    </h3>
                                </div>
                                <c:forEach items="${interviews}" var="intv">
                                    <div class="interview-card mb-3">
                                        <strong
                                            class="d-block text-success mb-2">${intv.application.offer.titre}</strong>
                                        <div class="small text-muted">
                                            <i class="bi bi-calendar3 me-1"></i> ${intv.dateHeure}<br>
                                            <i class="bi bi-geo-alt me-1"></i>
                                            <a href="${intv.lienOuLieu}" target="_blank"
                                                class="text-decoration-none">${intv.lienOuLieu}</a>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>
                    </div>

                    <!-- RIGHT CONTENT -->
                    <div class="col-lg-8">

                        <!-- BIO SECTION -->
                        <div class="section-premium">
                            <div class="section-header">
                                <h2 class="section-title-premium">
                                    <i class="bi bi-person-lines-fill"></i> À propos de moi
                                </h2>
                                <a href="profile/edit" class="edit-btn-float">
                                    <i class="bi bi-pencil"></i>
                                </a>
                            </div>

                            <c:choose>
                                <c:when test="${not empty candidat.bio}">
                                    <p class="bio-text" style="white-space: pre-line;">${candidat.bio}</p>
                                </c:when>
                                <c:otherwise>
                                    <p class="bio-placeholder">
                                        Vous n'avez pas encore ajouté de biographie. Parlez de vos expériences pour
                                        attirer les recruteurs.
                                    </p>
                                    <a href="profile/edit" class="btn btn-outline-primary rounded-pill mt-2">
                                        <i class="bi bi-plus-circle me-1"></i> Ajouter une bio
                                    </a>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <!-- STATS SECTION -->
                        <div class="section-premium">
                            <div class="section-header">
                                <h2 class="section-title-premium">
                                    <i class="bi bi-graph-up-arrow"></i> Tableau de bord
                                </h2>
                            </div>
                            <div class="stats-row">
                                <div class="stat-box-premium">
                                    <div class="stat-number">0</div>
                                    <div class="stat-label-text">
                                        <i class="bi bi-eye me-1"></i> Vues du profil
                                    </div>
                                </div>
                                <div class="stat-box-premium">
                                    <div class="stat-number">0</div>
                                    <div class="stat-label-text">
                                        <i class="bi bi-send me-1"></i> Candidatures
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>