package com.locationfilms.service;

import com.locationfilms.dto.ReservationRequest;
import com.locationfilms.entity.Reservation;
import com.locationfilms.entity.User;
import com.locationfilms.entity.Film;
import com.locationfilms.repository.ReservationRepository;
import com.locationfilms.repository.UserRepository;
import com.locationfilms.repository.FilmRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ReservationService {
    
    @Autowired
    private ReservationRepository reservationRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private FilmRepository FilmRepository;
    
    public List<Reservation> getAllReservations() {
        return reservationRepository.findAll();
    }
    
    public List<Reservation> getReservationsByUserId(String userId) {
        return reservationRepository.findByUser_Id(userId);
    }
    
    public List<Reservation> getReservationsByUsername(String username) {
        User user = userRepository.findByNom(username)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));
        return reservationRepository.findByUser(user);
    }
    
    public Optional<Reservation> getReservationById(String id) {
        return reservationRepository.findById(id);
    }
    
    public Reservation createReservation(String username, String FilmId, ReservationRequest request) {
        // Récupérer l'utilisateur connecté
        User user = userRepository.findByNom(username)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));
        
        // Récupérer le film
        Film Film = FilmRepository.findById(FilmId)
                .orElseThrow(() -> new RuntimeException("Film non trouvé"));
        
        // Vérifier que les dates sont valides
        if (request.getDateDebut().isAfter(request.getDateFin())) {
            throw new RuntimeException("La date de début doit être antérieure à la date de fin");
        }
        
        if (request.getDateDebut().isBefore(java.time.LocalDate.now())) {
            throw new RuntimeException("La date de début ne peut pas être dans le passé");
        }
        
        // Créer la réservation
        Reservation reservation = new Reservation();
        reservation.setUser(user);
        reservation.setFilm(Film);
        reservation.setDateDebut(request.getDateDebut());
        reservation.setDateFin(request.getDateFin());
        reservation.setPrixTotal(request.getPrixTotal());
        reservation.setReduction(request.getReduction() != null ? request.getReduction() : 0.0);
        reservation.setRemise(request.getRemise() != null ? request.getRemise() : 0.0);
        reservation.setStatut("en_attente");
        
        return reservationRepository.save(reservation);
    }
    
    public Reservation updateReservationStatus(String id, String statut) {
        Reservation reservation = reservationRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Réservation non trouvée"));
        
        reservation.setStatut(statut);
        return reservationRepository.save(reservation);
    }
    
    public void deleteReservation(String id) {
        if (!reservationRepository.existsById(id)) {
            throw new RuntimeException("Réservation non trouvée");
        }
        reservationRepository.deleteById(id);
    }
}
