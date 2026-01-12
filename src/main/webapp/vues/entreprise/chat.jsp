<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Discussion avec ${interlocuteur.prenom} ${interlocuteur.nom}</title>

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
                    font-size: 1.2rem;
                    transition: all 0.2s ease;
                }

                .chat-back-btn:hover {
                    color: var(--primary);
                }

                font-size: 1.2rem;
                transition: color 0.2s;
                }

                .chat-back-btn:hover {
                    color: #6f42c1;
                }

                /* --- ZONE DE CHAT --- */
                .chat-box {
                    flex: 1;
                    overflow-y: auto;
                    padding: 20px;
                    display: flex;
                    flex-direction: column;
                    gap: 10px;
                }

                .message-row {
                    display: flex;
                    align-items: flex-end;
                    margin-bottom: 5px;
                    max-width: 75%;
                }

                /* Messages du Candidat (Reçus) */
                .row-received {
                    align-self: flex-start;
                }

                .bubble-received {
                    background-color: white;
                    color: #191919;
                    padding: 10px 15px;
                    border-radius: 15px 15px 15px 0;
                    box-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
                    border: 1px solid #f0f0f0;
                }

                /* Messages de l'Entreprise (Envoyés - MOI) */
                .row-sent {
                    align-self: flex-end;
                    justify-content: flex-end;
                }

                .bubble-sent {
                    background-color: #6f42c1;
                    /* VIOLET */
                    color: white;
                    padding: 10px 15px;
                    border-radius: 15px 15px 0 15px;
                    box-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
                }

                .msg-time {
                    font-size: 0.65rem;
                    margin-top: 4px;
                    display: block;
                    opacity: 0.7;
                    text-align: right;
                }

                /* --- INPUT AREA --- */
                .chat-input-area {
                    background: white;
                    border-top: 1px solid #e0e0e0;
                    padding: 15px;
                    flex-shrink: 0;
                }

                .input-group-chat {
                    background: #f3f2ef;
                    border-radius: 25px;
                    padding: 5px;
                    display: flex;
                    align-items: center;
                    border: 1px solid transparent;
                }

                .input-group-chat:focus-within {
                    border-color: #6f42c1;
                    background: white;
                }

                .chat-field {
                    border: none;
                    background: transparent;
                    flex: 1;
                    padding: 10px 15px;
                    outline: none;
                }

                .btn-send-chat {
                    background-color: #6f42c1;
                    color: white;
                    border: none;
                    width: 40px;
                    height: 40px;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    margin-left: 5px;
                    cursor: pointer;
                    transition: background 0.2s;
                }

                .btn-send-chat:hover {
                    background-color: #4a148c;
                }
            </style>
        </head>

        <body>

            <div class="chat-header">
                <a href="javascript:history.back()" class="chat-back-btn">←</a>

                <c:choose>
                    <c:when test="${not empty interlocuteur.photo}">
                        <img src="${pageContext.request.contextPath}/uploads/${interlocuteur.photo}"
                            class="rounded-circle me-3" width="40" height="40" style="object-fit:cover;">
                    </c:when>
                    <c:otherwise>
                        <img src="https://ui-avatars.com/api/?name=${interlocuteur.prenom}+${interlocuteur.nom}&background=random&size=40"
                            class="rounded-circle me-3">
                    </c:otherwise>
                </c:choose>

                <div style="line-height: 1.2;">
                    <h5 class="m-0 fw-bold" style="font-size: 1rem;">${interlocuteur.prenom} ${interlocuteur.nom}</h5>
                    <small class="text-muted">${interlocuteur.titreProfil != null ? interlocuteur.titreProfil :
                        'Candidat'}</small>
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
                                <img src="https://ui-avatars.com/api/?name=${interlocuteur.prenom}+${interlocuteur.nom}&background=e0e0e0&color=333&size=30"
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
                        <div class="badge bg-light text-secondary p-3 rounded-pill mb-2">👋 Démarrez l'échange</div>
                        <p class="text-muted small">Envoyez un message à <strong>${interlocuteur.prenom}</strong> pour
                            discuter de sa candidature.</p>
                    </div>
                </c:if>
            </div>

            <form class="chat-input-area" action="${pageContext.request.contextPath}/entreprise/chat/send"
                method="post">
                <input type="hidden" name="receiverId" value="${interlocuteur.id}">

                <div class="input-group-chat">
                    <input type="text" name="contenu" class="chat-field" placeholder="Écrivez un message au candidat..."
                        required autocomplete="off">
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
                // Scroll automatique vers le bas
                window.onload = function () {
                    var chatBox = document.getElementById("chatBox");
                    chatBox.scrollTop = chatBox.scrollHeight;
                };
            </script>

        </body>

        </html>