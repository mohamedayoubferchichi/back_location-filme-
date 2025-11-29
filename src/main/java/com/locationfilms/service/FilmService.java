package com.locationfilms.service;

import com.locationfilms.entity.Film;
import com.locationfilms.repository.FilmRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class FilmService {

    @Autowired
    private FilmRepository filmRepository;

    public List<Film> getAllFilms() {
        return filmRepository.findAll();
    }

    public List<Film> searchFilms(String searchTerm) {
        if (searchTerm == null || searchTerm.isEmpty()) {
            return getAllFilms();
        }
        return filmRepository.searchByTitre(searchTerm);
    }

    public Optional<Film> getFilmById(String id) {
        return filmRepository.findById(id);
    }

    public Film createFilm(Film film) {
        return filmRepository.save(film);
    }

    public Film updateFilm(String id, Film filmDetails) {
        Film film = filmRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Film non trouvé"));

        film.setTitre(filmDetails.getTitre());
        film.setRealisateur(filmDetails.getRealisateur());
        film.setGenre(filmDetails.getGenre());
        film.setAnnee(filmDetails.getAnnee());
        film.setDuree(filmDetails.getDuree());
        film.setDescription(filmDetails.getDescription());
        film.setPrixLocation(filmDetails.getPrixLocation());
        film.setAffiche(filmDetails.getAffiche());
        film.setBandeAnnonce(filmDetails.getBandeAnnonce());
        film.setNote(filmDetails.getNote());

        return filmRepository.save(film);
    }

    public void deleteFilm(String id) {
        if (!filmRepository.existsById(id)) {
            throw new RuntimeException("Film non trouvé");
        }
        filmRepository.deleteById(id);
    }
}
