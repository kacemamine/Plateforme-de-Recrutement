<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Modifier mon profil | Espace De Recrutement</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            <style>
                body {
                    background: linear-gradient(135deg, var(--bg-light) 0%, #f1f5f9 100%);
                }

                .edit-card {
                    background: white;
                    border-radius: var(--card-radius);
                    border: 1px solid var(--border);
                    box-shadow: 0 8px 24px rgba(0, 102, 255, 0.08);
                    overflow: hidden;
                }

                .form-section-title {
                    font-size: 1rem;
                    font-weight: 700;
                    color: var(--primary);
                    margin-bottom: 20px;
                    margin-top: 30px;
                    padding-bottom: 12px;
                    border-bottom: 2px solid var(--primary-light);
                    display: flex;
                    align-items: center;
                    gap: 8px;
                }

                .form-section-title i {
                    font-size: 1.2rem;
                }

                .form-label {
                    font-weight: 600;
                    color: var(--text-dark);
                    margin-bottom: 8px;
                }

                .form-control {
                    border: 1.5px solid var(--border);
                    border-radius: 8px;
                }

                .form-control:focus {
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px var(--primary-light);
                }

                .avatar-section {
                    text-align: center;
                    padding: 30px 0;
                    border-bottom: 1px solid var(--border);
                    margin-bottom: 30px;
                }

                .avatar-img {
                    width: 120px;
                    height: 120px;
                    border-radius: 50%;
                    box-shadow: 0 4px 12px rgba(0, 102, 255, 0.15);
                    margin-bottom: 16px;
                    border: 4px solid var(--primary-light);
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom fixed-top">
                <div class="container">
                    <a class="navbar-brand fw-bold" href="../profile" style="color:var(--primary); font-size:1.4rem;">
                        🎯 Espace De Recrutement
                    </a>

                    <div class="collapse navbar-collapse justify-content-end">
                        <ul class="navbar-nav">
                            <li class="nav-item">
                                <a href="../offer_list" class="nav-link">
                                    <i class="bi bi-briefcase"></i> Offres
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="../profile" class="nav-link active"
                                    style="color:var(--primary); font-weight:700;">
                                    <i class="bi bi-person"></i> Mon Profil
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="../messages" class="nav-link">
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

                        <div class="card edit-card">
                            <div class="card-body p-5">

                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <h4 class="m-0 fw-bold">
                                        <i class="bi bi-pencil-square"></i> Modifier le profil
                                    </h4>
                                    <a href="../profile" class="text-decoration-none small text-muted">
                                        <i class="bi bi-arrow-left"></i> Retour au profil
                                    </a>
                                </div>

                                <div class="avatar-section">
                                    <div class="mb-2">
                                        <img src="https://ui-avatars.com/api/?name=${candidat.prenom}+${candidat.nom}&background=0066ff&color=fff&size=120"
                                            class="avatar-img" alt="Avatar">
                                    </div>
                                    <label class="btn btn-sm btn-outline-primary rounded-pill">
                                        <i class="bi bi-camera"></i> Changer la photo
                                        <input type="file" name="photo" accept="image/*" style="display: none;">
                                    </label>
                                </div>

                                <form action="${pageContext.request.contextPath}/candidate/profile/save" method="post"
                                    enctype="multipart/form-data">

                                    <div class="form-section-title">
                                        <i class="bi bi-person-badge"></i> Informations Personnelles
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label text-secondary small fw-bold">Prénom</label>
                                            <input type="text" class="form-control" name="prenom"
                                                value="${candidat.prenom}" required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label text-secondary small fw-bold">Nom</label>
                                            <input type="text" class="form-control" name="nom" value="${candidat.nom}"
                                                required>
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label text-secondary small fw-bold">Email</label>
                                        <input type="email" class="form-control" name="email" value="${candidat.email}"
                                            required>
                                    </div>

                                    <div class="form-section-title">Parcours Professionnel</div>

                                    <div class="mb-3">
                                        <label class="form-label text-secondary small fw-bold">Titre du Profil
                                            (Headline)</label>
                                        <input type="text" class="form-control" name="titreProfil"
                                            value="${candidat.titreProfil}"
                                            placeholder="Ex: Développeur Fullstack Java/Angular">
                                    </div>

                                    <div class="mb-4">
                                        <label class="form-label text-secondary small fw-bold">Bio / Résumé</label>
                                        <textarea class="form-control" name="bio" rows="6"
                                            placeholder="Parlez de vos expériences, vos compétences et ce que vous recherchez...">${candidat.bio}</textarea>
                                        <div class="form-text text-muted text-end">Soyez concis et percutant.</div>
                                    </div>

                                    <hr>
                                    <div class="d-flex justify-content-end gap-2">
                                        <a href="../profile"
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