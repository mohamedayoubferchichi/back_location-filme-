package com.locationfilms.dto;

import jakarta.validation.constraints.NotBlank;

public class LoginRequest {
    
    @NotBlank(message = "Le nom d'utilisateur est requis")
    private String nom;
    
    @NotBlank(message = "Le mot de passe est requis")
    private String password;
    
    public LoginRequest() {}
    
    public LoginRequest(String nom, String password) {
        this.nom = nom;
        this.password = password;
    }
    
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    
    @Override
    public String toString() {
        return "LoginRequest{" +
                "nom='" + nom + '\'' +
                '}';
    }
}

