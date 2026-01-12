package com.recrutement.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@DiscriminatorValue("CANDIDATE")
public class Candidate extends User {

    private static final long serialVersionUID = 1L;

    private String titreProfil;
    
    @Lob 
    private String bio;
    
    // CHAMPS OBLIGATOIRES
    private String nom;
    private String prenom;
    private String photo;
    private LocalDate dateInscription;

    public Candidate() {
        this.dateInscription = LocalDate.now();
    }

    // GETTERS (Indispensables pour que ça marche)
    public String getTitreProfil() { return titreProfil; }
    public void setTitreProfil(String titreProfil) { this.titreProfil = titreProfil; }

    public String getBio() { return bio; }
    public void setBio(String bio) { this.bio = bio; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getPrenom() { return prenom; } // C'est lui qui manquait !
    public void setPrenom(String prenom) { this.prenom = prenom; }

    public String getPhoto() { return photo; }
    public void setPhoto(String photo) { this.photo = photo; }

    public LocalDate getDateInscription() { return dateInscription; }
    public void setDateInscription(LocalDate dateInscription) { this.dateInscription = dateInscription; }
}