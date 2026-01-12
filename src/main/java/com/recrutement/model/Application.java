package com.recrutement.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "applications")
public class Application {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "candidate_id")
    private Candidate candidate;

    @ManyToOne
    @JoinColumn(name = "offer_id")
    private Offer offer;

    private LocalDate dateCandidature;
    
    private String statut; // EN_ATTENTE, ACCEPTE, REFUSE

    // --- NOUVEAUX CHAMPS ---
    @Lob // Permet de stocker un long texte
    private String lettreMotivation;
    
    private String cv; // On stockera le nom du fichier (ex: "cv_jean_dupont.pdf")

    // --- CONSTRUCTEUR ---
    public Application() {
        this.dateCandidature = LocalDate.now();
        this.statut = "EN_ATTENTE";
    }

    // --- GETTERS ET SETTERS ---
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Candidate getCandidate() { return candidate; }
    public void setCandidate(Candidate candidate) { this.candidate = candidate; }

    public Offer getOffer() { return offer; }
    public void setOffer(Offer offer) { this.offer = offer; }

    public LocalDate getDateCandidature() { return dateCandidature; }
    public void setDateCandidature(LocalDate dateCandidature) { this.dateCandidature = dateCandidature; }

    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }

    public String getLettreMotivation() { return lettreMotivation; }
    public void setLettreMotivation(String lettreMotivation) { this.lettreMotivation = lettreMotivation; }

    public String getCv() { return cv; }
    public void setCv(String cv) { this.cv = cv; }
}