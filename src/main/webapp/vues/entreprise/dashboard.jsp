<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Espace Recruteur | Espace De Recrutement</title>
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

                .company-sidebar {
                    background: linear-gradient(180deg, #1e1b4b 0%, #312e81 50%, #3730a3 100%);
                    border-radius: 24px;
                    padding: 28px;
                    color: white;
                    position: sticky;
                    top: 80px;
                }

                .company-logo-wrapper {
                    background: linear-gradient(135deg, #667eea 0%, #f093fb 100%);
                    padding: 5px;
                    border-radius: 20px;
                    display: inline-block;
                    margin-bottom: 20px;
                    box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
                }

                .company-logo-wrapper img {
                    width: 90px;
                    height: 90px;
                    border-radius: 16px;
                    object-fit: contain;
                    background: white;
                }

                .company-name-text {
                    font-size: 1.4rem;
                    font-weight: 800;
                    margin-bottom: 8px;
                }

                .company-address-text {
                    font-size: 0.9rem;
                    opacity: 0.8;
                    margin-bottom: 20px;
                }

                .sidebar-stat-box {
                    background: rgba(255, 255, 255, 0.1);
                    border-radius: 16px;
                    padding: 16px 20px;
                    margin-top: 16px;
                    backdrop-filter: blur(10px);
                }

                .sidebar-stat-label {
                    font-size: 0.85rem;
                    opacity: 0.8;
                }

                .sidebar-stat-value {
                    font-size: 1.8rem;
                    font-weight: 800;
                    background: linear-gradient(135deg, #a5b4fc 0%, #c4b5fd 100%);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                    background-clip: text;
                }

                .btn-edit-company {
                    background: rgba(255, 255, 255, 0.15);
                    border: 1px solid rgba(255, 255, 255, 0.3);
                    color: white;
                    padding: 12px 24px;
                    border-radius: 30px;
                    font-weight: 600;
                    transition: all 0.3s ease;
                    width: 100%;
                    margin-top: 20px;
                }

                .btn-edit-company:hover {
                    background: white;
                    color: #312e81;
                }

                .page-title-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 28px;
                }

                .page-title {
                    font-size: 1.6rem;
                    font-weight: 800;
                    color: #1e293b;
                }

                .btn-new-offer {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    border: none;
                    padding: 14px 28px;
                    border-radius: 30px;
                    color: white;
                    font-weight: 700;
                    transition: all 0.3s ease;
                    box-shadow: 0 8px 24px rgba(99, 102, 241, 0.3);
                }

                .btn-new-offer:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 12px 35px rgba(99, 102, 241, 0.4);
                    color: white;
                }

                .offer-card-enhanced {
                    background: white;
                    border-radius: 20px;
                    padding: 26px;
                    margin-bottom: 20px;
                    border: 1px solid #e2e8f0;
                    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                    position: relative;
                    overflow: hidden;
                }

                .offer-card-enhanced::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 5px;
                    height: 100%;
                    background: linear-gradient(180deg, #6366f1 0%, #8b5cf6 50%, #a855f7 100%);
                    transform: scaleY(0);
                    transition: transform 0.4s ease;
                }

                .offer-card-enhanced:hover {
                    transform: translateY(-4px) translateX(4px);
                    box-shadow: 0 20px 50px rgba(99, 102, 241, 0.12);
                    border-color: #c7d2fe;
                }

                .offer-card-enhanced:hover::before {
                    transform: scaleY(1);
                }

                .offer-title-link {
                    font-size: 1.15rem;
                    font-weight: 700;
                    color: #1e293b;
                    text-decoration: none;
                }

                .offer-title-link:hover {
                    color: #6366f1;
                }

                .offer-meta-text {
                    font-size: 0.9rem;
                    color: #64748b;
                    margin-top: 6px;
                }

                .offer-badges-row {
                    display: flex;
                    gap: 10px;
                    margin-top: 12px;
                }

                .offer-badge {
                    padding: 6px 14px;
                    border-radius: 20px;
                    font-size: 0.8rem;
                    font-weight: 600;
                }

                .offer-badge-contract {
                    background: linear-gradient(135deg, #e0e7ff 0%, #c7d2fe 100%);
                    color: #4338ca;
                }

                .offer-badge-salary {
                    background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
                    color: #b45309;
                }

                .candidatures-link {
                    color: #6366f1;
                    font-weight: 700;
                    text-decoration: none;
                    font-size: 1rem;
                }

                .candidatures-link:hover {
                    color: #4f46e5;
                    text-decoration: underline;
                }

                .action-dropdown-btn {
                    width: 42px;
                    height: 42px;
                    border-radius: 12px;
                    border: none;
                    background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 100%);
                    color: #6366f1;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.2rem;
                    transition: all 0.3s ease;
                }

                .action-dropdown-btn:hover {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    color: white;
                    transform: rotate(90deg);
                }

                .interview-alert {
                    background: linear-gradient(135deg, #ecfdf5 0%, #d1fae5 100%);
                    border: none;
                    border-radius: 20px;
                    padding: 24px;
                    margin-bottom: 28px;
                    border-left: 5px solid #10b981;
                }

                .interview-alert h5 {
                    color: #065f46;
                    font-weight: 700;
                }

                .interview-mini-card {
                    background: white;
                    border-radius: 16px;
                    padding: 16px;
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
                }

                .empty-offers-box {
                    text-align: center;
                    padding: 60px 40px;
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

                .empty-icon-wrapper img {
                    width: 60px;
                    opacity: 0.7;
                }

                .success-alert-box {
                    background: linear-gradient(135deg, #ecfdf5 0%, #d1fae5 100%);
                    border: none;
                    border-left: 5px solid #10b981;
                    border-radius: 16px;
                    padding: 16px 24px;
                    margin-bottom: 24px;
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom fixed-top shadow-sm">
                <div class="container">
                    <a class="navbar-brand fw-bold d-flex align-items-center gap-2" href="#">
                        <span style="font-size: 1.5rem;">🏢</span>
                        <span
                            style="background: linear-gradient(135deg, #6366f1, #8b5cf6); -webkit-background-clip: text; -webkit-text-fill-color: transparent; font-size: 1.3rem;">
                            Espace De Recrutement
                        </span>
                        <span class="badge bg-dark ms-2" style="font-size: 0.7rem;">RECRUTEUR</span>
                    </a>

                    <div class="d-flex align-items-center gap-3">
                        <span class="d-none d-md-block text-muted">
                            <small>Connecté en tant que</small> <strong
                                class="text-dark">${entreprise.nomEntreprise}</strong>
                        </span>
                        <a href="messages" class="btn btn-light btn-sm rounded-pill position-relative"
                            title="Messagerie">
                            <i class="bi bi-chat-left-text"></i>
                            <c:if test="${not empty unreadCount and unreadCount > 0}">
                                <span
                                    class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                    ${unreadCount}
                                </span>
                            </c:if>
                        </a>
                        <a href="${pageContext.request.contextPath}/auth?action=logout"
                            class="btn btn-outline-danger btn-sm rounded-pill px-3">
                            <i class="bi bi-box-arrow-right"></i> Déconnexion
                        </a>
                    </div>
                </div>
            </nav>

            <div class="container" style="margin-top: 90px; margin-bottom: 50px;">
                <div class="row">

                    <!-- LEFT SIDEBAR -->
                    <div class="col-lg-3 mb-4">
                        <div class="company-sidebar text-center">
                            <div class="company-logo-wrapper">
                                <c:choose>
                                    <c:when test="${not empty entreprise.logo}">
                                        <img src="${pageContext.request.contextPath}/uploads/${entreprise.logo}"
                                            alt="Logo">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="https://ui-avatars.com/api/?name=${entreprise.nomEntreprise}&background=ffffff&color=6366f1&size=90&font-size=0.35&bold=true"
                                            alt="Logo">
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <h4 class="company-name-text">${entreprise.nomEntreprise}</h4>
                            <p class="company-address-text">
                                <i class="bi bi-geo-alt me-1"></i>
                                ${entreprise.adresse != null ? entreprise.adresse : 'Siège non renseigné'}
                            </p>

                            <div class="sidebar-stat-box">
                                <div class="sidebar-stat-label">Offres actives</div>
                                <div class="sidebar-stat-value">${entreprise.offres.size()}</div>
                            </div>

                            <a href="profile/edit" class="btn btn-edit-company">
                                <i class="bi bi-pencil-square me-2"></i> Modifier la page
                            </a>
                        </div>
                    </div>

                    <!-- MAIN CONTENT -->
                    <div class="col-lg-9">

                        <div class="page-title-row">
                            <h2 class="page-title">
                                <i class="bi bi-briefcase me-2 text-primary"></i> Gestion des offres
                            </h2>
                            <a href="offer/new" class="btn btn-new-offer">
                                <i class="bi bi-plus-lg me-2"></i> Publier une offre
                            </a>
                        </div>

                        <c:if test="${not empty param.msg}">
                            <div class="success-alert-box d-flex align-items-center gap-3">
                                <i class="bi bi-check-circle-fill text-success" style="font-size: 1.5rem;"></i>
                                <span class="text-success fw-bold">Action effectuée avec succès !</span>
                            </div>
                        </c:if>

                        <!-- INTERVIEWS SECTION -->
                        <c:if test="${not empty interviews}">
                            <div class="interview-alert">
                                <h5><i class="bi bi-calendar-check me-2"></i> Prochains Entretiens</h5>
                                <hr style="border-color: #a7f3d0;">
                                <div class="row">
                                    <c:forEach items="${interviews}" var="intv">
                                        <div class="col-md-6 mb-3">
                                            <div class="interview-mini-card">
                                                <strong class="d-block mb-1">${intv.application.candidate.prenom}
                                                    ${intv.application.candidate.nom}</strong>
                                                <small class="text-muted">
                                                    Pour : ${intv.application.offer.titre}<br>
                                                    <i class="bi bi-calendar3"></i> ${intv.dateHeure}<br>
                                                    <i class="bi bi-link-45deg"></i> <a href="${intv.lienOuLieu}"
                                                        target="_blank">${intv.lienOuLieu}</a>
                                                </small>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:if>

                        <!-- OFFERS LIST -->
                        <c:forEach items="${entreprise.offres}" var="offre">
                            <div class="offer-card-enhanced">
                                <div class="row align-items-center">
                                    <div class="col-md-7 mb-3 mb-md-0">
                                        <a href="offer/applications?id=${offre.id}" class="offer-title-link">
                                            ${offre.titre}
                                        </a>
                                        <div class="offer-meta-text">
                                            <i class="bi bi-calendar3 me-1"></i> Publiée le ${offre.datePublication}
                                            <span class="mx-2">•</span>
                                            <i class="bi bi-geo-alt me-1"></i> ${offre.localisation}
                                        </div>
                                        <div class="offer-badges-row">
                                            <span class="offer-badge offer-badge-contract">${offre.typeContrat}</span>
                                            <span class="offer-badge offer-badge-salary">
                                                <i class="bi bi-currency-dollar"></i> ${offre.salaire} DH
                                            </span>
                                        </div>
                                    </div>

                                    <div class="col-md-5">
                                        <div class="d-flex justify-content-md-end align-items-center gap-3">
                                            <a href="offer/applications?id=${offre.id}" class="candidatures-link">
                                                <i class="bi bi-people me-1"></i> ${offre.applications.size()}
                                                Candidature(s)
                                            </a>

                                            <div class="dropdown">
                                                <button class="action-dropdown-btn" type="button"
                                                    data-bs-toggle="dropdown">
                                                    <i class="bi bi-gear"></i>
                                                </button>
                                                <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0">
                                                    <li>
                                                        <a class="dropdown-item py-2" href="offer/edit?id=${offre.id}">
                                                            <i class="bi bi-pencil me-2 text-primary"></i> Modifier
                                                        </a>
                                                    </li>
                                                    <li>
                                                        <hr class="dropdown-divider">
                                                    </li>
                                                    <li>
                                                        <a class="dropdown-item py-2 text-danger"
                                                            href="offer/delete?id=${offre.id}"
                                                            onclick="return confirm('Voulez-vous vraiment supprimer cette offre ? Les candidatures associées seront perdues.');">
                                                            <i class="bi bi-trash me-2"></i> Supprimer
                                                        </a>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>

                        <c:if test="${empty entreprise.offres}">
                            <div class="empty-offers-box">
                                <div class="empty-icon-wrapper">
                                    <img src="https://cdn-icons-png.flaticon.com/512/7486/7486747.png" alt="Empty">
                                </div>
                                <h4 class="text-muted mb-2">Aucune offre active</h4>
                                <p class="text-secondary mb-4">Commencez à recruter les meilleurs talents dès
                                    aujourd'hui.</p>
                                <a href="offer/new" class="btn btn-primary rounded-pill px-4">
                                    <i class="bi bi-plus-lg me-2"></i> Créer votre première offre
                                </a>
                            </div>
                        </c:if>

                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>