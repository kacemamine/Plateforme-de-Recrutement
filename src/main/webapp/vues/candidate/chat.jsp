<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Discussion - ${interlocuteur.nomEntreprise}</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

            <style>
                body {
                    background: linear-gradient(135deg, var(--bg-light) 0%, #f1f5f9 100%);
                    height: 100vh;
                    display: flex;
                    flex-direction: column;
                    overflow: hidden;
                    padding-top: 0;
                }

                /* --- HEADER (Style moderne) --- */
                .chat-header {
                    background: white;
                    border-bottom: 1px solid var(--border);
                    padding: 12px 20px;
                    display: flex;
                    align-items: center;
                    height: 70px;
                    flex-shrink: 0;
                    z-index: 10;
                    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
                }

                .chat-back-btn {
                    color: var(--text-gray);
                    text-decoration: none;
                    margin-right: 15px;
                    font-size: 1.3rem;
                    transition: all 0.2s ease;
                    width: 44px;
                    height: 44px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    border-radius: 8px;
                }

                .chat-back-btn:hover {
                    color: var(--primary);
                    background-color: var(--primary-light);
                }

                .chat-header-info {
                    flex: 1;
                }

                .chat-header-title {
                    font-weight: 700;
                    color: var(--text-dark);
                    margin: 0;
                    font-size: 1.1rem;
                }

                .chat-header-status {
                    font-size: 0.8rem;
                    color: var(--text-gray);
                }

                /* --- ZONE DE CHAT --- */
                .chat-box {
                    flex: 1;
                    overflow-y: auto;
                    padding: 20px;
                    display: flex;
                    flex-direction: column;
                    gap: 12px;
                }

                /* --- BULLES DE MESSAGE --- */
                .message-row {
                    display: flex;
                    align-items: flex-end;
                    margin-bottom: 8px;
                    max-width: 85%;
                    animation: slideInRight 0.3s ease;
                }

                /* Messages Reçus (Gauche) */
                .row-received {
                    align-self: flex-start;
                }

                .bubble-received {
                    background-color: white;
                    color: var(--text-dark);
                    padding: 12px 16px;
                    border-radius: 12px 12px 12px 4px;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                    position: relative;
                    border-left: 4px solid var(--primary);
                    word-wrap: break-word;
                }

                /* Messages Envoyés (Droite - MOI) */
                .row-sent {
                    align-self: flex-end;
                    justify-content: flex-end;
                }

                .bubble-sent {
                    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                    color: white;
                    padding: 12px 16px;
                    border-radius: 12px 12px 4px 12px;
                    box-shadow: 0 2px 8px rgba(0, 102, 255, 0.2);
                    word-wrap: break-word;
                }

                .msg-time {
                    font-size: 0.75rem;
                    margin-top: 4px;
                    display: block;
                    opacity: 0.7;
                    text-align: right;
                }

                /* --- ZONE DE SAISIE --- */
                .chat-input-area {
                    background: white;
                    border-top: 1px solid var(--border);
                    padding: 16px;
                    flex-shrink: 0;
                    box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.05);
                }

                .input-group-chat {
                    background: var(--bg-light);
                    border-radius: 24px;
                    padding: 8px;
                    display: flex;
                    align-items: center;
                    border: 1px solid var(--border);
                    transition: all 0.2s ease;
                }

                .input-group-chat:focus-within {
                    border-color: var(--primary);
                    background: white;
                    box-shadow: 0 0 0 3px var(--primary-light);
                }

                .chat-field {
                    border: none;
                    background: transparent;
                    flex: 1;
                    padding: 10px 15px;
                    outline: none;
                    font-size: 0.95rem;
                    color: var(--text-dark);
                }

                .chat-field::placeholder {
                    color: var(--text-light);
                }

                .btn-send-chat {
                    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                    color: white;
                    border: none;
                    width: 40px;
                    height: 40px;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin-left: 8px;
                    cursor: pointer;
                    transition: all 0.2s ease;
                    font-size: 1rem;
                    box-shadow: 0 2px 8px rgba(0, 102, 255, 0.3);
                }

                .btn-send-chat:hover {
                    transform: scale(1.1);
                    box-shadow: 0 4px 12px rgba(0, 102, 255, 0.4);
                }

                .btn-send-chat:active {
                    transform: scale(0.95);
                }
            </style>
        </head>

        <body>

            <div class="chat-header">
                <a href="${pageContext.request.contextPath}/candidate/messages" class="chat-back-btn" title="Retour">
                    <i class="bi bi-arrow-left"></i>
                </a>

                <img src="https://ui-avatars.com/api/?name=${interlocuteur.nomEntreprise}&background=random&size=40"
                    class="rounded-circle me-3" style="width: 40px; height: 40px;">

                <div class="chat-header-info">
                    <p class="chat-header-title">${interlocuteur.nomEntreprise}</p>
                    <p class="chat-header-status"><i class="bi bi-circle-fill"
                            style="color: #10b981; font-size: 0.6rem; margin-right: 6px;"></i>En ligne</p>
                </div>
            </div>

            <div class="chat-box" id="chatBox">
                <c:forEach items="${messages}" var="msg">

                    <c:choose>
                        <c:when test="${msg.sender.id == sessionScope.user.id}">
                            <div class="message-row row-sent">
                                <div class="bubble-sent">
                                    ${msg.contenu}
                                    <span class="msg-time text-white-50">
                                        ${msg.dateEnvoi.hour}:${msg.dateEnvoi.minute}
                                        <c:if test="${!msg.approved}">
                                            <br><small class="text-warning">⏳ En attente validation</small>
                                        </c:if>
                                    </span>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="message-row row-received">
                                <img src="https://ui-avatars.com/api/?name=${interlocuteur.nomEntreprise}&background=e0e0e0&color=333&size=30"
                                    class="rounded-circle me-2 mb-1 align-self-end">

                                <div class="bubble-received">
                                    ${msg.contenu}
                                    <span class="msg-time">
                                        ${msg.dateEnvoi.hour}:${msg.dateEnvoi.minute}
                                    </span>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>

                </c:forEach>

                <c:if test="${empty messages}">
                    <div class="text-center mt-5">
                        <div class="badge bg-light text-secondary p-3 rounded-pill mb-2">👋 Dites bonjour !</div>
                        <p class="text-muted small">C'est le début de votre conversation avec
                            <strong>${interlocuteur.nomEntreprise}</strong>.
                        </p>
                    </div>
                </c:if>
            </div>

            <form class="chat-input-area" action="${pageContext.request.contextPath}/candidate/chat/send" method="post">
                <input type="hidden" name="receiverId" value="${interlocuteur.id}">

                <div class="input-group-chat">
                    <input type="text" name="contenu" class="chat-field" placeholder="Écrivez un message..." required
                        autocomplete="off">
                    <button type="submit" class="btn-send-chat">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor"
                            viewBox="0 0 16 16">
                            <path
                                d="M15.854.146a.5.5 0 0 1 .11.54l-5.819 14.547a.75.75 0 0 1-1.329.124l-3.178-4.995L.643 7.184a.75.75 0 0 1 .124-1.33L15.314.037a.5.5 0 0 1 .54.11ZM6.636 10.07l2.761 4.338L14.13 2.576 6.636 10.07Zm6.787-8.201L1.591 6.602l4.339 2.76 7.494-7.493Z" />
                        </svg>
                    </button>
                </div>
            </form>

            <script>
                // Scroll automatique vers le bas au chargement
                window.onload = function () {
                    var chatBox = document.getElementById("chatBox");
                    chatBox.scrollTop = chatBox.scrollHeight;
                };
            </script>

        </body>

        </html>