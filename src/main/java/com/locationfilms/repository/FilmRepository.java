package com.locationfilms.repository;

import com.locationfilms.entity.Film;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.data.mongodb.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface FilmRepository extends MongoRepository<Film, String> {
    List<Film> findByTitreContainingIgnoreCase(String titre);

    @Query("{ 'titre': { $regex: ?0, $options: 'i' } }")
    List<Film> searchByTitre(String search);

    // Recherche par genre
    List<Film> findByGenreContainingIgnoreCase(String genre);

    // Recherche par réalisateur
    List<Film> findByRealisateurContainingIgnoreCase(String realisateur);
}
