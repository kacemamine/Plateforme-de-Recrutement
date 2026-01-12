<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Postuler - ${offre.titre}</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            <style>
                body {
                    background: linear-gradient(135deg, var(--bg-light) 0%, #f1f5f9 100%);
                }

                .offer-summary-card {
                    background: linear-gradient(135deg, var(--primary-light) 0%, white 100%);
                    border-left: 5px solid var(--primary);
                    padding: 24px;
                    border-radius: var(--card-radius);
                    box-shadow: 0 4px 12px rgba(0, 102, 255, 0.1);
                }

                .offer-summary-card h4 {
                    color: var(--primary);
                    font-weight: 700;
                }

                .form-card {
                    background: white;
                    border-radius: var(--card-radius);
                    border: 1px solid var(--border);
                    box-shadow: 0 8px 24px rgba(0, 102, 255, 0.08);
                }

                .form-card .card-body {
                    padding: 32px;
                }

                .form-label {
                    font-weight: 700;
                    color: var(--text-dark);
                    margin-bottom: 10px;
                    font-size: 0.95rem;
                }

                textarea.form-control {
                    min-height: 140px;
                    border: 1.5px solid var(--border);
                    border-radius: 8px;
                    padding: 12px 16px;
                    font-size: 0.95rem;
                    resize: vertical;
                }

                textarea.form-control:focus {
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px var(--primary-light);
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom fixed-top">
                <div class="container">
                    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/candidate/profile"
                        style="color:var(--primary); font-size:1.4rem;">
                        🎯 Espace De Recrutement
                    </a>

                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                        <span class="navbar-toggler-icon"></span>
                    </button>

                    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                        <ul class="navbar-nav align-items-center">

                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/candidate/offers">
                                    <i class="bi bi-briefcase"></i> Offres
                                </a>
                            </li>

                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/candidate/profile">
                                    <i class="bi bi-person"></i> Mon Profil
                                </a>
                            </li>

                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/candidate/messages">
                                    <i class="bi bi-chat-dots"></i> Messagerie
                                </a>
                            </li>

                            <li class="nav-item ms-3">
                                <a href="${pageContext.request.contextPath}/auth?action=logout"
                                    class="btn btn-outline-primary btn-sm rounded-pill">
                                    <i class="bi bi-box-arrow-right"></i> Déconnexion
                                </a>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>

            <div class="container" style="margin-top: 100px; margin-bottom: 50px;">
                <div class="row justify-content-center">
                    <div class="col-md-8 col-lg-7">

                        <div class="form-card">
                            <div class="card-body">

                                <h2 class="h4 mb-5 fw-bold">
                                    <i class="bi bi-hand-thumbs-up" style="color:var(--primary);"></i>
                                    Finalisez votre candidature
                                </h2>

                                <div class="offer-summary-card mb-5">
                                    <h4 class="h5 mb-2">${offre.titre}</h4>
                                    <div class="text-muted small">
                                        <i class="bi bi-building"></i>
                                        <span class="fw-bold text-dark">${offre.entreprise.nomEntreprise}</span>
                                        <span class="mx-2">•</span>
                                        <i class="bi bi-geo-alt"></i> ${offre.localisation}
                                    </div>
                                </div>

                                <form action="${pageContext.request.contextPath}/candidate/apply/save" method="post"
                                    enctype="multipart/form-data">

                                    <input type="hidden" name="offerId" value="${offre.id}">

                                    <div class="mb-5">
                                        <label class="form-label">
                                            <i class="bi bi-file-pdf"></i> Votre CV (PDF)
                                        </label>
                                        <div class="input-group mb-2">
                                            <input type="file" class="form-control" name="cv" accept=".pdf" required
                                                style="border: 2px dashed var(--border);">
                                        </div>
                                        <div class="form-text text-muted">
                                            <i class="bi bi-info-circle"></i>
                                            Assurez-vous que votre CV est à jour et au format PDF.
                                        </div>
                                    </div>

                                    <div class="mb-5">
                                        <label class="form-label">
                                            <i class="bi bi-pencil-square"></i> Lettre de motivation
                                        </label>
                                        <textarea class="form-control" name="lettreMotivation"
                                            placeholder="Présentez-vous brièvement et expliquez pourquoi ce poste vous correspond..."
                                            required></textarea>
                                        <div class="form-text text-muted mt-2">
                                            <i class="bi bi-lightbulb"></i>
                                            Soyez concis et mettez en avant vos points forts !
                                        </div>
                                    </div>

                                    <div class="d-flex justify-content-end gap-3 pt-3 border-top">
                                        <a href="${pageContext.request.contextPath}/candidate/offers"
                                            class="btn btn-outline-secondary rounded-pill px-5">
                                            <i class="bi bi-arrow-left"></i> Annuler
                                        </a>
                                        <button type="submit" class="btn btn-primary rounded-pill px-5 fw-bold">
                                            <i class="bi bi-send"></i> Envoyer ma candidature
                                        </button>
                                    </div>
                                </form>

                            </div>
                        </div>

                    </div>
                </div>
            </div>

        </body>

        </html>