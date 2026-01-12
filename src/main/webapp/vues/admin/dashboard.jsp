<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Admin Dashboard - Espace De Recrutement</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            <style>
                body {
                    font-family: 'Inter', sans-serif;
                    background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 50%, #312e81 100%);
                    min-height: 100vh;
                    padding-top: 80px;
                }

                .admin-navbar {
                    background: rgba(15, 23, 42, 0.95) !important;
                    backdrop-filter: blur(20px);
                    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                }

                .admin-brand {
                    color: white !important;
                    font-weight: 800;
                    font-size: 1.3rem;
                }

                .admin-brand i {
                    background: linear-gradient(135deg, #6366f1, #a855f7);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                .admin-avatar {
                    width: 40px;
                    height: 40px;
                    border-radius: 12px;
                    border: 2px solid rgba(255, 255, 255, 0.2);
                }

                .page-header {
                    margin-bottom: 32px;
                }

                .page-title {
                    color: white;
                    font-size: 1.8rem;
                    font-weight: 800;
                    display: flex;
                    align-items: center;
                    gap: 12px;
                }

                .page-title i {
                    background: linear-gradient(135deg, #6366f1, #a855f7);
                    -webkit-background-clip: text;
                    -webkit-text-fill-color: transparent;
                }

                /* Stats Grid */
                .stats-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                    gap: 20px;
                    margin-bottom: 32px;
                }

                .stat-card-dark {
                    background: rgba(255, 255, 255, 0.05);
                    backdrop-filter: blur(20px);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 20px;
                    padding: 24px;
                    transition: all 0.4s ease;
                }

                .stat-card-dark:hover {
                    background: rgba(255, 255, 255, 0.08);
                    transform: translateY(-6px);
                    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
                }

                .stat-icon-wrapper {
                    width: 56px;
                    height: 56px;
                    border-radius: 16px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.5rem;
                    margin-bottom: 16px;
                }

                .stat-icon-blue {
                    background: linear-gradient(135deg, #3b82f6 0%, #60a5fa 100%);
                    color: white;
                    box-shadow: 0 8px 24px rgba(59, 130, 246, 0.4);
                }

                .stat-icon-purple {
                    background: linear-gradient(135deg, #8b5cf6 0%, #a855f7 100%);
                    color: white;
                    box-shadow: 0 8px 24px rgba(139, 92, 246, 0.4);
                }

                .stat-icon-yellow {
                    background: linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%);
                    color: white;
                    box-shadow: 0 8px 24px rgba(245, 158, 11, 0.4);
                }

                .stat-icon-green {
                    background: linear-gradient(135deg, #10b981 0%, #34d399 100%);
                    color: white;
                    box-shadow: 0 8px 24px rgba(16, 185, 129, 0.4);
                }

                .stat-value {
                    font-size: 2.2rem;
                    font-weight: 800;
                    color: white;
                    margin-bottom: 4px;
                }

                .stat-label {
                    color: rgba(255, 255, 255, 0.6);
                    font-size: 0.9rem;
                    font-weight: 500;
                }

                /* Main Card */
                .main-card {
                    background: rgba(255, 255, 255, 0.03);
                    backdrop-filter: blur(20px);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 24px;
                    overflow: hidden;
                }

                /* Premium Tabs */
                .nav-tabs-dark {
                    background: rgba(255, 255, 255, 0.03);
                    border: none;
                    padding: 8px;
                    gap: 8px;
                }

                .nav-tabs-dark .nav-link {
                    border: none;
                    border-radius: 12px;
                    padding: 14px 24px;
                    color: rgba(255, 255, 255, 0.6);
                    font-weight: 600;
                    transition: all 0.3s ease;
                }

                .nav-tabs-dark .nav-link:hover {
                    background: rgba(255, 255, 255, 0.05);
                    color: white;
                }

                .nav-tabs-dark .nav-link.active {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    color: white;
                    box-shadow: 0 8px 24px rgba(99, 102, 241, 0.4);
                }

                .nav-tabs-dark .nav-link .badge {
                    background: rgba(255, 255, 255, 0.2);
                    color: white;
                    font-size: 0.7rem;
                    padding: 4px 8px;
                    margin-left: 8px;
                }

                .nav-tabs-dark .nav-link.active .badge {
                    background: rgba(255, 255, 255, 0.3);
                }

                /* Tab content */
                .tab-content-dark {
                    background: rgba(255, 255, 255, 0.02);
                    padding: 24px;
                }

                /* Premium Table */
                .table-dark-custom {
                    color: rgba(255, 255, 255, 0.9);
                    margin: 0;
                }

                .table-dark-custom thead {
                    background: rgba(99, 102, 241, 0.2);
                }

                .table-dark-custom thead th {
                    color: #a5b4fc;
                    font-weight: 600;
                    text-transform: uppercase;
                    font-size: 0.8rem;
                    letter-spacing: 0.5px;
                    padding: 16px 20px;
                    border: none;
                }

                .table-dark-custom tbody tr {
                    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                    transition: all 0.3s ease;
                }

                .table-dark-custom tbody tr:hover {
                    background: rgba(99, 102, 241, 0.1);
                }

                .table-dark-custom tbody td {
                    padding: 16px 20px;
                    vertical-align: middle;
                    border: none;
                }

                .badge-approved {
                    background: linear-gradient(135deg, #10b981 0%, #34d399 100%);
                    color: white;
                    padding: 6px 14px;
                    border-radius: 20px;
                    font-weight: 600;
                    font-size: 0.75rem;
                }

                .badge-pending {
                    background: linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%);
                    color: #1e1b4b;
                    padding: 6px 14px;
                    border-radius: 20px;
                    font-weight: 600;
                    font-size: 0.75rem;
                }

                .badge-info-dark {
                    background: rgba(99, 102, 241, 0.2);
                    color: #a5b4fc;
                    padding: 6px 14px;
                    border-radius: 20px;
                    font-weight: 600;
                    font-size: 0.75rem;
                }

                .btn-approve {
                    background: linear-gradient(135deg, #10b981 0%, #34d399 100%);
                    border: none;
                    color: white;
                    padding: 8px 18px;
                    border-radius: 20px;
                    font-weight: 600;
                    font-size: 0.85rem;
                    transition: all 0.3s ease;
                }

                .btn-approve:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 8px 20px rgba(16, 185, 129, 0.4);
                    color: white;
                }

                .btn-delete-dark {
                    background: rgba(239, 68, 68, 0.2);
                    border: 1px solid rgba(239, 68, 68, 0.3);
                    color: #fca5a5;
                    padding: 8px 18px;
                    border-radius: 20px;
                    font-weight: 600;
                    font-size: 0.85rem;
                    transition: all 0.3s ease;
                }

                .btn-delete-dark:hover {
                    background: linear-gradient(135deg, #ef4444 0%, #f87171 100%);
                    color: white;
                }

                /* Interviews Section */
                .interview-section-card {
                    background: rgba(255, 255, 255, 0.03);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 20px;
                    overflow: hidden;
                }

                .interview-header-pending {
                    background: linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%);
                    color: #1e1b4b;
                    padding: 20px 24px;
                    font-weight: 700;
                    font-size: 1rem;
                }

                .interview-header-scheduled {
                    background: linear-gradient(135deg, #10b981 0%, #34d399 100%);
                    color: white;
                    padding: 20px 24px;
                    font-weight: 700;
                    font-size: 1rem;
                }

                .interview-list-item {
                    background: rgba(255, 255, 255, 0.02);
                    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                    padding: 16px 24px;
                    transition: all 0.3s ease;
                }

                .interview-list-item:hover {
                    background: rgba(99, 102, 241, 0.1);
                }

                .btn-plan {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    border: none;
                    color: white;
                    padding: 8px 18px;
                    border-radius: 20px;
                    font-weight: 600;
                    font-size: 0.85rem;
                }

                .btn-plan:hover {
                    box-shadow: 0 8px 20px rgba(99, 102, 241, 0.4);
                    color: white;
                }

                .scheduled-badge {
                    background: rgba(255, 255, 255, 0.1);
                    padding: 6px 12px;
                    border-radius: 8px;
                    font-size: 0.8rem;
                    color: rgba(255, 255, 255, 0.8);
                }

                /* Empty state */
                .empty-state-dark {
                    text-align: center;
                    padding: 60px 40px;
                    color: rgba(255, 255, 255, 0.5);
                }

                .empty-state-dark i {
                    font-size: 3rem;
                    color: rgba(99, 102, 241, 0.5);
                    margin-bottom: 16px;
                }

                /* Modal Dark */
                .modal-content-dark {
                    background: linear-gradient(135deg, #1e1b4b 0%, #312e81 100%);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 20px;
                }

                .modal-header-dark {
                    background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                    border: none;
                    padding: 24px;
                    border-radius: 20px 20px 0 0;
                }

                .modal-header-dark .modal-title {
                    color: white;
                    font-weight: 700;
                }

                .modal-header-dark .btn-close {
                    filter: brightness(0) invert(1);
                }

                .modal-body-dark {
                    padding: 28px;
                    color: white;
                }

                .modal-body-dark .form-label {
                    color: rgba(255, 255, 255, 0.8);
                    font-weight: 600;
                }

                .modal-body-dark .form-control {
                    background: rgba(255, 255, 255, 0.05);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    color: white;
                    border-radius: 12px;
                }

                .modal-body-dark .form-control:focus {
                    background: rgba(255, 255, 255, 0.08);
                    border-color: #6366f1;
                    box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.3);
                }

                .modal-footer-dark {
                    border-top: 1px solid rgba(255, 255, 255, 0.1);
                    padding: 20px 28px;
                }
            </style>
        </head>

        <body>
            <nav class="navbar navbar-expand-lg admin-navbar fixed-top">
                <div class="container">
                    <a class="navbar-brand admin-brand" href="#">
                        <i class="bi bi-gear-fill me-2"></i> Espace De Recrutement
                        <span class="badge bg-danger ms-2" style="font-size: 0.7rem;">ADMIN</span>
                    </a>
                    <div class="d-flex align-items-center gap-3">
                        <div class="d-flex align-items-center gap-2">
                            <img src="https://ui-avatars.com/api/?name=Admin&background=6366f1&color=fff&size=40"
                                class="admin-avatar" alt="Admin">
                            <span class="text-white fw-bold" style="font-size: 0.9rem;">Administrateur</span>
                        </div>
                        <a href="${pageContext.request.contextPath}/auth?action=logout"
                            class="btn btn-outline-light btn-sm rounded-pill px-3">
                            <i class="bi bi-box-arrow-right"></i> Déconnexion
                        </a>
                    </div>
                </div>
            </nav>

            <div class="container" style="margin-top: 30px;">

                <!-- Page Header -->
                <div class="page-header">
                    <h1 class="page-title">
                        <i class="bi bi-speedometer2"></i> Tableau de Bord Admin
                    </h1>
                </div>

                <!-- Stats Grid -->
                <div class="stats-grid">
                    <div class="stat-card-dark">
                        <div class="stat-icon-wrapper stat-icon-blue">
                            <i class="bi bi-building"></i>
                        </div>
                        <div class="stat-value">${entreprises.size()}</div>
                        <div class="stat-label">Entreprises</div>
                    </div>
                    <div class="stat-card-dark">
                        <div class="stat-icon-wrapper stat-icon-purple">
                            <i class="bi bi-people"></i>
                        </div>
                        <div class="stat-value">${candidats.size()}</div>
                        <div class="stat-label">Candidats</div>
                    </div>
                    <div class="stat-card-dark">
                        <div class="stat-icon-wrapper stat-icon-yellow">
                            <i class="bi bi-chat-square-text"></i>
                        </div>
                        <div class="stat-value">${pendingMessages.size()}</div>
                        <div class="stat-label">Messages en attente</div>
                    </div>
                    <div class="stat-card-dark">
                        <div class="stat-icon-wrapper stat-icon-green">
                            <i class="bi bi-calendar-check"></i>
                        </div>
                        <div class="stat-value">${interviews.size()}</div>
                        <div class="stat-label">Entretiens programmés</div>
                    </div>
                </div>

                <!-- Main Card with Tabs -->
                <div class="main-card">
                    <ul class="nav nav-tabs nav-tabs-dark" id="myTab" role="tablist">
                        <li class="nav-item" role="presentation">
                            <button class="nav-link active" id="ent-tab" data-bs-toggle="tab"
                                data-bs-target="#entreprises" type="button" role="tab">
                                <i class="bi bi-building me-2"></i> Entreprises
                            </button>
                        </li>
                        <li class="nav-item" role="presentation">
                            <button class="nav-link" id="cand-tab" data-bs-toggle="tab" data-bs-target="#candidats"
                                type="button" role="tab">
                                <i class="bi bi-person-badge me-2"></i> Candidats
                            </button>
                        </li>
                        <li class="nav-item" role="presentation">
                            <button class="nav-link" id="msg-tab" data-bs-toggle="tab" data-bs-target="#messages"
                                type="button" role="tab">
                                <i class="bi bi-chat-left-text me-2"></i> Messages
                                <c:if test="${not empty pendingMessages && pendingMessages.size() > 0}">
                                    <span class="badge bg-danger">${pendingMessages.size()}</span>
                                </c:if>
                            </button>
                        </li>
                        <li class="nav-item" role="presentation">
                            <button class="nav-link" id="int-tab" data-bs-toggle="tab" data-bs-target="#interviews"
                                type="button" role="tab">
                                <i class="bi bi-calendar-event me-2"></i> Interviews
                            </button>
                        </li>
                    </ul>

                    <div class="tab-content tab-content-dark" id="myTabContent">

                        <!-- ENTREPRISES TAB -->
                        <div class="tab-pane fade show active" id="entreprises" role="tabpanel">
                            <div class="table-responsive">
                                <table class="table table-dark-custom">
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Nom Entreprise</th>
                                            <th>Email</th>
                                            <th>Adresse</th>
                                            <th>Statut</th>
                                            <th class="text-end">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${entreprises}" var="ent">
                                            <tr>
                                                <td><span class="badge-info-dark">#${ent.id}</span></td>
                                                <td><strong>${ent.nomEntreprise}</strong></td>
                                                <td>${ent.email}</td>
                                                <td>${ent.adresse}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${ent.approved}">
                                                            <span class="badge-approved">✓ Approuvé</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-pending">⏳ En attente</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end">
                                                    <c:if test="${!ent.approved}">
                                                        <form
                                                            action="${pageContext.request.contextPath}/admin/dashboard"
                                                            method="post" class="d-inline">
                                                            <input type="hidden" name="action" value="approve">
                                                            <input type="hidden" name="id" value="${ent.id}">
                                                            <button type="submit" class="btn-approve me-2">
                                                                <i class="bi bi-check-lg me-1"></i> Approuver
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                    <form action="${pageContext.request.contextPath}/admin/dashboard"
                                                        method="post" class="d-inline"
                                                        onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer cette entreprise et toutes ses offres ?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${ent.id}">
                                                        <button type="submit" class="btn-delete-dark">
                                                            <i class="bi bi-trash me-1"></i> Supprimer
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty entreprises}">
                                            <tr>
                                                <td colspan="6" class="empty-state-dark">
                                                    <i class="bi bi-building d-block"></i>
                                                    Aucune entreprise inscrite.
                                                </td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <!-- CANDIDATS TAB -->
                        <div class="tab-pane fade" id="candidats" role="tabpanel">
                            <div class="table-responsive">
                                <table class="table table-dark-custom">
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Nom Complet</th>
                                            <th>Email</th>
                                            <th>Titre Profil</th>
                                            <th>Statut</th>
                                            <th class="text-end">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${candidats}" var="candidat">
                                            <tr>
                                                <td><span class="badge-info-dark">#${candidat.id}</span></td>
                                                <td>
                                                    <div class="d-flex align-items-center gap-2">
                                                        <img src="https://ui-avatars.com/api/?name=${candidat.prenom}+${candidat.nom}&background=6366f1&color=fff&size=32"
                                                            class="rounded-circle" style="width: 32px; height: 32px;">
                                                        ${candidat.prenom} ${candidat.nom}
                                                    </div>
                                                </td>
                                                <td>${candidat.email}</td>
                                                <td><span class="badge-info-dark">${candidat.titreProfil}</span></td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${candidat.approved}">
                                                            <span class="badge-approved">✓ Approuvé</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-pending">⏳ En attente</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end">
                                                    <c:if test="${!candidat.approved}">
                                                        <form
                                                            action="${pageContext.request.contextPath}/admin/dashboard"
                                                            method="post" class="d-inline">
                                                            <input type="hidden" name="action" value="approve">
                                                            <input type="hidden" name="id" value="${candidat.id}">
                                                            <button type="submit" class="btn-approve me-2">
                                                                <i class="bi bi-check-lg me-1"></i> Approuver
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                    <form action="${pageContext.request.contextPath}/admin/dashboard"
                                                        method="post" class="d-inline"
                                                        onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer ce candidat ?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${candidat.id}">
                                                        <button type="submit" class="btn-delete-dark">
                                                            <i class="bi bi-trash me-1"></i> Supprimer
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty candidats}">
                                            <tr>
                                                <td colspan="6" class="empty-state-dark">
                                                    <i class="bi bi-people d-block"></i>
                                                    Aucun candidat inscrit.
                                                </td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <!-- MESSAGES TAB -->
                        <div class="tab-pane fade" id="messages" role="tabpanel">
                            <div class="table-responsive">
                                <table class="table table-dark-custom">
                                    <thead>
                                        <tr>
                                            <th>Expéditeur</th>
                                            <th>Destinataire</th>
                                            <th>Message</th>
                                            <th>Date</th>
                                            <th class="text-end">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${pendingMessages}" var="msg">
                                            <tr>
                                                <td>
                                                    <i class="bi bi-person-circle me-2 text-primary"></i>
                                                    <c:choose>
                                                        <c:when test="${msg.sender.role == 'ENTREPRISE'}">
                                                            ${msg.sender.nomEntreprise}
                                                        </c:when>
                                                        <c:otherwise>
                                                            ${msg.sender.prenom} ${msg.sender.nom}
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <i class="bi bi-arrow-right me-2"></i>
                                                    <c:choose>
                                                        <c:when test="${msg.receiver.role == 'ENTREPRISE'}">
                                                            ${msg.receiver.nomEntreprise}
                                                        </c:when>
                                                        <c:otherwise>
                                                            ${msg.receiver.prenom} ${msg.receiver.nom}
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <div style="max-width: 250px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;"
                                                        title="${msg.contenu}">
                                                        ${msg.contenu}
                                                    </div>
                                                </td>
                                                <td><span class="scheduled-badge">${msg.dateEnvoi}</span></td>
                                                <td class="text-end">
                                                    <form action="${pageContext.request.contextPath}/admin/dashboard"
                                                        method="post" class="d-inline">
                                                        <input type="hidden" name="action" value="approve_message">
                                                        <input type="hidden" name="id" value="${msg.id}">
                                                        <button type="submit" class="btn-approve me-2">
                                                            <i class="bi bi-check-lg me-1"></i> Approuver
                                                        </button>
                                                    </form>
                                                    <form action="${pageContext.request.contextPath}/admin/dashboard"
                                                        method="post" class="d-inline"
                                                        onsubmit="return confirm('Refuser et supprimer le message ?');">
                                                        <input type="hidden" name="action" value="delete_message">
                                                        <input type="hidden" name="id" value="${msg.id}">
                                                        <button type="submit" class="btn-delete-dark">
                                                            <i class="bi bi-x-lg me-1"></i> Refuser
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <c:if test="${empty pendingMessages}">
                                            <tr>
                                                <td colspan="5" class="empty-state-dark">
                                                    <i class="bi bi-chat-square-text d-block"></i>
                                                    Aucun message en attente.
                                                </td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <!-- INTERVIEWS TAB -->
                        <div class="tab-pane fade ${param.tab == 'interviews' ? 'show active' : ''}" id="interviews"
                            role="tabpanel">
                            <div class="row g-4">
                                <!-- PENDING INTERVIEWS -->
                                <div class="col-lg-7">
                                    <div class="interview-section-card">
                                        <div class="interview-header-pending">
                                            <i class="bi bi-clock-history me-2"></i> Candidats en attente de
                                            planification
                                        </div>
                                        <div style="max-height: 400px; overflow-y: auto;">
                                            <c:forEach items="${applications}" var="app">
                                                <div
                                                    class="interview-list-item d-flex align-items-center justify-content-between">
                                                    <div class="d-flex align-items-center gap-3">
                                                        <img src="https://ui-avatars.com/api/?name=${app.candidate.prenom}+${app.candidate.nom}&background=6366f1&color=fff&size=40"
                                                            class="rounded-circle" style="width: 40px; height: 40px;">
                                                        <div>
                                                            <strong class="text-white">${app.candidate.prenom}
                                                                ${app.candidate.nom}</strong>
                                                            <div class="small text-white-50">${app.offer.titre}</div>
                                                        </div>
                                                    </div>
                                                    <button class="btn-plan"
                                                        onclick="openPlanModal('${app.id}', '${app.candidate.prenom} ${app.candidate.nom}')">
                                                        <i class="bi bi-calendar-plus me-1"></i> Planifier
                                                    </button>
                                                </div>
                                            </c:forEach>
                                            <c:if test="${empty applications}">
                                                <div class="empty-state-dark">
                                                    <i class="bi bi-check-circle d-block"></i>
                                                    Tout est à jour !
                                                </div>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>

                                <!-- SCHEDULED INTERVIEWS -->
                                <div class="col-lg-5">
                                    <div class="interview-section-card">
                                        <div class="interview-header-scheduled">
                                            <i class="bi bi-calendar-check me-2"></i> Entretiens Programmés
                                        </div>
                                        <div style="max-height: 400px; overflow-y: auto;">
                                            <c:forEach items="${interviews}" var="intv">
                                                <div class="interview-list-item">
                                                    <div class="d-flex justify-content-between align-items-center mb-2">
                                                        <strong class="text-white">${intv.application.candidate.prenom}
                                                            ${intv.application.candidate.nom}</strong>
                                                        <span class="scheduled-badge">
                                                            ${intv.dateHeure.toLocalDate()} à
                                                            ${intv.dateHeure.toLocalTime()}
                                                        </span>
                                                    </div>
                                                    <small class="text-white-50 d-block mb-2">Pour :
                                                        ${intv.application.offer.titre}</small>
                                                    <div class="d-flex justify-content-between align-items-center">
                                                        <a href="${intv.lienOuLieu}" target="_blank"
                                                            class="text-info text-decoration-none small text-truncate"
                                                            style="max-width: 150px;">
                                                            <i class="bi bi-link-45deg"></i> ${intv.lienOuLieu}
                                                        </a>
                                                        <form
                                                            action="${pageContext.request.contextPath}/admin/dashboard"
                                                            method="post"
                                                            onsubmit="return confirm('Annuler ce RDV ?');">
                                                            <input type="hidden" name="action" value="delete_interview">
                                                            <input type="hidden" name="id" value="${intv.id}">
                                                            <button
                                                                class="btn btn-sm btn-outline-danger rounded-pill px-3"
                                                                style="font-size: 0.75rem;">
                                                                Annuler
                                                            </button>
                                                        </form>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                            <c:if test="${empty interviews}">
                                                <div class="empty-state-dark">
                                                    <i class="bi bi-calendar-x d-block"></i>
                                                    Aucun entretien programmé.
                                                </div>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <!-- Plan Interview Modal -->
            <div class="modal fade" id="planModal" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content modal-content-dark">
                        <form action="${pageContext.request.contextPath}/admin/dashboard" method="post">
                            <div class="modal-header modal-header-dark">
                                <h5 class="modal-title"><i class="bi bi-calendar-plus me-2"></i> Planifier un Entretien
                                </h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal"
                                    aria-label="Close"></button>
                            </div>
                            <div class="modal-body modal-body-dark">
                                <input type="hidden" name="action" value="create_interview">
                                <input type="hidden" name="applicationId" id="modalAppId">

                                <p class="text-white-50">Candidat : <strong class="text-white"
                                        id="modalCandidateName"></strong></p>

                                <div class="mb-3">
                                    <label class="form-label">Date</label>
                                    <input type="date" name="date" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Heure</label>
                                    <input type="time" name="time" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Lien (Meet/Zoom) ou Adresse</label>
                                    <input type="text" name="lieu" class="form-control"
                                        placeholder="ex: https://meet.google.com/..." required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Notes (Optionnel)</label>
                                    <textarea name="notes" class="form-control" rows="3"></textarea>
                                </div>
                            </div>
                            <div class="modal-footer modal-footer-dark">
                                <button type="button" class="btn btn-outline-light rounded-pill"
                                    data-bs-dismiss="modal">Annuler</button>
                                <button type="submit" class="btn btn-primary rounded-pill px-4">
                                    <i class="bi bi-check-lg me-1"></i> Enregistrer
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            <script>
                // Activate tab from URL parameter
                document.addEventListener("DOMContentLoaded", function () {
                    const urlParams = new URLSearchParams(window.location.search);
                    const tabParam = urlParams.get('tab');
                    if (tabParam) {
                        let triggerEl;
                        if (tabParam === 'messages') triggerEl = document.querySelector('#msg-tab');
                        else if (tabParam === 'candidats') triggerEl = document.querySelector('#cand-tab');
                        else if (tabParam === 'entreprises') triggerEl = document.querySelector('#ent-tab');
                        else if (tabParam === 'interviews') triggerEl = document.querySelector('#int-tab');

                        if (triggerEl) {
                            const tab = new bootstrap.Tab(triggerEl);
                            tab.show();
                        }
                    }
                });

                function openPlanModal(appId, candidateName) {
                    document.getElementById('modalAppId').value = appId;
                    document.getElementById('modalCandidateName').innerText = candidateName;
                    var myModal = new bootstrap.Modal(document.getElementById('planModal'));
                    myModal.show();
                }
            </script>
        </body>

        </html>