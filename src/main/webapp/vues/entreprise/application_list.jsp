<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Candidatures - ${offre.titre}</title>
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

                .page-header-section {
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 40%, #f093fb 100%);
                    background-size: 300% 300%;
                    animation: gradientShift 8s ease infinite;
                    padding: 32px 0;
                    margin-bottom: 40px;
                    position: relative;
                    overflow: hidden;
                }

                .page-header-section::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.1'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
                }

                .back-link {
                    color: rgba(255, 255, 255, 0.9);
                    text-decoration: none;
                    font-weight: 600;
                    font-size: 0.9rem;
                    position: relative;
                    z-index: 1;
                }

                .back-link:hover {
                    color: white;
                }

                .page-title-main {
                    color: white;
                    font-size: 1.8rem;
                    font-weight: 800;
                    margin-top: 12px;
                    position: relative;
                    z-index: 1;
                }

                .page-subtitle {
                    color: rgba(255, 255, 255, 0.85);
                    font-size: 1rem;
                    margin-top: 6px;
                    position: relative;
                    z-index: 1;
                }

                .count-badge-header {
                    background: rgba(255, 255, 255, 0.2);
                    backdrop-filter: blur(10px);
                    padding: 10px 20px;
                    border-radius: 30px;
                    color: white;
                    font-weight: 700;
                    font-size: 1rem;
                    position: relative;
                    z-index: 1;
                }

                .candidate-card-enhanced {
                    background: white;
                    border-radius: 24px;
                    padding: 28px;
                    margin-bottom: 24px;
                    border: 1px solid #e2e8f0;
                    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                    position: relative;
                    overflow: hidden;
                }

                .candidate-card-enhanced::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    right: 0;
                    width: 150px;
                    height: 150px;
                    background: radial-gradient(circle, rgba(99, 102, 241, 0.1) 0%, transparent 70%);
                    opacity: 0;
                    transition: opacity 0.3s ease;
                }

                .candidate-card-enhanced:hover {
                    transform: translateY(-6px);
                    box-shadow: 0 24px 50px rgba(99, 102, 241, 0.12);
                    border-color: #c7d2fe;
                }

                .candidate-card-enhanced:hover::before {
                    opacity: 1;
                }

                .candidate-avatar {
                    width: 80px;
                    height: 80px;
                    border-radius: 50%;
                    object-fit: cover;
                    border: 4px solid white;
                    box-shadow: 0 0 0 3px #c7d2fe, 0 8px 24px rgba(0, 0, 0, 0.1);
                    transition: all 0.3s ease;
                }

                .candidate-card-enhanced:hover .candidate-avatar {
                    box-shadow: 0 0 0 4px #6366f1, 0 12px 30px rgba(99, 102, 241, 0.3);
                    transform: scale(1.05);
                }

                .candidate-name {
                    font-size: 1.3rem;
                    font-weight: 700;
                    color: #1e293b;
                }

                .candidate-email {
                    font-size: 0.9rem;
                    color: #64748b;
                }

                .action-links {
                    display: flex;
                    gap: 16px;
                    margin-top: 12px;
                }

                .action-link {
                    font-weight: 700;
                    font-size: 0.9rem;
                    text-decoration: none;
                    display: flex;
                    align-items: center;
                    gap: 6px;
                    transition: all 0.2s ease;
                }

                .action-link-profile {
                    color: #6366f1;
                }

                .action-link-profile:hover {
                    color: #4f46e5;
                }

                .action-link-message {
                    color: #10b981;
                }

                .action-link-message:hover {
                    color: #059669;
                }

                .date-badge {
                    background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 100%);
                    padding: 8px 16px;
                    border-radius: 20px;
                    font-size: 0.85rem;
                    color: #64748b;
                }

                .motivation-box-enhanced {
                    background: linear-gradient(135deg, #f5f3ff 0%, #ede9fe 100%);
                    border-left: 5px solid;
                    border-image: linear-gradient(180deg, #6366f1, #a855f7) 1;
                    padding: 24px 28px;
                    border-radius: 0 16px 16px 0;
                    margin: 24px 0;
                    position: relative;
                }

                .motivation-box-enhanced::before {
                    content: '"';
                    position: absolute;
                    top: 10px;
                    left: 12px;
                    font-size: 4rem;
                    color: rgba(99, 102, 241, 0.15);
                    font-family: Georgia, serif;
                    line-height: 1;
                }

                .motivation-text {
                    font-style: italic;
                    color: #4c1d95;
                    line-height: 1.7;
                    font-size: 1rem;
                    position: relative;
                    z-index: 1;
                }

                .card-footer-actions {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding-top: 20px;
                    border-top: 1px solid #f1f5f9;
                }

                .btn-download-cv {
                    background: linear-gradient(135deg, #ef4444 0%, #f87171 100%);
                    border: none;
                    padding: 12px 24px;
                    border-radius: 30px;
                    color: white;
                    font-weight: 600;
                    transition: all 0.3s ease;
                    box-shadow: 0 6px 20px rgba(239, 68, 68, 0.25);
                }

                .btn-download-cv:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 10px 30px rgba(239, 68, 68, 0.35);
                    color: white;
                }

                .external-email-link {
                    color: #94a3b8;
                    font-size: 0.9rem;
                    text-decoration: none;
                }

                .external-email-link:hover {
                    color: #6366f1;
                }

                .empty-state-box {
                    text-align: center;
                    padding: 80px 40px;
                    background: white;
                    border-radius: 24px;
                    border: 2px dashed #c7d2fe;
                }

                .empty-icon {
                    width: 100px;
                    height: 100px;
                    background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 100%);
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin: 0 auto 24px;
                    animation: float 4s ease-in-out infinite;
                }

                .empty-icon img {
                    width: 60px;
                    opacity: 0.6;
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom fixed-top shadow-sm">
                <div class="container">
                    <a class="navbar-brand fw-bold d-flex align-items-center gap-2" href="../dashboard">
                        <span style="font-size: 1.5rem;">🏢</span>
                        <span
                            style="background: linear-gradient(135deg, #6366f1, #8b5cf6); -webkit-background-clip: text; -webkit-text-fill-color: transparent; font-size: 1.3rem;">
                            Espace De Recrutement
                        </span>
                        <span class="badge bg-dark ms-2" style="font-size: 0.7rem;">RECRUTEUR</span>
                    </a>

                    <div class="d-flex">
                        <a href="${pageContext.request.contextPath}/auth?action=logout"
                            class="btn btn-outline-danger btn-sm rounded-pill px-3">
                            <i class="bi bi-box-arrow-right"></i> Déconnexion
                        </a>
                    </div>
                </div>
            </nav>

            <!-- PAGE HEADER -->
            <div class="page-header-section" style="margin-top: 56px;">
                <div class="container">
                    <a href="../dashboard" class="back-link">
                        <i class="bi bi-arrow-left me-1"></i> Retour aux offres
                    </a>
                    <div class="d-flex justify-content-between align-items-center mt-3">
                        <div>
                            <h1 class="page-title-main">Candidatures : ${offre.titre}</h1>
                            <p class="page-subtitle">Gérez les talents qui ont postulé à cette offre</p>
                        </div>
                        <span class="count-badge-header">
                            <i class="bi bi-people me-2"></i> ${offre.applications.size()} Candidat(s)
                        </span>
                    </div>
                </div>
            </div>

            <div class="container pb-5">
                <div class="row">
                    <div class="col-lg-10 mx-auto">

                        <c:forEach items="${offre.applications}" var="app">
                            <div class="candidate-card-enhanced">
                                <div class="d-flex gap-4">
                                    <div class="flex-shrink-0">
                                        <c:choose>
                                            <c:when test="${not empty app.candidate.photo}">
                                                <img src="${pageContext.request.contextPath}/uploads/${app.candidate.photo}"
                                                    class="candidate-avatar" alt="Photo">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="https://ui-avatars.com/api/?name=${app.candidate.prenom}+${app.candidate.nom}&background=6366f1&color=fff&size=80"
                                                    class="candidate-avatar" alt="Avatar">
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div class="flex-grow-1">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div>
                                                <h4 class="candidate-name">
                                                    ${app.candidate.prenom} ${app.candidate.nom}
                                                </h4>
                                                <p class="candidate-email mb-0">
                                                    <i class="bi bi-envelope me-1"></i> ${app.candidate.email}
                                                </p>

                                                <div class="action-links">
                                                    <a href="${pageContext.request.contextPath}/entreprise/candidate/profile?id=${app.candidate.id}"
                                                        class="action-link action-link-profile">
                                                        <i class="bi bi-eye"></i> Voir le profil
                                                    </a>
                                                    <a href="${pageContext.request.contextPath}/entreprise/chat?with=${app.candidate.id}"
                                                        class="action-link action-link-message">
                                                        <i class="bi bi-chat-dots"></i> Envoyer un message
                                                    </a>
                                                </div>
                                            </div>

                                            <span class="date-badge">
                                                <i class="bi bi-calendar3 me-1"></i> ${app.dateCandidature}
                                            </span>
                                        </div>
                                    </div>
                                </div>

                                <div class="motivation-box-enhanced">
                                    <p class="motivation-text mb-0">${app.lettreMotivation}</p>
                                </div>

                                <div class="card-footer-actions">
                                    <div>
                                        <c:if test="${not empty app.cv}">
                                            <a href="${pageContext.request.contextPath}/uploads/cv/${app.cv}"
                                                target="_blank" class="btn btn-download-cv">
                                                <i class="bi bi-file-earmark-pdf me-2"></i> Télécharger le CV
                                            </a>
                                        </c:if>
                                        <c:if test="${empty app.cv}">
                                            <span class="text-muted fst-italic">
                                                <i class="bi bi-file-earmark-x me-1"></i> Pas de CV joint
                                            </span>
                                        </c:if>
                                    </div>

                                    <a href="mailto:${app.candidate.email}" class="external-email-link">
                                        <i class="bi bi-envelope me-1"></i> Envoyer un email externe <i
                                            class="bi bi-box-arrow-up-right ms-1"></i>
                                    </a>
                                </div>
                            </div>
                        </c:forEach>

                        <c:if test="${empty offre.applications}">
                            <div class="empty-state-box">
                                <div class="empty-icon">
                                    <img src="https://cdn-icons-png.flaticon.com/512/7486/7486754.png" alt="Empty">
                                </div>
                                <h4 class="text-muted mb-2">Aucune candidature reçue</h4>
                                <p class="text-secondary mb-4">Dès qu'un candidat postulera, il apparaîtra ici.</p>
                                <a href="../dashboard" class="btn btn-primary rounded-pill px-4">
                                    <i class="bi bi-arrow-left me-2"></i> Retour au Dashboard
                                </a>
                            </div>
                        </c:if>

                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>