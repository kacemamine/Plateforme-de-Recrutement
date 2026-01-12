package com.recrutement.controller;

import java.io.File;
import java.io.IOException;
import java.util.List;
import com.recrutement.model.*;
import com.recrutement.model.Interview;
import com.recrutement.util.EmailUtility;
import jakarta.persistence.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/candidate/*")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class CandidateServlet extends HttpServlet {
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

        if (user == null || !"CANDIDATE".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String path = request.getPathInfo();

        if (path == null || path.equals("/profile")) {
            afficherProfil(request, response, user.getId());
        } else if (path.equals("/offers")) {
            afficherToutesLesOffres(request, response);
        } else if (path.equals("/profile/edit")) {
            afficherFormulaireEdit(request, response, user.getId());
        } else if (path.equals("/apply")) {
            afficherFormulaireCandidature(request, response);
        } else if (path.equals("/messages")) {
            afficherBoiteReception(request, response, user.getId());
        } else if (path.equals("/apply")) {
            afficherFormulaireCandidature(request, response);

            // --- CHAT ---
        } else if (path.equals("/chat")) {
            ouvrirChat(request, response, user.getId());

        } else {
            response.sendRedirect(request.getContextPath() + "/candidate/profile");
        }
    }

    // --- POST ---
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"CANDIDATE".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String path = request.getPathInfo();

        if (path != null && path.equals("/profile/save")) {
            sauvegarderProfil(request, response, user.getId());
        } else if (path != null && path.equals("/apply/save")) {
            sauvegarderCandidature(request, response, user.getId());
        } else if (path != null && path.equals("/messages/mark")) {
            marquerMessageLu(request, response, user.getId());

            // --- ENVOI MESSAGE CHAT ---
        } else if (path.equals("/chat/send")) {
            envoyerMessageChat(request, response, user);
        } else {
            response.sendRedirect(request.getContextPath() + "/candidate/profile");
        }
    }

    // ============================================================
    // MÉTHODES MÉTIER
    // ============================================================

    // --- 1. MESSAGERIE & CHAT ---

    private void ouvrirChat(HttpServletRequest request, HttpServletResponse response, Long currentUserId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            // On récupère l'ID de l'entreprise avec qui on veut parler
            Long contactId = Long.parseLong(request.getParameter("with"));
            User contact = em.find(User.class, contactId);

            // Marquer les messages comme lus (ceux envoyés à l'utilisateur courant par
            // l'interlocuteur)
            EntityTransaction tx = em.getTransaction();
            try {
                tx.begin();
                em.createQuery(
                        "UPDATE Message m SET m.isRead = true WHERE m.receiver.id = :me AND m.sender.id = :other AND m.isRead = false")
                        .setParameter("me", currentUserId)
                        .setParameter("other", contactId)
                        .executeUpdate();
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive())
                    tx.rollback();
            }

            // Requête Chat : Récupère la conversation complète
            List<Message> discussion = em.createQuery(
                    "SELECT m FROM Message m WHERE (m.sender.id = :me AND m.receiver.id = :other) OR (m.sender.id = :other AND m.receiver.id = :me AND m.isApproved = true) ORDER BY m.dateEnvoi ASC",
                    Message.class)
                    .setParameter("me", currentUserId)
                    .setParameter("other", contactId)
                    .getResultList();

            request.setAttribute("interlocuteur", contact);
            request.setAttribute("messages", discussion);
            request.getRequestDispatcher("/vues/candidate/chat.jsp").forward(request, response);
        } finally {
            em.close();
        }
    }

    private void envoyerMessageChat(HttpServletRequest request, HttpServletResponse response, User sender)
            throws IOException {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            System.out.println("DEBUG: EnvoyerMessageChat params - receiverId: " + request.getParameter("receiverId")
                    + ", content: " + request.getParameter("contenu"));
            Long receiverId = Long.parseLong(request.getParameter("receiverId"));
            User receiver = em.find(User.class, receiverId);
            System.out.println("DEBUG: Found receiver: " + (receiver != null ? receiver.getEmail() : "null"));

            Message msg = new Message();
            msg.setSender(sender);
            msg.setReceiver(receiver);
            msg.setContenu(request.getParameter("contenu"));
            msg.setApproved(false); // Nécessite approbation admin

            em.persist(msg);
            tx.commit();
            System.out.println("DEBUG: Message persisted successfully.");

            // L'email sera envoyé APRES approbation par l'admin (désactivé ici)
            /*
             * try {
             * String nomDestinataire = "Recruteur";
             * if (receiver instanceof Entreprise) {
             * nomDestinataire = ((Entreprise) receiver).getNomEntreprise();
             * } else if (receiver instanceof Candidate) {
             * nomDestinataire = ((Candidate) receiver).getPrenom();
             * }
             * String sujet = "Nouveau message de " + (sender instanceof Candidate ?
             * ((Candidate)sender).getPrenom() : "Utilisateur");
             * String corps = "Bonjour " + nomDestinataire +
             * ",\n\nVous avez reçu un nouveau message sur JobRecruit :\n\n" +
             * msg.getContenu() +
             * "\n\nConnectez-vous pour répondre : http://localhost:8080/JobRecrutementApp";
             * EmailUtility.sendEmail(receiver.getEmail(), sujet, corps);
             * } catch (Exception e) {
             * System.err.println("❌ Erreur envoi email (candidate->receiver) : " +
             * e.getMessage());
             * }
             */

            // Redirection vers la conversation
            response.sendRedirect(request.getContextPath() + "/candidate/chat?with=" + receiverId);

        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/candidate/messages?error=true&msg="
                    + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
        } finally {
            em.close();
        }
    }

    private void afficherBoiteReception(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            List<Message> messages = em.createQuery(
                    "SELECT m FROM Message m WHERE (m.receiver.id = :userId AND m.isApproved = true) OR (m.sender.id = :userId) ORDER BY m.dateEnvoi DESC",
                    Message.class)
                    .setParameter("userId", userId)
                    .getResultList();
            // Compter les messages non lus
            Long unread = em.createQuery(
                    "SELECT COUNT(m) FROM Message m WHERE m.receiver.id = :userId AND m.isRead = false", Long.class)
                    .setParameter("userId", userId)
                    .getSingleResult();
            request.setAttribute("unreadCount", unread);
            request.setAttribute("messages", messages);
            request.getRequestDispatcher("/vues/candidate/my_messages.jsp").forward(request, response);
        } finally {
            em.close();
        }
    }

    // --- 2. CANDIDATURES ---

    private void afficherFormulaireCandidature(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            Long offerId = Long.parseLong(request.getParameter("id"));
            Offer offer = em.find(Offer.class, offerId);

            if (offer != null) {
                request.setAttribute("offre", offer);
                request.getRequestDispatcher("/vues/candidate/apply_form.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/candidate/offers?error=not_found");
            }
        } finally {
            em.close();
        }
    }

    private void sauvegarderCandidature(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws IOException, ServletException {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();

            // 1. Récupération des IDs
            Long offerId = Long.parseLong(request.getParameter("offerId"));
            Offer offer = em.find(Offer.class, offerId);
            Candidate candidate = em.find(Candidate.class, userId);

            if (offer != null && candidate != null) {
                Application app = new Application();
                app.setOffer(offer);
                app.setCandidate(candidate);

                // 2. Remplissage des infos (SANS LA DATE pour éviter l'erreur)
                // app.setDatePostulation(new java.util.Date()); // <-- Ligne supprimée
                // app.setStatut("EN_ATTENTE"); // <-- Supprimez aussi celle-ci si "setStatut"
                // est souligné en rouge

                app.setLettreMotivation(request.getParameter("lettreMotivation"));

                // 3. Gestion du CV (Upload)
                Part filePart = request.getPart("cv");
                if (filePart != null && filePart.getSize() > 0) {
                    String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads"
                            + File.separator + "cv";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists())
                        uploadDir.mkdirs();

                    String fileName = "cv_" + userId + "_off" + offerId + "_" + System.currentTimeMillis() + ".pdf";
                    filePart.write(uploadPath + File.separator + fileName);

                    app.setCv(fileName);
                }

                // 4. Sauvegarde
                em.persist(app);
                tx.commit();

                response.sendRedirect(request.getContextPath() + "/candidate/offers?msg=applied");
            } else {
                response.sendRedirect(request.getContextPath() + "/candidate/offers?error=failed");
            }
        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/candidate/offers?error=exception");
        } finally {
            em.close();
        }
    }

    // --- 3. PROFIL & OFFRES ---

    private void afficherProfil(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            Candidate candidate = em.find(Candidate.class, userId);

            // AJOUT: Récupérer les entretiens du candidat
            List<Interview> interviews = em.createQuery(
                    "SELECT i FROM Interview i WHERE i.application.candidate.id = :uid ORDER BY i.dateHeure ASC",
                    Interview.class)
                    .setParameter("uid", userId)
                    .getResultList();

            request.setAttribute("candidat", candidate);
            request.setAttribute("interviews", interviews);
            request.getRequestDispatcher("/vues/candidate/profile.jsp").forward(request, response);
        } finally {
            em.close();
        }
    }

    private void afficherToutesLesOffres(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            List<Offer> offres = em.createQuery("SELECT o FROM Offer o JOIN FETCH o.entreprise", Offer.class)
                    .getResultList();
            request.setAttribute("offres", offres);
            request.getRequestDispatcher("/vues/candidate/offer_list.jsp").forward(request, response);
        } finally {
            em.close();
        }
    }

    private void afficherFormulaireEdit(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws ServletException, IOException {
        EntityManager em = emf.createEntityManager();
        try {
            Candidate candidate = em.find(Candidate.class, userId);
            request.setAttribute("candidat", candidate);
            request.getRequestDispatcher("/vues/candidate/profile_form.jsp").forward(request, response);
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
            Candidate candidate = em.find(Candidate.class, userId);

            candidate.setNom(request.getParameter("nom"));
            candidate.setPrenom(request.getParameter("prenom"));
            candidate.setEmail(request.getParameter("email"));
            candidate.setTitreProfil(request.getParameter("titreProfil"));
            candidate.setBio(request.getParameter("bio"));

            Part filePart = request.getPart("photo");
            if (filePart != null && filePart.getSize() > 0) {
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists())
                    uploadDir.mkdir();
                String fileName = "user_" + userId + "_" + System.currentTimeMillis() + ".jpg";
                filePart.write(uploadPath + File.separator + fileName);
                candidate.setPhoto(fileName);
            }

            tx.commit();
            request.getSession().setAttribute("user", candidate);
            response.sendRedirect(request.getContextPath() + "/candidate/profile?msg=updated");
        } catch (Exception e) {
            if (tx.isActive())
                tx.rollback();
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/candidate/profile?error=update_failed");
        } finally {
            em.close();
        }
    }

    // Marquer un message comme lu (action POST)
    private void marquerMessageLu(HttpServletRequest request, HttpServletResponse response, Long userId)
            throws IOException {
        String msgIdParam = request.getParameter("messageId");
        if (msgIdParam == null || msgIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/candidate/messages");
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
        response.sendRedirect(request.getContextPath() + "/candidate/messages");
    }
}