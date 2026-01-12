<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <title>Messagerie - Recruteur | Espace De Recrutement</title>

                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            </head>

            <body>

                <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom fixed-top">
                    <div class="container">
                        <a class="navbar-brand fw-bold" href="dashboard"
                            style="color:var(--primary); font-size:1.4rem;">
                            🏢 Espace De Recrutement - Recruteur
                        </a>

                        <div class="d-flex align-items-center">
                            <a href="dashboard" class="nav-link">Tableau de bord</a>
                            <a href="messages" class="nav-link active"
                                style="color:#6f42c1; font-weight:700;">Messagerie
                                <span class="badge bg-danger ms-2">${unreadCount}</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/auth?action=logout"
                                class="btn btn-outline-primary btn-sm rounded-pill ms-3"><i
                                    class="bi bi-box-arrow-right"></i> Déconnexion</a>
                        </div>
                    </div>
                </nav>

                <div class="container" style="margin-top:100px; max-width:900px;">
                    <div class="mb-4">
                        <h3 class="fw-bold"><i class="bi bi-chat-dots"></i> Mes messages</h3>
                    </div>

                    <div class="list-group">
                        <c:forEach items="${messages}" var="msg">
                            <div class="list-group-item d-flex justify-content-between align-items-start">
                                <c:set var="isMe" value="${msg.sender.id == sessionScope.user.id}" />
                                <c:set var="interlocutor" value="${isMe ? msg.receiver : msg.sender}" />

                                <a class="flex-grow-1 text-decoration-none text-reset"
                                    href="chat?with=${interlocutor.id}">
                                    <div class="ms-2 me-auto">
                                        <div class="fw-bold">
                                            <c:if test="${isMe}"><span class="text-muted small me-2">À :</span></c:if>
                                            <c:choose>
                                                <c:when test="${not empty interlocutor.nomEntreprise}">
                                                    ${interlocutor.nomEntreprise}</c:when>
                                                <c:otherwise>${interlocutor.prenom} ${interlocutor.nom}</c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="text-truncate" style="max-width:600px;">
                                            <c:if test="${isMe}"><i class="bi bi-reply-fill text-muted me-1"></i></c:if>
                                            ${msg.contenu}
                                        </div>
                                    </div>
                                </a>

                                <div class="ms-3 text-end d-flex flex-column align-items-end">
                                    <small class="text-muted">${not empty msg.dateEnvoi ? msg.dateEnvoi.hour :
                                        '--'}:${not empty msg.dateEnvoi ? msg.dateEnvoi.minute : '--'}</small>

                                    <c:choose>
                                        <c:when test="${!msg.approved}">
                                            <div class="mt-1"><span class="badge bg-warning text-dark">En attente</span>
                                            </div>
                                        </c:when>
                                        <c:when test="${!isMe && !msg.read}">
                                            <div class="mt-1"><span class="badge bg-danger">Nouveau</span></div>
                                            <form method="post"
                                                action="${pageContext.request.contextPath}/entreprise/messages/mark"
                                                class="mt-2">
                                                <input type="hidden" name="messageId" value="${msg.id}" />
                                                <button type="submit" class="btn btn-sm btn-outline-success">Marquer
                                                    lu</button>
                                            </form>
                                        </c:when>
                                        <c:when test="${isMe}">
                                            <div class="mt-1"><small class="text-muted"><i class="bi bi-check2-all"></i>
                                                    Envoyé</small></div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="mt-2"><small class="text-muted">Lu</small></div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </c:forEach>

                        <c:if test="${empty messages}">
                            <div class="text-center p-5 bg-white rounded border">
                                <h5 class="text-muted">Aucun message</h5>
                                <p class="text-secondary small">Commencez à échanger avec des candidats depuis les
                                    profils ou les candidatures.</p>
                            </div>
                        </c:if>
                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>