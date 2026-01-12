package com.recrutement.model;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "users")
@Inheritance(strategy = InheritanceType.JOINED) // Stratégie pour créer des tables séparées liées par ID
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    protected Long id;

    @Column(unique = true, nullable = false)
    protected String email;

    @Column(nullable = false)
    protected String password;

    @Column(nullable = false)
    protected String role; // Valeurs possibles : "CANDIDATE", "ENTREPRISE", "ADMIN"

    @Column(nullable = false, columnDefinition = "TINYINT(1) DEFAULT 0")
    protected boolean isApproved = false; // Par défaut : non approuvé

    // Constructeur vide obligatoire pour JPA
    public User() {
    }

    public User(String email, String password, String role) {
        this.email = email;
        this.password = password;
        this.role = role;
    }

    // Getters et Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public boolean isApproved() {
        return isApproved;
    }

    public void setApproved(boolean approved) {
        isApproved = approved;
    }

    public boolean getApproved() {
        return isApproved;
    }

    // --- Méthodes neutres pour JSP / EL ---
    public String getNomEntreprise() {
        return null;
    }

    public String getNom() {
        return null;
    }

    public String getPrenom() {
        return null;
    }

    public String getAdresse() {
        return null;
    }

}