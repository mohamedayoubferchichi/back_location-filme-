package com.locationfilms.config;

import com.locationfilms.entity.Film;
import com.locationfilms.entity.User;
import com.locationfilms.repository.FilmRepository;
import com.locationfilms.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

        @Autowired
        private UserRepository userRepository;

        @Autowired
        private FilmRepository filmRepository;

        @Autowired
        private PasswordEncoder passwordEncoder;

        @Override
        public void run(String... args) throws Exception {
                try {
                        // Créer un admin par défaut s'il n'existe pas
                        if (!userRepository.existsByNom("admin")) {
                                User admin = new User();
                                admin.setNom("admin");
                                admin.setMotDePasse(passwordEncoder.encode("admin123"));
                                admin.setEmail("admin@locationfilms.com");
                                admin.setRole("admin");
                                userRepository.save(admin);
                                System.out.println("✅ Admin par défaut créé: nom=admin, password=admin123");
                        } else {
                                System.out.println("ℹ️  Admin par défaut existe déjà");
                        }

                        // Créer des films d'exemple s'il n'y en a pas
                        if (filmRepository.count() == 0) {
                                System.out.println("🎬 Création des films d'exemple...");

                                Film inception = new Film();
                                inception.setTitre("Inception");
                                inception.setRealisateur("Christopher Nolan");
                                inception.setGenre("Science-Fiction");
                                inception.setAnnee(2010);
                                inception.setDuree(148);
                                inception.setDescription(
                                                "Un voleur qui s'infiltre dans les rêves des gens pour voler leurs secrets se voit confier une mission inverse : implanter une idée.");
                                inception.setPrixLocation(3.99);
                                inception.setAffiche(
                                                "https://images.unsplash.com/photo-1440404653325-ab127d49abc1?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80");
                                inception.setNote(8.8);
                                filmRepository.save(inception);

                                Film godfather = new Film();
                                godfather.setTitre("The Godfather");
                                godfather.setRealisateur("Francis Ford Coppola");
                                godfather.setGenre("Crime");
                                godfather.setAnnee(1972);
                                godfather.setDuree(175);
                                godfather.setDescription(
                                                "L'histoire de la famille mafieuse Corleone et de son patriarche vieillissant qui transfère le contrôle de son empire à son fils réticent.");
                                godfather.setPrixLocation(2.99);
                                godfather.setAffiche(
                                                "https://images.unsplash.com/photo-1478720568477-152d9b164e26?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80");
                                godfather.setNote(9.2);
                                filmRepository.save(godfather);

                                Film interstellar = new Film();
                                interstellar.setTitre("Interstellar");
                                interstellar.setRealisateur("Christopher Nolan");
                                interstellar.setGenre("Science-Fiction");
                                interstellar.setAnnee(2014);
                                interstellar.setDuree(169);
                                interstellar.setDescription(
                                                "Une équipe d'explorateurs voyage à travers un trou de ver dans l'espace pour assurer la survie de l'humanité.");
                                interstellar.setPrixLocation(4.99);
                                interstellar.setAffiche(
                                                "https://images.unsplash.com/photo-1419242902214-272b3f66ee7a?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80");
                                interstellar.setNote(8.6);
                                filmRepository.save(interstellar);

                                Film pulpFiction = new Film();
                                pulpFiction.setTitre("Pulp Fiction");
                                pulpFiction.setRealisateur("Quentin Tarantino");
                                pulpFiction.setGenre("Crime");
                                pulpFiction.setAnnee(1994);
                                pulpFiction.setDuree(154);
                                pulpFiction.setDescription(
                                                "Les vies de deux tueurs à gages, un boxeur, la femme d'un gangster et deux bandits s'entrelacent dans quatre histoires de violence et de rédemption.");
                                pulpFiction.setPrixLocation(3.49);
                                pulpFiction.setAffiche(
                                                "https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80");
                                pulpFiction.setNote(8.9);
                                filmRepository.save(pulpFiction);

                                Film avatar = new Film();
                                avatar.setTitre("Avatar");
                                avatar.setRealisateur("James Cameron");
                                avatar.setGenre("Action");
                                avatar.setAnnee(2009);
                                avatar.setDuree(162);
                                avatar.setDescription(
                                                "Un marine paraplégique envoyé sur la lune Pandora se retrouve déchiré entre suivre ses ordres et protéger le monde qu'il considère comme son foyer.");
                                avatar.setPrixLocation(5.99);
                                avatar.setAffiche(
                                                "https://images.unsplash.com/photo-1518676590629-3dcbd9c5a5c9?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80");
                                avatar.setNote(7.8);
                                filmRepository.save(avatar);

                                Film matrix = new Film();
                                matrix.setTitre("The Matrix");
                                matrix.setRealisateur("Lana et Lilly Wachowski");
                                matrix.setGenre("Science-Fiction");
                                matrix.setAnnee(1999);
                                matrix.setDuree(136);
                                matrix.setDescription(
                                                "Un hacker découvre que la réalité qu'il connaît est une simulation créée par des machines pour asservir l'humanité.");
                                matrix.setPrixLocation(3.99);
                                matrix.setAffiche(
                                                "https://images.unsplash.com/photo-1536440136628-849c177e76a1?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80");
                                matrix.setNote(8.7);
                                filmRepository.save(matrix);

                                System.out.println("✅ 6 films d'exemple créés avec succès!");
                        } else {
                                System.out.println("ℹ️  Des films existent déjà dans la base de données");
                        }

                } catch (Exception e) {
                        System.err.println("❌ Erreur lors de l'initialisation des données: " + e.getMessage());
                        System.err.println("⚠️  MongoDB n'est probablement pas démarré!");
                        System.err.println("⚠️  Pour démarrer MongoDB:");
                        System.err.println("     1. net start MongoDB");
                        System.err.println("     2. Ou: mongod --dbpath \"C:\\\\data\\\\db\"");
                        System.err.println("⚠️  L'application va continuer mais MongoDB ne sera pas disponible");
                        // Ne pas relancer l'exception pour permettre à l'application de continuer
                }
        }
}
