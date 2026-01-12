package com.recrutement.model;

import jakarta.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "entreprise")
@DiscriminatorValue("ENTREPRISE")
public class Entreprise extends User {

    private static final long serialVersionUID = 1L;

    private String nomEntreprise;
    private String adresse;

    @Lob
    private String description;

    private String secteurActivite;

    // NOUVEAU : Champ pour stocker le nom du fichier image
    private String logo;

    @OneToMany(mappedBy = "entreprise", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private List<Offer> offres = new ArrayList<>();

    // --- GETTERS ET SETTERS ---
    public String getNomEntreprise() {
        return nomEntreprise;
    }

    public void setNomEntreprise(String nomEntreprise) {
        this.nomEntreprise = nomEntreprise;
    }

    public String getAdresse() {
        return adresse;
    }

    public void setAdresse(String adresse) {
        this.adresse = adresse;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getSecteurActivite() {
        return secteurActivite;
    }

    public void setSecteurActivite(String secteurActivite) {
        this.secteurActivite = secteurActivite;
    }

    // Getters/Setters pour le Logo
    public String getLogo() {
        return logo;
    }

    public void setLogo(String logo) {
        this.logo = logo;
    }

    public List<Offer> getOffres() {
        return offres;
    }

    public void setOffres(List<Offer> offres) {
        this.offres = offres;
    }
}