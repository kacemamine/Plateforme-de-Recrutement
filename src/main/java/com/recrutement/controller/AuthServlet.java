package com.recrutement.controller;

import java.io.IOException;
import com.recrutement.model.*;
import jakarta.persistence.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EntityManagerFactory emf;

    @Override
    public void init() throws ServletException {
        emf = Persistence.createEntityManagerFactory("recrutementPU");
    }

    @Override
    public void destroy() {
        if (emf != null && emf.isOpen()) {
            emf.close();
        }
    }

    // Gestion de la déconnexion
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate(); // Détruit la session
            }
            response.sendRedirect("index.jsp?msg=logged_out");
        } else {
            response.sendRedirect("index.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("register".equals(action)) {
            registerUser(request, response);
        } else if ("login".equals(action)) {
            loginUser(request, response);
        } else {
            response.sendRedirect("index.jsp");
        }
    }

    private void registerUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            String role = request.getParameter("role");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            User newUser = null;

            if ("CANDIDATE".equals(role)) {
                Candidate cand = new Candidate();
                cand.setEmail(email);
                cand.setPassword(password);
                cand.setRole("CANDIDATE");
                cand.setTitreProfil(request.getParameter("titreProfil"));

                // Ajout des nouveaux champs pour éviter les erreurs null
                cand.setNom(request.getParameter("nom") != null ? request.getParameter("nom") : "Nom");
                cand.setPrenom(request.getParameter("prenom") != null ? request.getParameter("prenom") : "Prenom");

                newUser = cand;

            } else if ("ENTREPRISE".equals(role)) {
                Entreprise ent = new Entreprise();
                ent.setEmail(email);
                ent.setPassword(password);
                ent.setRole("ENTREPRISE");
                ent.setNomEntreprise(request.getParameter("nomEntreprise"));
                ent.setAdresse(request.getParameter("adresse"));
                newUser = ent;
            }

            if (newUser != null) {
                em.persist(newUser);
                tx.commit();
                response.sendRedirect("index.jsp?msg=registered");
            } else {
                response.sendRedirect("register.jsp?error=invalid_role");
            }

        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=exception");
        } finally {
            em.close();
        }
    }

    // --- C'EST ICI QUE LA MODIFICATION ADMIN A ETE FAITE ---
    private void loginUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        EntityManager em = emf.createEntityManager();

        try {
            // Requête JPA pour trouver l'utilisateur
            TypedQuery<User> query = em.createQuery(
                    "SELECT u FROM User u WHERE u.email = :email AND u.password = :password", User.class);

            query.setParameter("email", email);
            query.setParameter("password", password);

            User user = query.getSingleResult();

            // Création de la session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // Redirection intelligente selon le rôle
            String contextPath = request.getContextPath(); // Pour avoir le chemin complet

            if ("ADMIN".equals(user.getRole()) || user instanceof Admin) {
                // 1. Redirection vers le Dashboard ADMIN
                response.sendRedirect(contextPath + "/admin/dashboard");

            } else {
                // Vérification de l'approbation pour les non-admins
                if (!user.isApproved()) {
                    response.sendRedirect(request.getContextPath() + "/index.jsp?error=not_approved");
                    return;
                }

                if ("CANDIDATE".equals(user.getRole())) {
                    // 2. Redirection vers le Profil CANDIDAT
                    response.sendRedirect(contextPath + "/candidate/profile");

                } else if ("ENTREPRISE".equals(user.getRole())) {
                    // 3. Redirection vers le Dashboard ENTREPRISE
                    response.sendRedirect(contextPath + "/entreprise/dashboard");

                } else {
                    response.sendRedirect("index.jsp");
                }
            }

        } catch (NoResultException e) {
            response.sendRedirect("index.jsp?error=invalid_credentials");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=unknown");
        } finally {
            em.close();
        }
    }
}