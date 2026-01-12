package com.recrutement.model;

import jakarta.persistence.*;

@Entity
@DiscriminatorValue("ADMIN")
public class Admin extends User {
    // Pas de champs spécifiques pour l'instant, juste l'identité d'admin
    private static final long serialVersionUID = 1L;
}