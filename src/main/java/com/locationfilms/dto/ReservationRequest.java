package com.locationfilms.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;

import java.time.LocalDate;

public class ReservationRequest {
    
    @NotNull(message = "La date de début est requise")
    private LocalDate dateDebut;
    
    @NotNull(message = "La date de fin est requise")
    private LocalDate dateFin;
    
    @NotNull(message = "Le prix total est requis")
    @PositiveOrZero(message = "Le prix total doit être positif ou zéro")
    private Double prixTotal;
    
    private Double reduction = 0.0;
    
    private Double remise = 0.0;
    
    public ReservationRequest() {}
    
    public ReservationRequest(LocalDate dateDebut, LocalDate dateFin, Double prixTotal, Double reduction, Double remise) {
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
        this.prixTotal = prixTotal;
        this.reduction = reduction;
        this.remise = remise;
    }
    
    public LocalDate getDateDebut() { return dateDebut; }
    public void setDateDebut(LocalDate dateDebut) { this.dateDebut = dateDebut; }
    
    public LocalDate getDateFin() { return dateFin; }
    public void setDateFin(LocalDate dateFin) { this.dateFin = dateFin; }
    
    public Double getPrixTotal() { return prixTotal; }
    public void setPrixTotal(Double prixTotal) { this.prixTotal = prixTotal; }
    
    public Double getReduction() { return reduction; }
    public void setReduction(Double reduction) { this.reduction = reduction; }
    
    public Double getRemise() { return remise; }
    public void setRemise(Double remise) { this.remise = remise; }
    
    @Override
    public String toString() {
        return "ReservationRequest{" +
                "dateDebut=" + dateDebut +
                ", dateFin=" + dateFin +
                ", prixTotal=" + prixTotal +
                ", reduction=" + reduction +
                ", remise=" + remise +
                '}';
    }
}

