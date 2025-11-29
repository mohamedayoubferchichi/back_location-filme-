package com.locationfilms.controller;

import com.locationfilms.entity.Reservation;
import com.locationfilms.service.ReservationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/admin/reservations")
@Tag(name = "Réservations", description = "API de gestion des réservations (Admin)")
@CrossOrigin(origins = "http://localhost:3000")
@PreAuthorize("hasRole('ADMIN')")
public class ReservationController {
    
    @Autowired
    private ReservationService reservationService;
    
    @GetMapping
    @Operation(summary = "Liste toutes les réservations (Admin)", security = @SecurityRequirement(name = "bearerAuth"))
    public ResponseEntity<?> getAllReservations() {
        try {
            return ResponseEntity.ok(reservationService.getAllReservations());
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", e.getMessage()));
        }
    }
    
    @PutMapping("/{id}")
    @Operation(summary = "Mettre à jour le statut d'une réservation (Admin)", security = @SecurityRequirement(name = "bearerAuth"))
    public ResponseEntity<?> updateReservationStatus(@PathVariable String id, @RequestBody Map<String, String> request) {
        try {
            String statut = request.get("statut");
            if (statut == null) {
                return ResponseEntity.badRequest().body(Map.of("error", "Le statut est requis"));
            }
            
            Reservation updated = reservationService.updateReservationStatus(id, statut);
            return ResponseEntity.ok(Map.of("message", "Statut mis à jour", "reservation", updated));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("error", e.getMessage()));
        }
    }
}

