<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Nouveau message | Espace De Recrutement</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            <style>
                body {
                    background-color: #f3f2ef;
                }

                .message-card {
                    background: white;
                    border-radius: 8px;
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                    border: 1px solid #e0e0e0;
                    overflow: hidden;
                }

                .recipient-header {
                    background-color: #f8f9fa;
                    padding: 15px 20px;
                    border-bottom: 1px solid #e0e0e0;
                    display: flex;
                    align-items: center;
                }

                .recipient-avatar {
                    width: 48px;
                    height: 48px;
                    border-radius: 50%;
                    object-fit: cover;
                    border: 1px solid #dee2e6;
                }

                .form-control:focus {
                    border-color: #6f42c1;
                    box-shadow: 0 0 0 0.2rem rgba(111, 66, 193, 0.25);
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
                    <div class="col-md-8 col-lg-6">

                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h4 class="m-0 fw-light">Nouveau message</h4>
                            <a href="javascript:history.back()" class="text-decoration-none small text-muted">✕
                                Fermer</a>
                        </div>

                        <div class="message-card">

                            <div class="recipient-header">
                                <div class="me-3">
                                    <c:choose>
                                        <c:when test="${not empty candidat.photo}">
                                            <img src="${pageContext.request.contextPath}/uploads/${candidat.photo}"
                                                class="recipient-avatar">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://ui-avatars.com/api/?name=${candidat.prenom}+${candidat.nom}&background=random&size=48"
                                                class="recipient-avatar">
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div>
                                    <div class="small text-muted text-uppercase fw-bold" style="font-size: 0.7rem;">À
                                        L'ATTENTION DE</div>
                                    <div class="fw-bold text-dark">${candidat.prenom} ${candidat.nom}</div>
                                    <div class="small text-secondary">${candidat.titreProfil != null ?
                                        candidat.titreProfil : 'Candidat'}</div>
                                </div>
                            </div>

                            <div class="p-4">
                                <form action="${pageContext.request.contextPath}/entreprise/message/send" method="post">
                                    <input type="hidden" name="receiverId" value="${candidat.id}">

                                    <div class="mb-3">
                                        <textarea name="contenu" rows="8" class="form-control"
                                            placeholder="Bonjour ${candidat.prenom}, votre profil a retenu notre attention..."
                                            required></textarea>
                                    </div>

                                    <div class="d-flex justify-content-end gap-2">
                                        <a href="javascript:history.back()"
                                            class="btn btn-outline-secondary rounded-pill px-4">Annuler</a>
                                        <button type="submit" class="btn btn-primary rounded-pill px-4 fw-bold">
                                            Envoyer le message ➤
                                        </button>
                                    </div>
                                </form>
                            </div>

                        </div>

                        <div class="text-center mt-3 text-muted small">
                            Ce message sera envoyé directement dans la messagerie Espace De Recrutement du candidat.
                        </div>

                    </div>
                </div>
            </div>

        </body>

        </html>