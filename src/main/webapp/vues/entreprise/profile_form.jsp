<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Modifier le profil Entreprise | Espace De Recrutement</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            <style>
                body {
                    background-color: #f3f2ef;
                }

                .edit-card {
                    background: white;
                    border-radius: 8px;
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                    border: 1px solid #e0e0e0;
                    overflow: hidden;
                }

                .form-section-title {
                    font-size: 0.85rem;
                    text-transform: uppercase;
                    color: #666;
                    font-weight: 700;
                    margin-bottom: 15px;
                    border-bottom: 1px solid #eee;
                    padding-bottom: 5px;
                    margin-top: 25px;
                    letter-spacing: 0.5px;
                }

                .logo-preview {
                    width: 100px;
                    height: 100px;
                    object-fit: contain;
                    border: 1px solid #dee2e6;
                    border-radius: 8px;
                    background: white;
                    padding: 5px;
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom fixed-top">
                <div class="container">
                    <a class="navbar-brand fw-bold" href="../dashboard" style="color:#6f42c1;">
                        🏢 Espace De Recrutement - Recruteur
                    </a>
                    <div class="d-flex">
                        <a href="${pageContext.request.contextPath}/auth?action=logout"
                            class="btn btn-outline-secondary btn-sm rounded-pill">Déconnexion</a>
                    </div>
                </div>
            </nav>

            <div class="container" style="margin-top: 100px; margin-bottom: 50px;">
                <div class="row justify-content-center">
                    <div class="col-md-8 col-lg-7">

                        <div class="edit-card">
                            <div class="card-body p-4 p-md-5">

                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <h4 class="m-0 fw-bold text-dark">Profil de l'entreprise</h4>
                                    <a href="../dashboard" class="text-decoration-none small text-muted">Annuler</a>
                                </div>

                                <form action="${pageContext.request.contextPath}/entreprise/profile/save" method="post"
                                    enctype="multipart/form-data">

                                    <div class="text-center mb-4">
                                        <div class="mb-3">
                                            <c:choose>
                                                <c:when test="${not empty entreprise.logo}">
                                                    <img src="${pageContext.request.contextPath}/uploads/${entreprise.logo}"
                                                        class="logo-preview mb-2">
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="https://ui-avatars.com/api/?name=${entreprise.nomEntreprise}&background=random&size=100&rounded=true"
                                                        class="logo-preview mb-2">
                                                </c:otherwise>
                                            </c:choose>
                                        </div>

                                        <label class="btn btn-sm btn-outline-primary rounded-pill px-3">
                                            📷 Mettre à jour le logo
                                            <input type="file" name="logo" accept="image/*" style="display: none;">
                                        </label>
                                    </div>

                                    <div class="form-section-title">Identité</div>

                                    <div class="mb-3">
                                        <label class="form-label text-secondary small fw-bold">Nom de
                                            l'entreprise</label>
                                        <input type="text" class="form-control" name="nomEntreprise"
                                            value="${entreprise.nomEntreprise}" required>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label text-secondary small fw-bold">Secteur
                                            d'activité</label>
                                        <input type="text" class="form-control" name="secteurActivite"
                                            value="${entreprise.secteurActivite}"
                                            placeholder="Ex: Informatique, Finance, Commerce...">
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label text-secondary small fw-bold">Adresse / Siège
                                            Social</label>
                                        <input type="text" class="form-control" name="adresse"
                                            value="${entreprise.adresse}">
                                    </div>

                                    <div class="form-section-title">Présentation</div>

                                    <div class="mb-4">
                                        <label class="form-label text-secondary small fw-bold">À propos de
                                            l'entreprise</label>
                                        <textarea class="form-control" name="description" rows="6"
                                            placeholder="Décrivez votre culture, vos valeurs et ce que vous faites...">${entreprise.description}</textarea>
                                        <div class="form-text text-muted">Cette description sera visible par les
                                            candidats sur vos offres.</div>
                                    </div>

                                    <hr class="my-4">

                                    <div class="d-flex justify-content-end gap-2">
                                        <a href="../dashboard"
                                            class="btn btn-outline-secondary rounded-pill px-4">Annuler</a>
                                        <button type="submit"
                                            class="btn btn-primary rounded-pill px-4 fw-bold">Enregistrer les
                                            modifications</button>
                                    </div>
                                </form>

                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>