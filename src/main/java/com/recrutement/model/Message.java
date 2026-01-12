package com.recrutement.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "messages")
public class Message {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // L'expéditeur (Celui qui envoie)
    @ManyToOne
    @JoinColumn(name = "sender_id")
    private User sender;

    // Le destinataire (Celui qui reçoit)
    @ManyToOne
    @JoinColumn(name = "receiver_id")
    private User receiver;

    @Lob
    private String contenu;

    private LocalDateTime dateEnvoi;

    // Indique si le destinataire a lu le message
    @Column(name = "is_read")
    private boolean isRead = false;

    // Indique si le message est approuvé par l'admin
    @Column(name = "approved", nullable = false, columnDefinition = "TINYINT(1) DEFAULT 0")
    private boolean isApproved = false;

    // --- CONSTRUCTEUR ---
    public Message() {
        this.dateEnvoi = LocalDateTime.now();
    }

    // --- GETTERS ET SETTERS ---
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public User getSender() {
        return sender;
    }

    public void setSender(User sender) {
        this.sender = sender;
    }

    public User getReceiver() {
        return receiver;
    }

    public void setReceiver(User receiver) {
        this.receiver = receiver;
    }

    public String getContenu() {
        return contenu;
    }

    public void setContenu(String contenu) {
        this.contenu = contenu;
    }

    public LocalDateTime getDateEnvoi() {
        return dateEnvoi;
    }

    public void setDateEnvoi(LocalDateTime dateEnvoi) {
        this.dateEnvoi = dateEnvoi;
    }

    public boolean isRead() {
        return isRead;
    }

    public void setRead(boolean read) {
        this.isRead = read;
    }

    public boolean isApproved() {
        return isApproved;
    }

    public void setApproved(boolean approved) {
        this.isApproved = approved;
    }
}