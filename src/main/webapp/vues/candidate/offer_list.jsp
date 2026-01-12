<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Offres d'emploi | Espace De Recrutement</title>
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

                @keyframes gradientShift {
                    0% {
                        background-position: 0% 50%;
                    }

                    50% {
                        background-position: 100% 50%;
                    }

                    100% {
                        background-position: 0% 50%;
                    }
                }

                @keyframes float {

                    0%,
                    100% {
                        transform: translateY(0);
                    }

                    50% {
                        transform: translateY(-10px);
                    }
                }

                .page-header-premium {
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 40%, #f093fb 100%);
                    background-size: 300% 300%;
                    animation: gradientShift 8s ease infinite;
                    padding: 40px 0;
                    margin-bottom: 40px;
                    position: relative;
                    overflow: hidden;
                }

                .page-header-premium::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.1'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
                }

                .page-header-premium h1 {
                    color: white;
                    font-weight: 800;
                    font-size: 2rem;
                    margin: 0;
                    position: relative;
                    z-index: 1;
                }

                .page-header-premium p {
                    color: rgba(255, 255, 255, 0.9);
                    margin: 8px 0 0;
                    position: relative;
                    z-index: 1;
                }

                .feed-container {
                    max-width: 900px;
                    margin: 0 auto;
                }

                .job-card-enhanced {
                    background: white;
                    border-radius: 20px;
                    padding: 28px;
                    margin-bottom: 24px;
                    border: 1px solid rgba(226, 232, 240, 0.8);
                    position: relative;
                    overflow: hidden;
                    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.03);
                }

                .job-card-enhanced::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 5px;
                    height: 100%;
                    background: linear-gradient(180deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
                    transform: scaleY(0);
                    transition: transform 0.4s ease;
                    border-radius: 5px 0 0 5px;
                }

                .job-card-enhanced:hover {
                    transform: translateY(-6px) translateX(4px);
                    box-shadow: 0 24px 50px rgba(99, 102, 241, 0.15);
                    border-color: #c7d2fe;
                }

                .job-card-enhanced:hover::before {
                    transform: scaleY(1);
                }

                .company-logo-premium {
                    width: 70px;
                    height: 70px;
                    border-radius: 16px;
                    object-fit: contain;
                    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
                    transition: all 0.3s ease;
                    background: white;
                }

                .company-logo-premium.placeholder {
                    background: linear-gradient(135deg, #6366f1, #8b5cf6);
                    object-fit: cover;
                }

                .job-card-enhanced:hover .company-logo-premium {
                    transform: scale(1.08) rotate(-3deg);
                    box-shadow: 0 12px 30px rgba(99, 102, 241, 0.25);
                }

                .job-title-premium {
                    color: #1e293b;
                    font-weight: 700;
                    font-size: 1.25rem;
                    text-decoration: none;
                    transition: color 0.2s;
                }

                .job-title-premium:hover {
                    color: #6366f1;
                }

                .company-name-text {
                    font-size: 1rem;
                    color: #475569;
                    font-weight: 600;
                    margin-bottom: 8px;
                }

                .job-meta-row {
                    display: flex;
                    flex-wrap: wrap;
                    gap: 12px;
                    margin-bottom: 16px;
                }

                .meta-badge {
                    display: inline-flex;
                    align-items: center;
                    gap: 6px;
                    padding: 6px 14px;
                    border-radius: 20px;
                    font-size: 0.85rem;
                    font-weight: 500;
                }

                .meta-badge-location {
                    background: linear-gradient(135deg, #ecfdf5 0%, #d1fae5 100%);
                    color: #059669;
                }

                .meta-badge-contract {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    color: white;
                }

                .meta-badge-salary {
                    background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
                    color: #b45309;
                }

                .job-description-text {
                    font-size: 0.95rem;
                    color: #64748b;
                    line-height: 1.7;
                    display: -webkit-box;
                    -webkit-line-clamp: 2;
                    line-clamp: 2;
                    -webkit-box-orient: vertical;
                    overflow: hidden;
                    margin-bottom: 20px;
                }

                .job-footer {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding-top: 16px;
                    border-top: 1px solid #f1f5f9;
                }

                .job-date {
                    font-size: 0.85rem;
                    color: #94a3b8;
                }

                .btn-apply-premium {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    border: none;
                    padding: 10px 24px;
                    border-radius: 25px;
                    color: white;
                    font-weight: 600;
                    transition: all 0.3s ease;
                    box-shadow: 0 6px 20px rgba(99, 102, 241, 0.3);
                }

                .btn-apply-premium:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 10px 30px rgba(99, 102, 241, 0.4);
                    color: white;
                }

                .btn-contact-premium {
                    background: white;
                    border: 2px solid #e0e7ff;
                    padding: 10px 20px;
                    border-radius: 25px;
                    color: #6366f1;
                    font-weight: 600;
                    transition: all 0.3s ease;
                }

                .btn-contact-premium:hover {
                    background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 100%);
                    border-color: #c7d2fe;
                    color: #4f46e5;
                }

                .empty-state-box {
                    text-align: center;
                    padding: 80px 40px;
                    background: white;
                    border-radius: 24px;
                    border: 2px dashed #c7d2fe;
                }

                .empty-icon-wrapper {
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

                .empty-icon-wrapper i {
                    font-size: 2.5rem;
                    color: #6366f1;
                }

                .success-alert-premium {
                    background: linear-gradient(135deg, #ecfdf5 0%, #d1fae5 100%);
                    border: none;
                    border-left: 5px solid #10b981;
                    border-radius: 16px;
                    padding: 20px 24px;
                    margin-bottom: 24px;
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
                            style="background: linear-gradient(135deg, #6366f1, #8b5cf6); -webkit-background-clip: text; background-clip: text; -webkit-text-fill-color: transparent; font-size: 1.3rem;">
                            Espace De Recrutement
                        </span>
                    </a>

                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                        <span class="navbar-toggler-icon"></span>
                    </button>

                    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                        <ul class="navbar-nav align-items-center gap-2">
                            <li class="nav-item">
                                <a class="nav-link px-3 py-2 rounded-pill active"
                                    href="${pageContext.request.contextPath}/candidate/offers"
                                    style="background: linear-gradient(135deg, #f0f4ff, #e0e7ff); color: #6366f1;">
                                    <i class="bi bi-briefcase me-1"></i> Offres
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link px-3 py-2 rounded-pill"
                                    href="${pageContext.request.contextPath}/candidate/profile">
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

            <div class="page-header-premium" style="margin-top: 56px;">
                <div class="container">
                    <h1><i class="bi bi-stars me-2"></i> Opportunités pour vous</h1>
                    <p>Découvrez les meilleures offres adaptées à votre profil</p>
                </div>
            </div>

            <div class="container" style="margin-bottom: 60px;">
                <div class="feed-container">
                    <c:if test="${param.msg == 'applied'}">
                        <div class="success-alert-premium d-flex align-items-center gap-3">
                            <i class="bi bi-check-circle-fill text-success" style="font-size: 1.5rem;"></i>
                            <div>
                                <strong class="text-success">Félicitations !</strong><br>
                                <span class="text-muted">Votre candidature a été envoyée avec succès.</span>
                            </div>
                        </div>
                    </c:if>

                    <c:forEach items="${offres}" var="offre" varStatus="loop">
                        <div class="job-card-enhanced">
                            <div class="d-flex gap-4">
                                <div class="flex-shrink-0">
                                    <c:choose>
                                        <c:when test="${not empty offre.entreprise.logo}">
                                            <img src="${pageContext.request.contextPath}/uploads/<c:out value='${offre.entreprise.logo}'/>"
                                                class="company-logo-premium" alt="Logo entreprise">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://ui-avatars.com/api/?name=<c:out value='${offre.entreprise.nomEntreprise}'/>&amp;background=6366f1&amp;color=fff&amp;size=70&amp;font-size=0.35&amp;bold=true"
                                                class="company-logo-premium placeholder" alt="Avatar entreprise">
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <div class="flex-grow-1">
                                    <a href="${pageContext.request.contextPath}/candidate/apply?id=${offre.id}"
                                        class="job-title-premium">
                                        <c:out value="${offre.titre}" />
                                    </a>
                                    <div class="company-name-text">
                                        <c:out value="${offre.entreprise.nomEntreprise}" />
                                    </div>

                                    <div class="job-meta-row">
                                        <span class="meta-badge meta-badge-location">
                                            <i class="bi bi-geo-alt-fill"></i>
                                            <c:out value="${offre.localisation}" />
                                        </span>
                                        <span class="meta-badge meta-badge-contract">
                                            <c:out value="${offre.typeContrat}" />
                                        </span>
                                        <c:if test="${not empty offre.salaire}">
                                            <span class="meta-badge meta-badge-salary">
                                                <i class="bi bi-currency-dollar"></i>
                                                <c:out value="${offre.salaire}" /> DH
                                            </span>
                                        </c:if>
                                    </div>

                                    <div class="job-description-text">
                                        <c:out value="${offre.description}" />
                                    </div>

                                    <div class="job-footer">
                                        <span class="job-date">
                                            <i class="bi bi-calendar3 me-1"></i>
                                            Publié le
                                            <c:out value="${offre.datePublication}" />
                                        </span>

                                        <div class="d-flex gap-2">
                                            <a href="${pageContext.request.contextPath}/candidate/chat?with=${offre.entreprise.id}"
                                                class="btn btn-contact-premium">
                                                <i class="bi bi-chat-dots me-1"></i> Contacter
                                            </a>
                                            <a href="${pageContext.request.contextPath}/candidate/apply?id=${offre.id}"
                                                class="btn btn-apply-premium">
                                                <i class="bi bi-send me-1"></i> Postuler
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>

                    <c:if test="${empty offres}">
                        <div class="empty-state-box">
                            <div class="empty-icon-wrapper">
                                <i class="bi bi-inbox"></i>
                            </div>
                            <h4 class="text-muted mb-3">Aucune offre disponible</h4>
                            <p class="text-secondary">Revenez plus tard pour découvrir les meilleures opportunités.
                            </p>
                        </div>
                    </c:if>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>