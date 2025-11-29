package com.locationfilms.entity;

import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.Id;
import org.springframework.data.annotation.LastModifiedDate;
import org.springframework.data.mongodb.core.mapping.Document;

import java.time.LocalDateTime;

@Document(collection = "films")
public class Film {

    @Id
    private String id;

    private String titre;

    private String realisateur;

    private String genre;

    private Integer annee;

    private Integer duree; // en minutes

    private String description;

    private Double prixLocation; // prix par jour

    private String affiche; // URL de l'affiche

    private String bandeAnnonce; // URL de la bande annonce

    private Double note; // note sur 10

    @CreatedDate
    private LocalDateTime createdAt;

    @LastModifiedDate
    private LocalDateTime updatedAt;

    // Constructors
    public Film() {}

    public Film(String titre, String realisateur, String genre, Integer annee, Integer duree, String description, Double prixLocation, String affiche, String bandeAnnonce, Double note) {
        this.titre = titre;
        this.realisateur = realisateur;
        this.genre = genre;
        this.annee = annee;
        this.duree = duree;
        this.description = description;
        this.prixLocation = prixLocation;
        this.affiche = affiche;
        this.bandeAnnonce = bandeAnnonce;
        this.note = note;
    }

    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getTitre() { return titre; }
    public void setTitre(String titre) { this.titre = titre; }

    public String getRealisateur() { return realisateur; }
    public void setRealisateur(String realisateur) { this.realisateur = realisateur; }

    public String getGenre() { return genre; }
    public void setGenre(String genre) { this.genre = genre; }

    public Integer getAnnee() { return annee; }
    public void setAnnee(Integer annee) { this.annee = annee; }

    public Integer getDuree() { return duree; }
    public void setDuree(Integer duree) { this.duree = duree; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Double getPrixLocation() { return prixLocation; }
    public void setPrixLocation(Double prixLocation) { this.prixLocation = prixLocation; }

    public String getAffiche() { return affiche; }
    public void setAffiche(String affiche) { this.affiche = affiche; }

    public String getBandeAnnonce() { return bandeAnnonce; }
    public void setBandeAnnonce(String bandeAnnonce) { this.bandeAnnonce = bandeAnnonce; }

    public Double getNote() { return note; }
    public void setNote(Double note) { this.note = note; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }

    @Override
    public String toString() {
        return "Film{" +
                "id='" + id + '\'' +
                ", titre='" + titre + '\'' +
                ", realisateur='" + realisateur + '\'' +
                ", genre='" + genre + '\'' +
                ", annee=" + annee +
                ", duree=" + duree +
                ", description='" + description + '\'' +
                ", prixLocation=" + prixLocation +
                ", affiche='" + affiche + '\'' +
                ", bandeAnnonce='" + bandeAnnonce + '\'' +
                ", note=" + note +
                ", createdAt=" + createdAt +
                ", updatedAt=" + updatedAt +
                '}';
    }
}
