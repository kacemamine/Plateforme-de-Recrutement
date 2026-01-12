<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="fr">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Espace de Recrutement | Trouvez votre talent</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
            rel="stylesheet">

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
                background: linear-gradient(135deg, #0a0a1a 0%, #1a1a3e 50%, #0d0d2b 100%);
                min-height: 100vh;
                overflow-x: hidden;
                color: white;
            }

            /* ========== PARTICULES FLOTTANTES ========== */
            .particles {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                pointer-events: none;
                overflow: hidden;
                z-index: 0;
            }

            .particle {
                position: absolute;
                width: 6px;
                height: 6px;
                background: rgba(99, 102, 241, 0.6);
                border-radius: 50%;
                animation: float 15s infinite ease-in-out;
            }

            .particle:nth-child(1) {
                left: 10%;
                animation-delay: 0s;
                background: rgba(59, 130, 246, 0.5);
            }

            .particle:nth-child(2) {
                left: 20%;
                animation-delay: 2s;
                background: rgba(139, 92, 246, 0.5);
            }

            .particle:nth-child(3) {
                left: 30%;
                animation-delay: 4s;
                background: rgba(236, 72, 153, 0.5);
            }

            .particle:nth-child(4) {
                left: 40%;
                animation-delay: 1s;
                background: rgba(14, 165, 233, 0.5);
            }

            .particle:nth-child(5) {
                left: 50%;
                animation-delay: 3s;
                background: rgba(99, 102, 241, 0.5);
            }

            .particle:nth-child(6) {
                left: 60%;
                animation-delay: 5s;
                background: rgba(168, 85, 247, 0.5);
            }

            .particle:nth-child(7) {
                left: 70%;
                animation-delay: 2.5s;
                background: rgba(59, 130, 246, 0.5);
            }

            .particle:nth-child(8) {
                left: 80%;
                animation-delay: 1.5s;
                background: rgba(236, 72, 153, 0.5);
            }

            .particle:nth-child(9) {
                left: 90%;
                animation-delay: 4.5s;
                background: rgba(14, 165, 233, 0.5);
            }

            .particle:nth-child(10) {
                left: 15%;
                animation-delay: 3.5s;
                background: rgba(139, 92, 246, 0.5);
            }

            @keyframes float {

                0%,
                100% {
                    transform: translateY(100vh) scale(0);
                    opacity: 0;
                }

                10% {
                    opacity: 1;
                    transform: translateY(90vh) scale(1);
                }

                90% {
                    opacity: 1;
                    transform: translateY(-10vh) scale(1);
                }

                100% {
                    transform: translateY(-20vh) scale(0);
                    opacity: 0;
                }
            }

            /* ========== CERCLES ANIMÉS (BACKGROUND) ========== */
            .animated-bg {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                z-index: 0;
                pointer-events: none;
            }

            .circle {
                position: absolute;
                border-radius: 50%;
                animation: pulse 8s infinite ease-in-out;
            }

            .circle-1 {
                width: 400px;
                height: 400px;
                background: radial-gradient(circle, rgba(99, 102, 241, 0.15) 0%, transparent 70%);
                top: -100px;
                right: -100px;
                animation-delay: 0s;
            }

            .circle-2 {
                width: 600px;
                height: 600px;
                background: radial-gradient(circle, rgba(236, 72, 153, 0.1) 0%, transparent 70%);
                bottom: -200px;
                left: -200px;
                animation-delay: 2s;
            }

            .circle-3 {
                width: 300px;
                height: 300px;
                background: radial-gradient(circle, rgba(14, 165, 233, 0.12) 0%, transparent 70%);
                top: 40%;
                left: 60%;
                animation-delay: 4s;
            }

            @keyframes pulse {

                0%,
                100% {
                    transform: scale(1);
                    opacity: 0.5;
                }

                50% {
                    transform: scale(1.2);
                    opacity: 0.8;
                }
            }

            /* ========== NAVBAR ========== */
            .navbar {
                background: rgba(10, 10, 26, 0.8) !important;
                backdrop-filter: blur(20px);
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                padding: 15px 0;
                z-index: 1000;
            }

            .navbar-brand {
                font-weight: 800;
                font-size: 1.5rem;
                background: linear-gradient(135deg, #3b82f6, #8b5cf6, #ec4899);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .nav-link {
                color: rgba(255, 255, 255, 0.8) !important;
                font-weight: 500;
                margin: 0 10px;
                transition: all 0.3s ease;
            }

            .nav-link:hover {
                color: #3b82f6 !important;
                transform: translateY(-2px);
            }

            .btn-login-nav {
                background: transparent;
                border: 2px solid rgba(99, 102, 241, 0.5);
                color: white !important;
                padding: 8px 25px;
                border-radius: 30px;
                font-weight: 600;
                transition: all 0.3s ease;
            }

            .btn-login-nav:hover {
                background: rgba(99, 102, 241, 0.2);
                border-color: #6366f1;
                transform: translateY(-2px);
            }

            .btn-register-nav {
                background: linear-gradient(135deg, #3b82f6, #8b5cf6);
                border: none;
                color: white !important;
                padding: 10px 30px;
                border-radius: 30px;
                font-weight: 600;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(59, 130, 246, 0.3);
            }

            .btn-register-nav:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 25px rgba(59, 130, 246, 0.4);
            }

            /* ========== HERO SECTION ========== */
            .hero {
                min-height: 100vh;
                display: flex;
                align-items: center;
                position: relative;
                z-index: 1;
                padding-top: 80px;
            }

            .hero-content {
                animation: fadeInUp 1s ease forwards;
            }

            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(40px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .hero-badge {
                display: inline-flex;
                align-items: center;
                background: rgba(99, 102, 241, 0.15);
                border: 1px solid rgba(99, 102, 241, 0.3);
                padding: 8px 20px;
                border-radius: 50px;
                font-size: 0.9rem;
                margin-bottom: 25px;
                animation: pulse-badge 2s infinite;
            }

            @keyframes pulse-badge {

                0%,
                100% {
                    box-shadow: 0 0 0 0 rgba(99, 102, 241, 0.4);
                }

                50% {
                    box-shadow: 0 0 0 10px rgba(99, 102, 241, 0);
                }
            }

            .hero-title {
                font-size: 4rem;
                font-weight: 900;
                line-height: 1.1;
                margin-bottom: 25px;
            }

            .hero-title .gradient-text {
                background: linear-gradient(135deg, #3b82f6, #8b5cf6, #ec4899);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .hero-subtitle {
                font-size: 1.25rem;
                color: rgba(255, 255, 255, 0.7);
                margin-bottom: 40px;
                max-width: 500px;
            }

            .hero-buttons {
                display: flex;
                gap: 20px;
                flex-wrap: wrap;
            }

            .btn-primary-hero {
                background: linear-gradient(135deg, #3b82f6, #6366f1);
                border: none;
                color: white;
                padding: 16px 40px;
                border-radius: 50px;
                font-weight: 700;
                font-size: 1.1rem;
                transition: all 0.3s ease;
                box-shadow: 0 8px 30px rgba(59, 130, 246, 0.3);
                display: inline-flex;
                align-items: center;
                gap: 10px;
            }

            .btn-primary-hero:hover {
                transform: translateY(-4px);
                box-shadow: 0 15px 40px rgba(59, 130, 246, 0.4);
                color: white;
            }

            .btn-secondary-hero {
                background: rgba(255, 255, 255, 0.1);
                border: 2px solid rgba(255, 255, 255, 0.2);
                color: white;
                padding: 14px 35px;
                border-radius: 50px;
                font-weight: 600;
                font-size: 1rem;
                transition: all 0.3s ease;
                display: inline-flex;
                align-items: center;
                gap: 10px;
            }

            .btn-secondary-hero:hover {
                background: rgba(255, 255, 255, 0.15);
                border-color: rgba(255, 255, 255, 0.4);
                transform: translateY(-2px);
                color: white;
            }

            /* ========== HERO IMAGE / ILLUSTRATION ========== */
            .hero-visual {
                position: relative;
                animation: fadeInRight 1s ease 0.3s forwards;
                opacity: 0;
            }

            @keyframes fadeInRight {
                from {
                    opacity: 0;
                    transform: translateX(40px);
                }

                to {
                    opacity: 1;
                    transform: translateX(0);
                }
            }

            .hero-card {
                background: rgba(255, 255, 255, 0.05);
                backdrop-filter: blur(20px);
                border: 1px solid rgba(255, 255, 255, 0.1);
                border-radius: 24px;
                padding: 30px;
                animation: float-card 6s infinite ease-in-out;
            }

            @keyframes float-card {

                0%,
                100% {
                    transform: translateY(0);
                }

                50% {
                    transform: translateY(-15px);
                }
            }

            .stat-item {
                display: flex;
                align-items: center;
                gap: 15px;
                padding: 15px 0;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }

            .stat-item:last-child {
                border-bottom: none;
            }

            .stat-icon {
                width: 50px;
                height: 50px;
                border-radius: 12px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.5rem;
            }

            .stat-icon.blue {
                background: rgba(59, 130, 246, 0.2);
                color: #3b82f6;
            }

            .stat-icon.purple {
                background: rgba(139, 92, 246, 0.2);
                color: #8b5cf6;
            }

            .stat-icon.pink {
                background: rgba(236, 72, 153, 0.2);
                color: #ec4899;
            }

            .stat-icon.cyan {
                background: rgba(14, 165, 233, 0.2);
                color: #0ea5e9;
            }

            .stat-number {
                font-size: 1.8rem;
                font-weight: 800;
                background: linear-gradient(135deg, #fff, rgba(255, 255, 255, 0.8));
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }

            .stat-label {
                font-size: 0.9rem;
                color: rgba(255, 255, 255, 0.6);
            }

            /* ========== FEATURES SECTION ========== */
            .features {
                padding: 100px 0;
                position: relative;
                z-index: 1;
            }

            .section-title {
                font-size: 2.5rem;
                font-weight: 800;
                text-align: center;
                margin-bottom: 60px;
            }

            .feature-card {
                background: rgba(255, 255, 255, 0.03);
                border: 1px solid rgba(255, 255, 255, 0.08);
                border-radius: 20px;
                padding: 40px 30px;
                text-align: center;
                transition: all 0.4s ease;
                height: 100%;
            }

            .feature-card:hover {
                background: rgba(255, 255, 255, 0.08);
                transform: translateY(-10px);
                border-color: rgba(99, 102, 241, 0.3);
            }

            .feature-icon {
                width: 80px;
                height: 80px;
                margin: 0 auto 25px;
                border-radius: 20px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 2.5rem;
                background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(139, 92, 246, 0.2));
            }

            .feature-title {
                font-size: 1.3rem;
                font-weight: 700;
                margin-bottom: 15px;
            }

            .feature-desc {
                color: rgba(255, 255, 255, 0.6);
                font-size: 0.95rem;
                line-height: 1.7;
            }

            /* ========== CTA SECTION ========== */
            .cta {
                padding: 80px 0;
                text-align: center;
                position: relative;
                z-index: 1;
            }

            .cta-box {
                background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(139, 92, 246, 0.2));
                border: 1px solid rgba(99, 102, 241, 0.3);
                border-radius: 30px;
                padding: 60px 40px;
            }

            .cta-title {
                font-size: 2.5rem;
                font-weight: 800;
                margin-bottom: 20px;
            }

            .cta-desc {
                color: rgba(255, 255, 255, 0.7);
                font-size: 1.1rem;
                margin-bottom: 30px;
                max-width: 600px;
                margin-left: auto;
                margin-right: auto;
            }

            /* ========== FOOTER ========== */
            footer {
                background: rgba(0, 0, 0, 0.3);
                border-top: 1px solid rgba(255, 255, 255, 0.1);
                padding: 40px 0;
                text-align: center;
                color: rgba(255, 255, 255, 0.5);
                position: relative;
                z-index: 1;
            }

            footer a {
                color: rgba(255, 255, 255, 0.7);
                text-decoration: none;
                transition: color 0.3s;
            }

            footer a:hover {
                color: #3b82f6;
            }

            /* ========== RESPONSIVE ========== */
            @media (max-width: 992px) {
                .hero-title {
                    font-size: 2.8rem;
                }

                .hero-visual {
                    margin-top: 50px;
                }
            }

            @media (max-width: 768px) {
                .hero-title {
                    font-size: 2.2rem;
                }

                .hero-buttons {
                    flex-direction: column;
                }

                .btn-primary-hero,
                .btn-secondary-hero {
                    width: 100%;
                    justify-content: center;
                }
            }
        </style>
    </head>

    <body>

        <!-- Particules animées -->
        <div class="particles">
            <div class="particle"></div>
            <div class="particle"></div>
            <div class="particle"></div>
            <div class="particle"></div>
            <div class="particle"></div>
            <div class="particle"></div>
            <div class="particle"></div>
            <div class="particle"></div>
            <div class="particle"></div>
            <div class="particle"></div>
        </div>

        <!-- Cercles animés background -->
        <div class="animated-bg">
            <div class="circle circle-1"></div>
            <div class="circle circle-2"></div>
            <div class="circle circle-3"></div>
        </div>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg fixed-top">
            <div class="container">
                <a class="navbar-brand" href="#">🎯 Espace Recrutement</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                    <ul class="navbar-nav align-items-center">
                        <li class="nav-item">
                            <a class="nav-link" href="#features">Fonctionnalités</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#about">À propos</a>
                        </li>
                        <li class="nav-item ms-3">
                            <a class="btn btn-login-nav" href="index.jsp">Connexion</a>
                        </li>
                        <li class="nav-item ms-2">
                            <a class="btn btn-register-nav" href="register.jsp">S'inscrire</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Hero Section -->
        <section class="hero">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-lg-6">
                        <div class="hero-content">
                            <div class="hero-badge">
                                <i class="bi bi-stars me-2"></i> Plateforme #1 au Maroc
                            </div>
                            <h1 class="hero-title">
                                Connectez les <span class="gradient-text">Talents</span> aux <span
                                    class="gradient-text">Opportunités</span>
                            </h1>
                            <p class="hero-subtitle">
                                Découvrez des milliers d'offres d'emploi ou trouvez le candidat idéal pour votre
                                entreprise.
                                Simplifiez votre processus de recrutement.
                            </p>
                            <div class="hero-buttons">
                                <a href="register.jsp" class="btn btn-primary-hero">
                                    <i class="bi bi-rocket-takeoff"></i> Commencer Gratuitement
                                </a>
                                <a href="index.jsp" class="btn btn-secondary-hero">
                                    <i class="bi bi-box-arrow-in-right"></i> Se Connecter
                                </a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="hero-visual">
                            <div class="hero-card">
                                <div class="stat-item">
                                    <div class="stat-icon blue"><i class="bi bi-briefcase"></i></div>
                                    <div>
                                        <div class="stat-number">5,000+</div>
                                        <div class="stat-label">Offres d'emploi</div>
                                    </div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-icon purple"><i class="bi bi-people"></i></div>
                                    <div>
                                        <div class="stat-number">50,000+</div>
                                        <div class="stat-label">Candidats inscrits</div>
                                    </div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-icon pink"><i class="bi bi-building"></i></div>
                                    <div>
                                        <div class="stat-number">2,500+</div>
                                        <div class="stat-label">Entreprises partenaires</div>
                                    </div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-icon cyan"><i class="bi bi-hand-thumbs-up"></i></div>
                                    <div>
                                        <div class="stat-number">98%</div>
                                        <div class="stat-label">Taux de satisfaction</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Features Section -->
        <section class="features" id="features">
            <div class="container">
                <h2 class="section-title">
                    Pourquoi nous <span class="gradient-text">choisir</span> ?
                </h2>
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="feature-icon">
                                <i class="bi bi-search"></i>
                            </div>
                            <h3 class="feature-title">Recherche Intelligente</h3>
                            <p class="feature-desc">
                                Trouvez exactement ce que vous cherchez grâce à nos filtres avancés et notre système de
                                matching.
                            </p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="feature-icon">
                                <i class="bi bi-chat-dots"></i>
                            </div>
                            <h3 class="feature-title">Communication Directe</h3>
                            <p class="feature-desc">
                                Échangez directement avec les candidats ou recruteurs via notre messagerie intégrée
                                sécurisée.
                            </p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="feature-icon">
                                <i class="bi bi-calendar-check"></i>
                            </div>
                            <h3 class="feature-title">Planification d'Entretiens</h3>
                            <p class="feature-desc">
                                Planifiez et gérez vos entretiens facilement avec notre système de calendrier intégré.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- CTA Section -->
        <section class="cta" id="about">
            <div class="container">
                <div class="cta-box">
                    <h2 class="cta-title">Prêt à transformer votre carrière ?</h2>
                    <p class="cta-desc">
                        Rejoignez des milliers de professionnels qui ont trouvé leur emploi idéal grâce à notre
                        plateforme.
                    </p>
                    <a href="register.jsp" class="btn btn-primary-hero">
                        <i class="bi bi-arrow-right-circle"></i> Créer mon compte
                    </a>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer>
            <div class="container">
                <p>&copy; 2024 Espace de Recrutement. Tous droits réservés.</p>
                <p class="mt-2">
                    <a href="#">Conditions d'utilisation</a> |
                    <a href="#">Politique de confidentialité</a> |
                    <a href="#">Contact</a>
                </p>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>