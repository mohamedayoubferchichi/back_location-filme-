package com.locationfilms.controller;

import com.locationfilms.dto.ReservationRequest;
import com.locationfilms.entity.Reservation;
import com.locationfilms.service.ReservationService;
import com.locationfilms.util.JwtHelper;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/reservations")
@Tag(name = "Réservations Utilisateur", description = "API de gestion des réservations pour les utilisateurs connectés")
@CrossOrigin(origins = "http://localhost:3000")
public class UserReservationController {
    
    @Autowired
    private ReservationService reservationService;
    
    @Autowired
    private JwtHelper jwtHelper;
    
    @PostMapping("/Film/{FilmId}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Créer une nouvelle réservation (nécessite authentification)", 
               security = @SecurityRequirement(name = "bearerAuth"),
               description = "Crée une nouvelle location de film pour l'utilisateur spécifié. " +
                           "L'utilisateur doit être authentifié avec un token JWT valide.")
    public ResponseEntity<?> createReservation(
            @PathVariable String FilmId,
            @Valid @RequestBody ReservationRequest request) {
        try {
            // Vérifier l'authentification avec JwtHelper
            if (!jwtHelper.isAuthenticated()) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body(Map.of("error", "Authentification requise", "code", "UNAUTHORIZED"));
            }
            
            // Récupérer l'utilisateur connecté depuis le contexte de sécurité
            String username = jwtHelper.getCurrentUsername();
            if (username == null) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body(Map.of("error", "Impossible de récupérer l'utilisateur", "code", "UNAUTHORIZED"));
            }
            
            Reservation created = reservationService.createReservation(username, FilmId, request);
            return ResponseEntity.status(HttpStatus.CREATED).body(created);
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest()
                    .body(Map.of("error", e.getMessage(), "code", "BAD_REQUEST"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Erreur lors de la création de la réservation: " + e.getMessage(), 
                               "code", "INTERNAL_ERROR"));
        }
    }
    
    @GetMapping("/my-reservations")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Récupérer toutes les réservations de l'utilisateur connecté", 
               security = @SecurityRequirement(name = "bearerAuth"),
               description = "Récupère toutes les réservations de l'utilisateur actuellement authentifié. " +
                           "Nécessite un token JWT valide.")
    public ResponseEntity<?> getMyReservations() {
        try {
            // Vérifier l'authentification avec JwtHelper
            if (!jwtHelper.isAuthenticated()) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body(Map.of("error", "Authentification requise", "code", "UNAUTHORIZED"));
            }
            
            // Récupérer l'utilisateur connecté depuis le contexte de sécurité
            String username = jwtHelper.getCurrentUsername();
            if (username == null) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body(Map.of("error", "Impossible de récupérer l'utilisateur", "code", "UNAUTHORIZED"));
            }
            
            return ResponseEntity.ok(reservationService.getReservationsByUsername(username));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("error", e.getMessage(), "code", "NOT_FOUND"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Erreur lors de la récupération des réservations: " + e.getMessage(),
                               "code", "INTERNAL_ERROR"));
        }
    }
    
    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Récupérer une réservation par ID (si elle appartient à l'utilisateur)", 
               security = @SecurityRequirement(name = "bearerAuth"),
               description = "Récupère les détails d'une réservation spécifique. " +
                           "L'utilisateur ne peut accéder qu'à ses propres réservations.")
    public ResponseEntity<?> getReservationById(@PathVariable String id) {
        try {
            // Vérifier l'authentification avec JwtHelper
            if (!jwtHelper.isAuthenticated()) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body(Map.of("error", "Authentification requise", "code", "UNAUTHORIZED"));
            }
            
            String username = jwtHelper.getCurrentUsername();
            if (username == null) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body(Map.of("error", "Impossible de récupérer l'utilisateur", "code", "UNAUTHORIZED"));
            }
            
            Reservation reservation = reservationService.getReservationById(id)
                    .orElseThrow(() -> new RuntimeException("Réservation non trouvée"));
            
            // Vérifier que la réservation appartient à l'utilisateur connecté
            if (reservation.getUser() == null || !reservation.getUser().getNom().equals(username)) {
                return ResponseEntity.status(HttpStatus.FORBIDDEN)
                        .body(Map.of("error", "Vous n'avez pas accès à cette réservation", 
                                   "code", "FORBIDDEN"));
            }
            
            return ResponseEntity.ok(reservation);
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("error", e.getMessage(), "code", "NOT_FOUND"));
        }
    }
}

