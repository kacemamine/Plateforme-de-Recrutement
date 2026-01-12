<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <title>Messagerie | Espace De Recrutement</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

                <style>
                    body {
                        font-family: 'Inter', sans-serif;
                        background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 50%, #f5f3ff 100%);
                        min-height: 100vh;
                    }

                    .inbox-container {
                        max-width: 900px;
                        margin: 30px auto;
                    }

                    .messages-header-premium {
                        background: white;
                        border-radius: 20px;
                        padding: 28px;
                        margin-bottom: 24px;
                        box-shadow: 0 10px 40px rgba(0, 0, 0, 0.04);
                        border: 1px solid #e2e8f0;
                        position: relative;
                        overflow: hidden;
                    }

                    .messages-header-premium::before {
                        content: '';
                        position: absolute;
                        left: 0;
                        top: 0;
                        bottom: 0;
                        width: 5px;
                        background: linear-gradient(180deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
                    }

                    .messages-header-premium h2 {
                        margin: 0;
                        font-weight: 700;
                        color: #1e293b;
                        display: flex;
                        align-items: center;
                        gap: 12px;
                    }

                    .messages-header-premium h2 i {
                        width: 48px;
                        height: 48px;
                        background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
                        border-radius: 14px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        color: white;
                        font-size: 1.3rem;
                        box-shadow: 0 8px 20px rgba(99, 102, 241, 0.3);
                    }

                    .message-list-container {
                        background: white;
                        border-radius: 20px;
                        border: 1px solid #e2e8f0;
                        overflow: hidden;
                        box-shadow: 0 10px 40px rgba(0, 0, 0, 0.04);
                    }

                    .message-item-enhanced {
                        padding: 20px 24px;
                        border-bottom: 1px solid #f1f5f9;
                        display: flex;
                        align-items: center;
                        gap: 16px;
                        transition: all 0.3s ease;
                        text-decoration: none;
                        color: inherit;
                    }

                    .message-item-enhanced:last-child {
                        border-bottom: none;
                    }

                    .message-item-enhanced:hover {
                        background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 100%);
                        padding-left: 32px;
                    }

                    .avatar-premium-wrapper {
                        position: relative;
                        flex-shrink: 0;
                    }

                    .avatar-premium-wrapper img {
                        width: 56px;
                        height: 56px;
                        border-radius: 50%;
                        border: 3px solid white;
                        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
                        object-fit: cover;
                    }

                    .unread-indicator {
                        position: absolute;
                        top: -2px;
                        right: -2px;
                        width: 16px;
                        height: 16px;
                        background: linear-gradient(135deg, #ef4444 0%, #f87171 100%);
                        border-radius: 50%;
                        border: 3px solid white;
                        animation: pulse 2s infinite;
                    }

                    .message-content-wrapper {
                        flex: 1;
                        min-width: 0;
                    }

                    .message-header-row {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 4px;
                    }

                    .sender-name-text {
                        font-weight: 700;
                        color: #1e293b;
                        font-size: 1rem;
                    }

                    .message-time-text {
                        font-size: 0.8rem;
                        color: #94a3b8;
                    }

                    .message-preview-text {
                        color: #64748b;
                        font-size: 0.9rem;
                        white-space: nowrap;
                        overflow: hidden;
                        text-overflow: ellipsis;
                    }

                    .message-status-wrapper {
                        display: flex;
                        flex-direction: column;
                        align-items: flex-end;
                        gap: 6px;
                        flex-shrink: 0;
                    }

                    .badge-pending {
                        background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%);
                        color: white;
                        padding: 5px 12px;
                        border-radius: 20px;
                        font-size: 0.75rem;
                        font-weight: 600;
                    }

                    .badge-new {
                        background: linear-gradient(135deg, #ef4444 0%, #f87171 100%);
                        color: white;
                        padding: 5px 12px;
                        border-radius: 20px;
                        font-size: 0.75rem;
                        font-weight: 600;
                        animation: pulse 2s infinite;
                    }

                    .badge-sent {
                        color: #94a3b8;
                        font-size: 0.8rem;
                    }

                    .btn-mark-read {
                        background: linear-gradient(135deg, #10b981 0%, #34d399 100%);
                        border: none;
                        padding: 4px 12px;
                        border-radius: 15px;
                        color: white;
                        font-size: 0.7rem;
                        font-weight: 600;
                    }

                    .empty-inbox-box {
                        text-align: center;
                        padding: 80px 40px;
                    }

                    .empty-inbox-icon {
                        width: 100px;
                        height: 100px;
                        background: linear-gradient(135deg, #f0f4ff 0%, #e0e7ff 100%);
                        border-radius: 50%;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        margin: 0 auto 24px;
                        animation: float 4s ease-in-out infinite;
                    }

                    .empty-inbox-icon i {
                        font-size: 2.5rem;
                        color: #6366f1;
                    }
                </style>
            </head>

            <body>

                <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom fixed-top shadow-sm">
                    <div class="container">
                        <a class="navbar-brand fw-bold d-flex align-items-center gap-2" href="profile">
                            <span style="font-size: 1.5rem;">🎯</span>
                            <span
                                style="background: linear-gradient(135deg, #6366f1, #8b5cf6); -webkit-background-clip: text; -webkit-text-fill-color: transparent; font-size: 1.3rem;">
                                Espace De Recrutement
                            </span>
                        </a>

                        <div class="collapse navbar-collapse justify-content-end">
                            <ul class="navbar-nav align-items-center gap-2">
                                <li class="nav-item">
                                    <a class="nav-link px-3 py-2 rounded-pill" href="offers">
                                        <i class="bi bi-briefcase me-1"></i> Offres
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link px-3 py-2 rounded-pill" href="profile">
                                        <i class="bi bi-person me-1"></i> Mon Profil
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link px-3 py-2 rounded-pill active" href="messages"
                                        style="background: linear-gradient(135deg, #f0f4ff, #e0e7ff); color: #6366f1;">
                                        <i class="bi bi-chat-dots me-1"></i> Messagerie
                                    </a>
                                </li>
                                <li class="nav-item ms-2">
                                    <a href="${pageContext.request.contextPath}/auth?action=logout"
                                        class="btn btn-outline-danger btn-sm rounded-pill px-3">
                                        <i class="bi bi-box-arrow-right"></i> Déconnexion
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </div>
                </nav>

                <div class="container inbox-container" style="margin-top: 100px;">

                    <div class="messages-header-premium">
                        <h2>
                            <i class="bi bi-chat-dots"></i>
                            Mes Messages
                        </h2>
                    </div>

                    <div class="message-list-container">

                        <c:forEach items="${messages}" var="msg">
                            <c:set var="isMe" value="${msg.sender.id == sessionScope.user.id}" />
                            <c:set var="interlocutor" value="${isMe ? msg.receiver : msg.sender}" />

                            <div class="message-item-enhanced">
                                <a href="chat?with=${interlocutor.id}"
                                    class="avatar-premium-wrapper text-decoration-none">
                                    <img src="https://ui-avatars.com/api/?name=${interlocutor.role == 'ENTREPRISE' ? interlocutor.nomEntreprise : interlocutor.prenom}&background=6366f1&color=fff&size=56"
                                        alt="Avatar">
                                    <c:if test="${!isMe && !msg.read && msg.approved}">
                                        <span class="unread-indicator"></span>
                                    </c:if>
                                </a>

                                <a href="chat?with=${interlocutor.id}"
                                    class="message-content-wrapper text-decoration-none">
                                    <div class="message-header-row">
                                        <span class="sender-name-text">
                                            <c:if test="${isMe}"><span class="text-muted fw-normal me-1">À :</span>
                                            </c:if>
                                            ${interlocutor.role == 'ENTREPRISE' ? interlocutor.nomEntreprise :
                                            interlocutor.prenom}
                                        </span>
                                        <span class="message-time-text">
                                            ${not empty msg.dateEnvoi ? msg.dateEnvoi.hour : '--'}:${not empty
                                            msg.dateEnvoi ? (msg.dateEnvoi.minute < 10 ? '0' : '' ) : '' }${not empty
                                                msg.dateEnvoi ? msg.dateEnvoi.minute : '--' } </span>
                                    </div>
                                    <div class="message-preview-text">
                                        <c:if test="${isMe}"><i class="bi bi-reply-fill text-muted me-1"></i></c:if>
                                        ${msg.contenu}
                                    </div>
                                </a>

                                <div class="message-status-wrapper">
                                    <c:choose>
                                        <c:when test="${!msg.approved}">
                                            <span class="badge-pending">
                                                <i class="bi bi-clock me-1"></i> En attente
                                            </span>
                                        </c:when>
                                        <c:when test="${!isMe && !msg.read}">
                                            <span class="badge-new">Nouveau</span>
                                            <form method="post"
                                                action="${pageContext.request.contextPath}/candidate/messages/mark">
                                                <input type="hidden" name="messageId" value="${msg.id}" />
                                                <button type="submit" class="btn-mark-read">
                                                    <i class="bi bi-check2"></i> Marquer lu
                                                </button>
                                            </form>
                                        </c:when>
                                        <c:when test="${isMe}">
                                            <span class="badge-sent">
                                                <i class="bi bi-check2-all text-success"></i> Envoyé
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge-sent">Lu</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </c:forEach>

                        <c:if test="${empty messages}">
                            <div class="empty-inbox-box">
                                <div class="empty-inbox-icon">
                                    <i class="bi bi-chat-square-dots"></i>
                                </div>
                                <h5 class="text-muted mb-3">Aucun message pour le moment</h5>
                                <p class="text-secondary mb-4">Postulez à des offres pour démarrer des conversations !
                                </p>
                                <a href="offers" class="btn btn-primary rounded-pill px-4">
                                    <i class="bi bi-briefcase me-2"></i> Voir les offres
                                </a>
                            </div>
                        </c:if>

                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>