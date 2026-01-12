<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="fr">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Connexion | Espace de Recrutement</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

        <style>
            body {
                background: linear-gradient(135deg, #0066ff 0%, #00d9ff 100%);
                display: flex;
                align-items: center;
                justify-content: center;
                min-height: 100vh;
                padding-top: 0;
                font-family: -apple-system, system-ui, BlinkMacSystemFont, "Segoe UI", "Roboto", sans-serif;
            }

            .login-container {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 0;
                border-radius: 16px;
                overflow: hidden;
                box-shadow: 0 20px 60px rgba(0, 102, 255, 0.3);
                background: white;
                width: 100%;
                max-width: 1000px;
            }

            .login-hero {
                background: linear-gradient(135deg, #0066ff 0%, #00d9ff 100%);
                color: white;
                padding: 60px 40px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                text-align: center;
            }

            .login-hero h1 {
                font-size: 2.5rem;
                font-weight: 800;
                margin-bottom: 20px;
                color: white;
            }

            .login-hero p {
                font-size: 1.1rem;
                opacity: 0.95;
                margin-bottom: 30px;
            }

            .login-hero .feature {
                display: flex;
                align-items: center;
                gap: 12px;
                margin: 15px 0;
                font-size: 0.95rem;
            }

            .login-hero .feature i {
                font-size: 1.5rem;
            }

            .login-form-container {
                padding: 60px 40px;
                display: flex;
                flex-direction: column;
                justify-content: center;
            }

            .login-brand {
                color: #0066ff;
                font-weight: 800;
                font-size: 1.8rem;
                text-decoration: none;
                display: inline-block;
                margin-bottom: 30px;
                text-transform: uppercase;
                letter-spacing: -1px;
            }

            .login-title {
                font-size: 1.8rem;
                font-weight: 700;
                margin-bottom: 10px;
                color: #0f172a;
            }

            .login-subtitle {
                color: #64748b;
                margin-bottom: 30px;
                font-size: 0.95rem;
            }

            .form-group {
                margin-bottom: 20px;
            }

            .form-group label {
                font-weight: 600;
                margin-bottom: 8px;
                color: #1e293b;
            }

            .form-control {
                height: 46px;
                border: 1.5px solid #e2e8f0;
                border-radius: 8px;
                padding: 12px 16px;
                font-size: 0.95rem;
                transition: all 0.3s ease;
            }

            .form-control:focus {
                border-color: #0066ff;
                box-shadow: 0 0 0 3px rgba(0, 102, 255, 0.1);
            }

            .forgot-password {
                text-align: right;
                margin-bottom: 25px;
            }

            .forgot-password a {
                color: #0066ff;
                font-weight: 600;
                text-decoration: none;
                font-size: 0.9rem;
            }

            .forgot-password a:hover {
                color: #0052cc;
                text-decoration: underline;
            }

            .btn-login {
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

            .btn-login:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(0, 102, 255, 0.3);
                color: white;
            }

            .signup-link {
                text-align: center;
                margin-top: 25px;
                border-top: 1px solid #e2e8f0;
                padding-top: 25px;
            }

            .signup-link p {
                color: #64748b;
                margin: 0;
                font-size: 0.95rem;
            }

            .signup-link a {
                color: #0066ff;
                font-weight: 700;
                text-decoration: none;
            }

            .signup-link a:hover {
                color: #0052cc;
                text-decoration: underline;
            }

            .alert-custom {
                border-radius: 8px;
                border-left: 4px solid;
                padding: 12px 16px;
                margin-bottom: 20px;
                font-size: 0.9rem;
            }

            .alert-danger-custom {
                background-color: #fee2e2;
                border-left-color: #ef4444;
                color: #991b1b;
            }

            .alert-success-custom {
                background-color: #dcfce7;
                border-left-color: #10b981;
                color: #166534;
            }

            @media (max-width: 768px) {
                .login-container {
                    grid-template-columns: 1fr;
                }

                .login-hero {
                    padding: 40px 30px;
                }

                .login-form-container {
                    padding: 40px 30px;
                }

                .login-hero h1 {
                    font-size: 1.8rem;
                }
            }
        </style>
    </head>

    <body>

        <div class="login-container">
            <!-- Section Héros -->
            <div class="login-hero">
                <h1>🎯 Espace de Recrutement</h1>
                <p>Trouvez l'emploi de vos rêves</p>

                <div style="margin-top: 30px;">
                    <div class="feature">
                        <i class="bi bi-briefcase"></i>
                        <span>Offres d'emploi exclusives</span>
                    </div>
                    <div class="feature">
                        <i class="bi bi-person-check"></i>
                        <span>Candidats qualifiés</span>
                    </div>
                    <div class="feature">
                        <i class="bi bi-chat-dots"></i>
                        <span>Communication directe</span>
                    </div>
                    <div class="feature">
                        <i class="bi bi-shield-check"></i>
                        <span>Plateforme sécurisée</span>
                    </div>
                </div>
            </div>

            <!-- Formulaire de connexion -->
            <div class="login-form-container">
                <a href="index.jsp" class="login-brand"></a>

                <h2 class="login-title">Connexion</h2>
                <p class="login-subtitle">Accédez à votre compte Espace De Recrutement</p>

                <% if (request.getParameter("error") !=null) { %>
                    <div class="alert-custom alert-danger-custom">
                        <i class="bi bi-exclamation-circle"></i> Email ou mot de passe incorrect.
                    </div>
                    <% } %>
                        <% if (request.getParameter("msg") !=null) { %>
                            <div class="alert-custom alert-success-custom">
                                <i class="bi bi-check-circle"></i> Déconnexion réussie.
                            </div>
                            <% } %>

                                <form action="auth" method="post">
                                    <input type="hidden" name="action" value="login">

                                    <div class="form-group">
                                        <label for="email">Email</label>
                                        <input type="email" class="form-control" id="email" name="email" required
                                            placeholder="Votre email">
                                    </div>

                                    <div class="form-group">
                                        <label for="password">Mot de passe</label>
                                        <input type="password" class="form-control" id="password" name="password"
                                            required placeholder="Votre mot de passe">
                                    </div>

                                    <div class="forgot-password">
                                        <a href="#"><i class="bi bi-lock"></i> Mot de passe oublié ?</a>
                                    </div>

                                    <button type="submit" class="btn-login">Se connecter</button>
                                </form>

                                <div class="signup-link">
                                    <p>Nouveau sur Espace De Recrutement ?
                                        <a href="register.jsp"><i class="bi bi-arrow-right"></i> S'inscrire</a>
                                    </p>
                                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>