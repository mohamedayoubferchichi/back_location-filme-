package com.locationfilms.util;

import com.locationfilms.config.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;

/**
 * Utilitaire pour faciliter l'extraction des informations JWT depuis le contexte de sécurité
 */
@Component
public class JwtHelper {
    
    @Autowired
    private JwtUtil jwtUtil;
    
    /**
     * Récupère le nom d'utilisateur depuis le contexte de sécurité
     * @return Le nom d'utilisateur ou null si non authentifié
     */
    public String getCurrentUsername() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication != null && authentication.isAuthenticated()) {
            return authentication.getName();
        }
        return null;
    }
    
    /**
     * Récupère le rôle de l'utilisateur depuis le contexte de sécurité
     * @return Le rôle (ROLE_CLIENT, ROLE_ADMIN) ou null
     */
    public String getCurrentUserRole() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication != null && authentication.isAuthenticated()) {
            return authentication.getAuthorities().stream()
                    .findFirst()
                    .map(authority -> authority.getAuthority())
                    .orElse(null);
        }
        return null;
    }
    
    /**
     * Vérifie si l'utilisateur actuel est un admin
     * @return true si admin, false sinon
     */
    public boolean isAdmin() {
        String role = getCurrentUserRole();
        return role != null && role.equals("ROLE_ADMIN");
    }
    
    /**
     * Vérifie si l'utilisateur est authentifié
     * @return true si authentifié, false sinon
     */
    public boolean isAuthenticated() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        return authentication != null && authentication.isAuthenticated();
    }
    
    /**
     * Extrait le token JWT depuis le header Authorization
     * @param authHeader Le header Authorization
     * @return Le token JWT ou null
     */
    public String extractTokenFromHeader(String authHeader) {
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            return authHeader.substring(7);
        }
        return null;
    }
    
    /**
     * Récupère le rôle depuis un token JWT
     * @param token Le token JWT
     * @return Le rôle ou null
     */
    public String getRoleFromToken(String token) {
        try {
            return jwtUtil.getRoleFromToken(token);
        } catch (Exception e) {
            return null;
        }
    }
}

