package com.recrutement.controller;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.persistence.*;
import java.io.IOException;
import java.util.List;
import com.recrutement.model.User;
import com.recrutement.model.Candidate;
import com.recrutement.model.Entreprise;
import com.recrutement.model.Message;
import com.recrutement.model.Application;
import com.recrutement.model.Offer;
import com.recrutement.model.Interview;
import java.time.LocalDateTime;

@WebServlet("/admin/dashboard")
public class AdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private EntityManagerFactory emf;

    @Override
    public void init() {
        // CORRECTION ICI : "recrutementPU" (minuscule) pour correspondre à votre
        // persistence.xml
        emf = Persistence.createEntityManagerFactory("recrutementPU");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Optionnel : Vérifier si l'utilisateur connecté est bien ADMIN
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        EntityManager em = emf.createEntityManager();
        try {
            List<Candidate> candidats = em
                    .createQuery("SELECT c FROM Candidate c", Candidate.class)
                    .getResultList();

            List<Entreprise> entreprises = em
                    .createQuery("SELECT e FROM Entreprise e", Entreprise.class)
                    .getResultList();

            List<Message> pendingMessages = em
                    .createQuery(
                            "SELECT m FROM Message m WHERE m.isApproved = false ORDER BY m.dateEnvoi DESC",
                            Message.class)
                    .getResultList();

            Long totalMessages = em.createQuery("SELECT COUNT(m) FROM Message m", Long.class).getSingleResult();
            System.out.println("DEBUG: Total messages in DB: " + totalMessages);
            System.out.println("DEBUG: Pending messages found: " + pendingMessages.size());

            // AJOUT: Récupérer les entretiens planifiés (avec JOIN FETCH pour éviter
            // LazyInitializationException)
            List<Interview> interviews = em.createQuery(
                    "SELECT i FROM Interview i JOIN FETCH i.application a JOIN FETCH a.candidate JOIN FETCH a.offer JOIN FETCH a.offer.entreprise ORDER BY i.dateHeure ASC",
                    Interview.class).getResultList();

            // AJOUT: Récupérer TOUTES les candidatures
            List<Application> allApplications = em.createQuery(
                    "SELECT a FROM Application a JOIN FETCH a.candidate JOIN FETCH a.offer JOIN FETCH a.offer.entreprise ORDER BY a.dateCandidature DESC",
                    Application.class).getResultList();

            // Filtrer : Garder seulement celles qui n'ont pas encore d'entretien planifié
            java.util.Set<Long> scheduledAppIds = new java.util.HashSet<>();
            for (Interview i : interviews) {
                scheduledAppIds.add(i.getApplication().getId());
            }

            List<Application> unplannedApplications = new java.util.ArrayList<>();
            for (Application app : allApplications) {
                if (!scheduledAppIds.contains(app.getId())) {
                    unplannedApplications.add(app);
                }
            }

            request.setAttribute("candidats", candidats);
            request.setAttribute("entreprises", entreprises);
            request.setAttribute("pendingMessages", pendingMessages);
            request.setAttribute("applications", unplannedApplications); // ← Liste filtrée (en attente)
            request.setAttribute("interviews", interviews); // ← Liste des entretiens planifiés

            System.out.println("DEBUG: AdminServlet found " + pendingMessages.size() + " pending messages.");
            System.out
                    .println("DEBUG: AdminServlet found " + unplannedApplications.size() + " unplanned applications.");
            System.out.println("DEBUG: AdminServlet found " + interviews.size() + " scheduled interviews.");

            request.getRequestDispatcher("/vues/admin/dashboard.jsp")
                    .forward(request, response);
        } finally {
            em.close();
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String idStr = request.getParameter("id");

        if ("approve".equals(action) && idStr != null) {
            EntityManager em = emf.createEntityManager();
            EntityTransaction tx = em.getTransaction();
            try {
                tx.begin();
                Long userId = Long.parseLong(idStr);
                User userToApprove = em.find(User.class, userId);
                if (userToApprove != null) {
                    userToApprove.setApproved(true);
                }
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive())
                    tx.rollback();
                e.printStackTrace();
            } finally {
                em.close();
            }
        }

        if ("approve_message".equals(action) && idStr != null) {
            EntityManager em = emf.createEntityManager();
            EntityTransaction tx = em.getTransaction();
            try {
                tx.begin();
                Long msgId = Long.parseLong(idStr);
                Message msgToApprove = em.find(Message.class, msgId);
                if (msgToApprove != null) {
                    msgToApprove.setApproved(true);

                    // ON PEUT ENVOYER L'EMAIL ICI MAINTENANT
                    // (Logique d'envoi d'email simplifiée pour l'exemple - Idéalement dans une
                    // méthode utilitaire)
                }
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive())
                    tx.rollback();
                e.printStackTrace();
            } finally {
                em.close();
            }
        }

        if ("create_interview".equals(action)) {
            EntityManager em = emf.createEntityManager();
            EntityTransaction tx = em.getTransaction();
            try {
                tx.begin();
                Long appId = Long.parseLong(request.getParameter("applicationId"));
                Application app = em.find(Application.class, appId);

                if (app != null) {
                    Interview interview = new Interview();
                    interview.setApplication(app);
                    interview.setLienOuLieu(request.getParameter("lieu"));
                    interview.setNotes(request.getParameter("notes"));

                    String dateStr = request.getParameter("date"); // yyyy-MM-dd
                    String timeStr = request.getParameter("time"); // HH:mm
                    interview.setDateHeure(java.time.LocalDateTime.parse(dateStr + "T" + timeStr));

                    em.persist(interview);

                    // Optionnel : Mettre à jour le statut de la candidature
                    app.setStatut("ENTRETIEN_PROGRAMME");
                }

                tx.commit();
            } catch (Exception e) {
                if (tx.isActive())
                    tx.rollback();
                e.printStackTrace();
            } finally {
                em.close();
            }
            response.sendRedirect(request.getContextPath() + "/admin/dashboard?tab=interviews");
            return;
        }

        if ("delete_interview".equals(action) && idStr != null) {
            EntityManager em = emf.createEntityManager();
            EntityTransaction tx = em.getTransaction();
            try {
                tx.begin();
                Long intId = Long.parseLong(idStr);
                Interview i = em.find(Interview.class, intId);
                if (i != null)
                    em.remove(i);
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive())
                    tx.rollback();
            } finally {
                em.close();
            }
            response.sendRedirect(request.getContextPath() + "/admin/dashboard?tab=interviews");
            return;
        }

        if ("delete_message".equals(action) && idStr != null) {
            System.out.println("DEBUG: delete_message action received for ID: " + idStr);
            EntityManager em = emf.createEntityManager();
            EntityTransaction tx = em.getTransaction();
            try {
                tx.begin();
                Long msgId = Long.parseLong(idStr);
                Message msgToDelete = em.find(Message.class, msgId);
                if (msgToDelete != null) {
                    em.remove(msgToDelete);
                    System.out.println("DEBUG: Message deleted successfully.");
                } else {
                    System.out.println("DEBUG: Message not found or already deleted.");
                }
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive())
                    tx.rollback();
                e.printStackTrace();
            } finally {
                em.close();
            }
        }

        if ("delete".equals(action) && idStr != null) {
            EntityManager em = emf.createEntityManager();
            EntityTransaction tx = em.getTransaction();
            try {
                tx.begin();
                Long userId = Long.parseLong(idStr);
                User userToDelete = em.find(User.class, userId);

                if (userToDelete != null) {
                    // --- NETTOYAGE AVANT SUPPRESSION (Pour éviter erreur Foreign Key) ---

                    // 1. Supprimer les messages liés (Envoyés OU Reçus)
                    em.createQuery("DELETE FROM Message m WHERE m.sender.id = :id OR m.receiver.id = :id")
                            .setParameter("id", userId)
                            .executeUpdate();

                    // 2. Si c'est une Entreprise, supprimer ses offres (et les candidatures liées
                    // aux offres)
                    if (userToDelete instanceof Entreprise) {
                        // D'abord les candidatures liées aux offres de cette entreprise
                        // (Note: C'est complexe en JPQL pur, souvent le cascade DELETE SQL gère ça,
                        // mais on supprime l'offre, ce qui devrait suffire si CascadeType.REMOVE est
                        // mis sur Applications)

                        // 1. D'abord supprimer les applications liées aux offres de l'entreprise
                        em.createQuery("DELETE FROM Application a WHERE a.offer.entreprise.id = :id")
                                .setParameter("id", userId)
                                .executeUpdate();

                        // 2. Suppression des offres
                        em.createQuery("DELETE FROM Offer o WHERE o.entreprise.id = :id")
                                .setParameter("id", userId)
                                .executeUpdate();
                    }

                    // 3. Si c'est un Candidat, supprimer ses candidatures (Applications)
                    if (userToDelete instanceof Candidate) {
                        em.createQuery("DELETE FROM Application a WHERE a.candidate.id = :id")
                                .setParameter("id", userId)
                                .executeUpdate();
                    }

                    // 4. Enfin, supprimer l'utilisateur
                    em.remove(userToDelete);
                }
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive())
                    tx.rollback();
                e.printStackTrace();
            } finally {
                em.close();
            }
        }
        // Recharger la page après suppression
        response.sendRedirect(request.getContextPath() + "/admin/dashboard?tab=messages");
    }

    @Override
    public void destroy() {
        if (emf != null && emf.isOpen()) {
            emf.close();
        }
    }
}