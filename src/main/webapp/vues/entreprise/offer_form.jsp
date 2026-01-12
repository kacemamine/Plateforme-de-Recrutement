<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>${not empty offre.id ? 'Modifier' : 'Créer'} une offre | Espace De Recrutement</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            <style>
                body {
                    background: linear-gradient(135deg, var(--bg-light) 0%, #f1f5f9 100%);
                }

                .form-card {
                    background: white;
                    border-radius: var(--card-radius);
                    box-shadow: 0 8px 24px rgba(0, 102, 255, 0.08);
                    border: 1px solid var(--border);
                    overflow: hidden;
                }

                .form-header {
                    background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
                    color: white;
                    padding: 24px 32px;
                    border-bottom: none;
                }

                .form-header h4 {
                    color: white;
                    font-weight: 700;
                }

                .form-header a {
                    color: rgba(255, 255, 255, 0.8);
                    transition: all 0.2s;
                }

                .form-header a:hover {
                    color: white;
                }

                .form-label {
                    font-weight: 700;
                    color: var(--text-dark);
                    font-size: 0.95rem;
                    margin-bottom: 10px;
                }

                .form-control,
                .form-select {
                    padding: 11px 14px;
                    border: 1.5px solid var(--border);
                    border-radius: 8px;
                }

                .form-control:focus,
                .form-select:focus {
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px var(--primary-light);
                }

                .form-section {
                    padding: 24px 0;
                    border-bottom: 1px solid var(--border);
                }

                .form-section:last-child {
                    border-bottom: none;
                }

                .form-section-title {
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--primary);
                    margin-bottom: 20px;
                    display: flex;
                    align-items: center;
                    gap: 8px;
                }

                .form-section-title i {
                    font-size: 1.2rem;
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-expand-lg navbar-dark fixed-top"
                style="background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%); box-shadow: 0 2px 8px rgba(0, 102, 255, 0.2);">
                <div class="container">
                    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/entreprise/dashboard"
                        style="color:white; font-size:1.4rem;">
                        🏢 Espace De Recrutement - Recruteur
                    </a>
                    <div class="d-flex">
                        <a href="${pageContext.request.contextPath}/auth?action=logout"
                            class="btn btn-light btn-sm rounded-pill">
                            <i class="bi bi-box-arrow-right"></i> Déconnexion
                        </a>
                    </div>
                </div>
            </nav>

            <div class="container" style="margin-top: 100px; margin-bottom: 50px;">
                <div class="row justify-content-center">
                    <div class="col-lg-8">

                        <div class="form-card">

                            <div class="form-header d-flex justify-content-between align-items-center">
                                <h4 class="m-0">
                                    <i class="bi bi-plus-circle"></i>
                                    ${not empty offre.id ? 'Modifier l\'offre' : 'Publier une nouvelle offre'}
                                </h4>
                                <a href="${pageContext.request.contextPath}/entreprise/dashboard"
                                    class="text-decoration-none" style="color:rgba(255,255,255,0.8);">
                                    <i class="bi bi-x-lg"></i> Annuler
                                </a>
                            </div>

                            <div class="p-5">
                                <form action="${pageContext.request.contextPath}/entreprise/offer/save" method="post">

                                    <input type="hidden" name="id" value="${offre.id}">

                                    <div class="form-section">
                                        <div class="form-section-title">
                                            <i class="bi bi-briefcase"></i> Informations principales
                                        </div>

                                        <div class="mb-4">
                                            <label class="form-label">Intitulé du poste</label>
                                            <input type="text" class="form-control form-control-lg" name="titre"
                                                value="${offre.titre}" required>
                                        </div>

                                        <div class="row mb-4">
                                            <div class="col-md-6">
                                                <label class="form-label">Type de contrat</label>
                                                <select class="form-select" name="typeContrat">
                                                    <option value="CDI" ${offre.typeContrat=='CDI' ? 'selected' : '' }>
                                                        CDI</option>
                                                    <option value="CDD" ${offre.typeContrat=='CDD' ? 'selected' : '' }>
                                                        CDD</option>
                                                    <option value="Freelance" ${offre.typeContrat=='Freelance'
                                                        ? 'selected' : '' }>Freelance</option>
                                                    <option value="Stage" ${offre.typeContrat=='Stage' ? 'selected' : ''
                                                        }>Stage</option>
                                                    <option value="Alternance" ${offre.typeContrat=='Alternance'
                                                        ? 'selected' : '' }>Alternance</option>
                                                </select>
                                            </div>

                                            <div class="col-md-6">
                                                <label class="form-label">Salaire mensuel (DH)</label>
                                                <input type="number" class="form-control" name="salaire"
                                                    value="${offre.salaire}">
                                            </div>
                                        </div>

                                        <div class="mb-4">
                                            <label class="form-label">Lieu de travail</label>
                                            <input type="text" class="form-control" name="localisation"
                                                value="${offre.localisation}">
                                        </div>

                                        <div class="mb-4">
                                            <label class="form-label">Description du poste</label>
                                            <textarea class="form-control" name="description" rows="8"
                                                required>${offre.description}</textarea>
                                        </div>
                                    </div>

                                    <hr class="my-4">

                                    <div class="d-flex justify-content-end gap-3">
                                        <a href="${pageContext.request.contextPath}/entreprise/dashboard"
                                            class="btn btn-outline-secondary rounded-pill px-4">
                                            Annuler
                                        </a>
                                        <button type="submit" class="btn btn-primary rounded-pill px-5 fw-bold">
                                            Publier l'offre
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