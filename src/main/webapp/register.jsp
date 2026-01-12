<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="fr">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Inscription | Espace de Recrutement</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

        <style>
            body {
                background: linear-gradient(135deg, #0066ff 0%, #00d9ff 100%);
                padding-top: 40px;
                padding-bottom: 40px;
                min-height: 100vh;
            }

            .register-container {
                background: white;
                border-radius: 16px;
                box-shadow: 0 20px 60px rgba(0, 102, 255, 0.3);
                overflow: hidden;
            }

            .register-header {
                background: linear-gradient(135deg, #0066ff 0%, #00d9ff 100%);
                color: white;
                padding: 40px;
                text-align: center;
            }

            .register-header h1 {
                font-size: 2.2rem;
                font-weight: 800;
                margin-bottom: 10px;
                color: white;
            }

            .register-header p {
                font-size: 1.05rem;
                opacity: 0.95;
            }

            .register-body {
                padding: 40px;
            }

            .form-card {
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 20px;
                background: #f8fafc;
                margin-bottom: 20px;
            }

            .form-card-title {
                font-size: 1.1rem;
                font-weight: 700;
                color: #1e293b;
                margin-bottom: 20px;
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .form-card-title i {
                font-size: 1.3rem;
                color: #0066ff;
            }

            .form-group {
                margin-bottom: 16px;
            }

            .form-group label {
                font-weight: 600;
                margin-bottom: 8px;
                color: #1e293b;
                font-size: 0.95rem;
            }

            .form-control,
            .form-select {
                height: 44px;
                border: 1.5px solid #e2e8f0;
                border-radius: 8px;
                padding: 10px 14px;
                font-size: 0.95rem;
                transition: all 0.3s ease;
            }

            .form-control:focus,
            .form-select:focus {
                border-color: #0066ff;
                box-shadow: 0 0 0 3px rgba(0, 102, 255, 0.1);
                outline: none;
            }

            .form-control::placeholder {
                color: #94a3b8;
            }

            .role-selector {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 16px;
                margin-bottom: 30px;
            }

            .role-option {
                position: relative;
            }

            .role-option input[type="radio"] {
                display: none;
            }

            .role-option label {
                display: block;
                border: 2px solid #e2e8f0;
                border-radius: 12px;
                padding: 20px;
                text-align: center;
                cursor: pointer;
                transition: all 0.3s ease;
                background: white;
                margin: 0;
            }

            .role-option label i {
                display: block;
                font-size: 2rem;
                color: #64748b;
                margin-bottom: 10px;
            }

            .role-option label span {
                display: block;
                font-weight: 600;
                color: #1e293b;
                font-size: 0.95rem;
            }

            .role-option input[type="radio"]:checked+label {
                border-color: #0066ff;
                background: #f0f7ff;
            }

            .role-option input[type="radio"]:checked+label i {
                color: #0066ff;
            }

            .btn-register {
                background: linear-gradient(135deg, #0066ff 0%, #0052cc 100%);
                color: white;
                font-weight: 700;
                padding: 12px 20px;
                border: none;
                border-radius: 8px;
                font-size: 1rem;
                transition: all 0.3s ease;
                width: 100%;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .btn-register:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(0, 102, 255, 0.3);
                color: white;
            }

            .login-link {
                text-align: center;
                margin-top: 20px;
                border-top: 1px solid #e2e8f0;
                padding-top: 20px;
            }

            .login-link p {
                color: #64748b;
                margin: 0;
                font-size: 0.95rem;
            }

            .login-link a {
                color: #0066ff;
                font-weight: 700;
                text-decoration: none;
            }

            .login-link a:hover {
                color: #0052cc;
                text-decoration: underline;
            }

            .terms-text {
                font-size: 0.85rem;
                color: #64748b;
                margin-bottom: 16px;
                text-align: center;
            }

            .terms-text a {
                color: #0066ff;
                text-decoration: none;
                font-weight: 600;
            }

            @media (max-width: 768px) {
                .register-body {
                    padding: 30px 20px;
                }

                .role-selector {
                    grid-template-columns: 1fr;
                }

                .register-header {
                    padding: 30px 20px;
                }

                .register-header h1 {
                    font-size: 1.6rem;
                }
            }
        </style>

        <script>
            function toggleFields() {
                var role = document.querySelector('input[name="role"]:checked').value;
                var divEnt = document.getElementById("entrepriseFields");
                var divCand = document.getElementById("candidateFields");

                if (role === 'ENTREPRISE') {
                    divEnt.style.display = 'block';
                    divCand.style.display = 'none';
                    enableInputs(divEnt, true);
                    enableInputs(divCand, false);
                } else {
                    divEnt.style.display = 'none';
                    divCand.style.display = 'block';
                    enableInputs(divEnt, false);
                    enableInputs(divCand, true);
                }
            }

            function enableInputs(container, shouldEnable) {
                var inputs = container.querySelectorAll("input[type='text']");
                inputs.forEach(function (input) {
                    if (shouldEnable) {
                        input.setAttribute("required", "");
                    } else {
                        input.removeAttribute("required");
                    }
                });
            }

            // Initialize on page load
            document.addEventListener('DOMContentLoaded', function () {
                toggleFields();
            });
        </script>
    </head>

    <body>

        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">

                    <div class="register-container">
                        <div class="register-header">
                            <h1><i class="bi bi-rocket-takeoff"></i> Espace De Recrutement</h1>
                            <p>Lancez votre carrière ou développez votre talent</p>
                        </div>

                        <div class="register-body">

                            <form action="auth" method="post">
                                <input type="hidden" name="action" value="register">

                                <!-- Sélecteur de rôle avec radio buttons -->
                                <div class="role-selector">
                                    <div class="role-option">
                                        <input type="radio" name="role" id="role_candidate" value="CANDIDATE" checked
                                            onchange="toggleFields()">
                                        <label for="role_candidate">
                                            <i class="bi bi-briefcase"></i>
                                            <span>Je cherche un emploi</span>
                                        </label>
                                    </div>
                                    <div class="role-option">
                                        <input type="radio" name="role" id="role_entreprise" value="ENTREPRISE"
                                            onchange="toggleFields()">
                                        <label for="role_entreprise">
                                            <i class="bi bi-building"></i>
                                            <span>Je recrute</span>
                                        </label>
                                    </div>
                                </div>

                                <!-- Informations communes -->
                                <div class="form-card">
                                    <div class="form-card-title">
                                        <i class="bi bi-shield-lock"></i> Créez votre compte
                                    </div>

                                    <div class="form-group">
                                        <label for="email">Email</label>
                                        <input type="email" class="form-control" id="email" name="email" required
                                            placeholder="votre@email.com">
                                    </div>

                                    <div class="form-group">
                                        <label for="password">Mot de passe</label>
                                        <input type="password" class="form-control" id="password" name="password"
                                            required placeholder="Minimum 6 caractères">
                                    </div>
                                </div>

                                <!-- Champs candidat -->
                                <div id="candidateFields" class="form-card">
                                    <div class="form-card-title">
                                        <i class="bi bi-person-badge"></i> Informations personnelles
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label for="prenom">Prénom</label>
                                                <input type="text" class="form-control" id="prenom" name="prenom"
                                                    required placeholder="Votre prénom">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="form-group">
                                                <label for="nom">Nom</label>
                                                <input type="text" class="form-control" id="nom" name="nom" required
                                                    placeholder="Votre nom">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label for="titreProfil">Titre professionnel</label>
                                        <input type="text" class="form-control" id="titreProfil" name="titreProfil"
                                            placeholder="Ex: Développeur Fullstack" required>
                                    </div>
                                </div>

                                <!-- Champs entreprise -->
                                <div id="entrepriseFields" style="display:none;" class="form-card">
                                    <div class="form-card-title">
                                        <i class="bi bi-building"></i> Informations entreprise
                                    </div>
                                    <div class="form-group">
                                        <label for="nomEntreprise">Nom de l'entreprise</label>
                                        <input type="text" class="form-control" id="nomEntreprise" name="nomEntreprise"
                                            placeholder="Nom de votre entreprise">
                                    </div>
                                    <div class="form-group">
                                        <label for="adresse">Siège social</label>
                                        <input type="text" class="form-control" id="adresse" name="adresse"
                                            placeholder="Ex: Casablanca, Maroc">
                                    </div>
                                </div>

                                <div class="terms-text">
                                    En cliquant sur S'inscrire, vous acceptez nos
                                    <a href="#">Conditions d'utilisation</a> et notre
                                    <a href="#">Politique de confidentialité</a>.
                                </div>

                                <button type="submit" class="btn-register">
                                    <i class="bi bi-check-circle"></i> S'inscrire maintenant
                                </button>
                            </form>

                            <div class="login-link">
                                <p>Vous avez déjà un compte ?
                                    <a href="index.jsp"><i class="bi bi-arrow-right"></i> Se connecter</a>
                                </p>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>
    </div>

    </div>
    </div>
    </div>

    <script>toggleFields();</script>

    </body>

    </html>