package com.locationfilms.controller;

import com.locationfilms.entity.Film;
import com.locationfilms.service.FilmService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
@Tag(name = "Films", description = "API de gestion des films")
@CrossOrigin(origins = "http://localhost:3000")
public class FilmController {

    @Autowired
    private FilmService filmService;

    @GetMapping("/films")
    @Operation(summary = "Liste tous les films disponibles")
    public ResponseEntity<List<Map<String, Object>>> getAllFilms(
            @RequestParam(required = false) String q) {
        try {
            List<Film> films;

            if (q != null && !q.isEmpty()) {
                films = filmService.searchFilms(q);
            } else {
                films = filmService.getAllFilms();
            }

            List<Map<String, Object>> response = films.stream()
                    .map(f -> {
                        Map<String, Object> map = new HashMap<>();
                        map.put("id", f.getId());
                        map.put("titre", f.getTitre());
                        map.put("realisateur", f.getRealisateur());
                        map.put("genre", f.getGenre());
                        map.put("annee", f.getAnnee());
                        map.put("duree", f.getDuree());
                        map.put("description", f.getDescription());
                        map.put("prixLocation", f.getPrixLocation());
                        map.put("affiche", f.getAffiche());
                        map.put("bandeAnnonce", f.getBandeAnnonce());
                        map.put("note", f.getNote());
                        return map;
                    })
                    .toList();

            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(List.of(Map.of("error", e.getMessage())));
        }
    }

    @GetMapping("/admin/films")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Liste tous les films (Admin)", security = @SecurityRequirement(name = "bearerAuth"))
    public ResponseEntity<List<Film>> getAllFilmsAdmin() {
        List<Film> films = filmService.getAllFilms();
        return ResponseEntity.ok(films);
    }

    @PostMapping("/admin/films")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Créer un nouveau film (Admin)", security = @SecurityRequirement(name = "bearerAuth"))
    public ResponseEntity<?> createFilm(@Valid @RequestBody Film film) {
        try {
            Film created = filmService.createFilm(film);
            return ResponseEntity.status(HttpStatus.CREATED).body(created);
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    @PutMapping("/admin/films/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Mettre à jour un film (Admin)", security = @SecurityRequirement(name = "bearerAuth"))
    public ResponseEntity<?> updateFilm(@PathVariable String id, @Valid @RequestBody Film film) {
        try {
            Film updated = filmService.updateFilm(id, film);
            return ResponseEntity.ok(updated);
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("error", e.getMessage()));
        }
    }

    @DeleteMapping("/admin/films/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Supprimer un film (Admin)", security = @SecurityRequirement(name = "bearerAuth"))
    public ResponseEntity<?> deleteFilm(@PathVariable String id) {
        try {
            filmService.deleteFilm(id);
            return ResponseEntity.ok(Map.of("message", "Film supprimé avec succès"));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("error", e.getMessage()));
        }
    }
}
