package com.recrutement.controller;

import java.io.File;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import com.recrutement.model.*;
import com.recrutement.model.Interview;
import jakarta.persistence.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.recrutement.util.EmailUtility; // Import important

@WebServlet("/entreprise/*")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class EntrepriseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EntityManagerFactory emf;

    @Override
    public void init() throws ServletException {
        emf = Persistence.createEntityManagerFactory("recrutementPU");
    }

    @Override
    public void destroy() {
        if (emf != null && emf.isOpen())
            emf.close();
    }

    // --- GET ---
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"ENTREPRISE".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String path = request.getPathInfo();

        if (path == null || path.equals("/") || path.equals("/dashboard")) {
            afficherDashboard(request, response, user.getId());
        } else if (path.equals("/messages")) {
            afficherBoiteReception(request, response, user.getId());
        } else if (path.equals("/offer/new")) {
            request.getRequestDispatcher("/vues/entreprise/offer_form.jsp").forward(request, response);
        } else if (path.equals("/offer/edit")) {
            afficherFormulaireEdition(request, response, user.getId());
        } else if (path.equals("/offer/delete")) {
            supprimerOffre(request, response, user.getId());
        } else if (path.equals("/profile/edit")) {
            afficherFormulaireProfil(request, response, user.getId());
        } else if (path.equals("/offer/applications")) {
            afficherCandidatures(request, response, user.getId());
        } else if (path.equals("/candidate/profile")) {
            afficherProfilCandidat(request, response);

            // --- CHAT ---
        } else if (path.equals("/chat")) {
            ouvrirChat(request, response, user.getId());
        } else {
            response.sendRedirect(request.getContextPath() + "/entreprise/dashboard");
        }
    }

    // --- POST ---
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"ENTREPRISE".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String path = request.getPathInfo();

        if (path != null && path.equals("/offer/save")) {
            sauvegarderOffre(request, response, user.getId());
        } else if (path != null && path.equals("/profile/save")) {
            sauvegarderProfil(request, response, user.getId());
        } else if (path != null && path.equals("/messages/mark")) {
            marquerMessageLu(request, response, user.getId());

            // --- ENVOI MESSAGE CHAT ---
        } else if (path != null && path.equals("/chat/send")) {
            envoyerMessageChat(request, response, user);
        } else {
            response.sendRedirect(request.getContextPath() + "/entreprise/dashboard");
        }
    }

    // --- MÉTHODES CHAT ---

    private void ouvrirChat(HttpServletRequest request, HttpServletResponse response, Long currentUserId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            Long candidateId = Long.parseLong(request.getParameter("with"));
            User candidat = em.find(User.class, candidateId);

            // Marquer comme lu les messages reçus par l'entreprise depuis ce candidat
            EntityTransaction tx = em.getTransaction();
            try {
                tx.begin();
                em.createQuery(
                        "UPDATE Message m SET m.isRead = true WHERE m.receiver.id = :me AND m.sender.id = :other AND m.isRead = false")
                        .setParameter("me", currentUserId)
                        .setParameter("other", candidateId)
                        .executeUpdate();
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive())
                    tx.rollback();
            }

            List<Message> discussion = em.createQuery(
                    "SELECT m FROM Message m WHERE (m.sender.id = :me AND m.receiver.id = :other) OR (m.sender.id = :other AND m.receiver.id = :me AND m.isApproved = true) ORDER BY m.dateEnvoi ASC",
                    Message.class)
                    .setParameter("me", currentUserId)
                    .setParameter("other", candidateId)
                    .getResultList();

            request.setAttribute("interlocuteur", candidat);
            request.setAttribute("messages", discussion);
            request.getRequestDispatcher("/vues/entreprise/chat.jsp").forward(request, response);
        } finally {
            em.close();
        }
    }

    // --- C'est ici que j'ai corrigé le doublon. Voici la version UNIQUE et
    // COMPLÈTE ---
    private void envoyerMessageChat(HttpServletRequest request, HttpServletResponse response, User sender)
            throws IOException {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Long receiverId = Long.parseLong(request.getParameter("receiverId"));
            User receiver = em.find(User.class, receiverId); // Ici c'est un User générique

            String contenuMessage = request.getParameter("contenu");

            // 1. Sauvegarde en BDD
            Message msg = new Message();
            msg.setSender(sender);
            msg.setReceiver(receiver);
            msg.setContenu(contenuMessage);
            msg.setApproved(false);

            em.persist(msg);
            tx.commit();

            // 2. ENVOI DE L'EMAIL (DÉSACTIVÉ POUR APPROBATION)
            /*
             * try {
             * // On prépare le nom pour l'email
             * String nomDestinataire = "Candidat";
             * 
             * // C'est ICI la correction : on vérifie et on "cast" (convertit) en Candidate
             * if (receiver instanceof Candidate) {
             * nomDestinataire = ((Candidate) receiver).getPrenom();
             * }
             * 
             * String sujet = "Nouveau message de " + ((Entreprise)
             * sender).getNomEntreprise();
             * String corps = "Bonjour " + nomDestinataire + ",\n\n"
             * + "Vous avez reçu un nouveau message sur JobRecruit :\n\n"
             * + "\"" + contenuMessage + "\"\n\n"
             * + "Connectez-vous pour répondre : http://localhost:8080/JobRecrutementApp";
             * 
             * // On envoie l'email à l'adresse du User (qui existe bien dans User)
             * EmailUtility.sendEmail(receiver.getEmail(), sujet, corps);
             * 
             * } catch (Exception e) {
             * // On affiche l'erreur dans la console mais on ne bloque pas l'utilisateur
             * System.err.println("❌ Erreur envoi email : " + e.getMessage());
             * }
             */

            // 3. Redirection
            response.sendRedirect(request.getContextPath() + "/entreprise/chat?with=" + receiverId);

        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=chat_error");
        } finally {
            em.close();
        }
    }
    // --- AUTRES MÉTHODES (inchangées) ---

    private void afficherDashboard(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            Entreprise entreprise = em.find(Entreprise.class, userId);
            if (entreprise == null) {
                request.getSession().invalidate();
                response.sendRedirect(request.getContextPath() + "/index.jsp?error=session_expired");
                return;
            }
            em.refresh(entreprise);
            if (entreprise.getOffres() != null) {
                entreprise.getOffres().size();
                // Fix: Initialize applications for each offer to avoid
                // LazyInitializationException in JSP
                for (Offer offer : entreprise.getOffres()) {
                    if (offer.getApplications() != null) {
                        offer.getApplications().size();
                    }
                }
            }

            // Compter les messages non lus pour l'entreprise
            Long unread = em.createQuery(
                    "SELECT COUNT(m) FROM Message m WHERE m.receiver.id = :userId AND m.isRead = false", Long.class)
                    .setParameter("userId", userId)
                    .getSingleResult();

            request.setAttribute("unreadCount", unread);
            request.setAttribute("entreprise", entreprise);
            request.getRequestDispatcher("/vues/entreprise/dashboard.jsp").forward(request, response);
        } finally {
            em.close();
        }
    }

    private void afficherBoiteReception(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            List<Message> messages = em.createQuery(
                    "SELECT m FROM Message m WHERE m.receiver.id = :userId AND m.isApproved = true ORDER BY m.dateEnvoi DESC",
                    Message.class)
                    .setParameter("userId", userId)
                    .getResultList();

            Long unread = em.createQuery(
                    "SELECT COUNT(m) FROM Message m WHERE m.receiver.id = :userId AND m.isRead = false", Long.class)
                    .setParameter("userId", userId)
                    .getSingleResult();

            request.setAttribute("messages", messages);
            request.setAttribute("unreadCount", unread);
            request.getRequestDispatcher("/vues/entreprise/my_messages.jsp").forward(request, response);
        } finally {
            em.close();
        }
    }

    private void sauvegarderOffre(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws IOException {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Entreprise entreprise = em.find(Entreprise.class, userId);
            String idParam = request.getParameter("id");
            Offer offer;
            if (idParam != null && !idParam.isEmpty()) {
                offer = em.find(Offer.class, Long.parseLong(idParam));
                if (offer == null || !offer.getEntreprise().getId().equals(userId)) {
                    response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=unauthorized");
                    return;
                }
            } else {
                offer = new Offer();
                offer.setEntreprise(entreprise);
                offer.setDatePublication(LocalDate.now());
                entreprise.getOffres().add(offer);
            }
            offer.setTitre(request.getParameter("titre"));
            offer.setDescription(request.getParameter("description"));
            offer.setTypeContrat(request.getParameter("typeContrat"));
            offer.setLocalisation(request.getParameter("localisation"));
            String salaireStr = request.getParameter("salaire");
            if (salaireStr != null && !salaireStr.isEmpty()) {
                offer.setSalaire(Double.parseDouble(salaireStr));
            }
            if (idParam == null || idParam.isEmpty()) {
                em.persist(offer);
            }
            tx.commit();
            response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?msg=saved");
        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
            response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=save_failed");
        } finally {
            em.close();
        }
    }

    private void supprimerOffre(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws IOException {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Long offerId = Long.parseLong(request.getParameter("id"));
            Offer offer = em.find(Offer.class, offerId);
            if (offer != null && offer.getEntreprise().getId().equals(userId)) {
                em.remove(offer);
                tx.commit();
                response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?msg=deleted");
            } else {
                response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=delete_failed");
            }
        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
            response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=exception");
        } finally {
            em.close();
        }
    }

    private void afficherFormulaireEdition(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            Long offerId = Long.parseLong(request.getParameter("id"));
            Offer offer = em.find(Offer.class, offerId);
            if (offer != null && offer.getEntreprise().getId().equals(userId)) {
                request.setAttribute("offre", offer);
                request.getRequestDispatcher("/vues/entreprise/offer_form.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=unauthorized");
            }
        } finally {
            em.close();
        }
    }

    private void sauvegarderProfil(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws IOException, ServletException {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Entreprise entreprise = em.find(Entreprise.class, userId);
            entreprise.setNomEntreprise(request.getParameter("nomEntreprise"));
            entreprise.setAdresse(request.getParameter("adresse"));
            entreprise.setSecteurActivite(request.getParameter("secteurActivite"));
            entreprise.setDescription(request.getParameter("description"));
            Part filePart = request.getPart("logo");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = "logo_" + userId + "_" + System.currentTimeMillis() + ".jpg";
                filePart.write(
                        getServletContext().getRealPath("") + File.separator + "uploads" + File.separator + fileName);
                entreprise.setLogo(fileName);
            }
            tx.commit();
            request.getSession().setAttribute("user", entreprise);
            response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?msg=profile_updated");
        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
            response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=update_failed");
        } finally {
            em.close();
        }
    }

    private void afficherFormulaireProfil(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            Entreprise entreprise = em.find(Entreprise.class, userId);
            request.setAttribute("entreprise", entreprise);
            request.getRequestDispatcher("/vues/entreprise/profile_form.jsp").forward(request, response);
        } finally {
            em.close();
        }
    }

    private void afficherCandidatures(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            Long offerId = Long.parseLong(request.getParameter("id"));
            Offer offer = em.find(Offer.class, offerId);
            if (offer != null && offer.getEntreprise().getId().equals(userId)) {
                if (offer.getApplications() != null) {
                    offer.getApplications().size();
                }
                request.setAttribute("offre", offer);
                request.getRequestDispatcher("/vues/entreprise/application_list.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=unauthorized");
            }
        } finally {
            em.close();
        }
    }

    private void afficherProfilCandidat(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isEmpty()) {
                Long candidateId = Long.parseLong(idParam);
                Candidate candidat = em.find(Candidate.class, candidateId);
                if (candidat != null) {
                    request.setAttribute("candidat", candidat);
                    request.getRequestDispatcher("/vues/entreprise/candidate_view.jsp").forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/entreprise/dashboard?error=candidate_not_found");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/entreprise/dashboard");
            }
        } finally {
            em.close();
        }
    }

    // Marquer un message comme lu (action POST)
    private void marquerMessageLu(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws IOException {
        String msgIdParam = request.getParameter("messageId");
        if (msgIdParam == null || msgIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/entreprise/messages");
            return;
        }
        Long msgId = Long.parseLong(msgIdParam);
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Message m = em.find(Message.class, msgId);
            if (m != null && m.getReceiver() != null && m.getReceiver().getId().equals(userId)) {
                m.setRead(true);
                em.merge(m);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
        } finally {
            em.close();
        }
        response.sendRedirect(request.getContextPath() + "/entreprise/messages");
    }
}