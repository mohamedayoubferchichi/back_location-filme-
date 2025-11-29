package com.locationfilms;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.data.mongodb.config.EnableMongoAuditing;

@SpringBootApplication
@EnableMongoAuditing
public class LocationFilmsApplication {

    public static void main(String[] args) {
        System.out.println("");
        System.out.println("================================================================");
        System.out.println("  DÉMARRAGE DU BACKEND - LOCATION DE FilmS");
        System.out.println("================================================================");
        System.out.println("");
        System.out.println("🔄 Tentative de démarrage...");
        System.out.println("");

        try {
            SpringApplication.run(LocationFilmsApplication.class, args);
        } catch (Exception e) {
            // Capturer toutes les exceptions, y compris celles de Spring Boot
            Throwable cause = e.getCause();
            String errorMessage = e.getMessage();

            // Vérifier si c'est une erreur MongoDB
            boolean isMongoError = false;
            if (errorMessage != null) {
                String lowerMessage = errorMessage.toLowerCase();
                isMongoError = lowerMessage.contains("mongo") ||
                        lowerMessage.contains("connection refused") ||
                        lowerMessage.contains("timeout") ||
                        lowerMessage.contains("unable to connect") ||
                        lowerMessage.contains("server selection");
            }

            if (cause != null) {
                String causeMessage = cause.getMessage();
                if (causeMessage != null) {
                    String lowerCause = causeMessage.toLowerCase();
                    isMongoError = isMongoError ||
                            lowerCause.contains("mongo") ||
                            lowerCause.contains("connection refused") ||
                            lowerCause.contains("timeout");
                }
            }

            if (isMongoError) {
                System.err.println("");
                System.err.println("❌ ERREUR: MongoDB n'est pas disponible!");
                System.err.println("");
                System.err.println("════════════════════════════════════════════════════════════");
                System.err.println("  SOLUTION RAPIDE:");
                System.err.println("════════════════════════════════════════════════════════════");
                System.err.println("");
                System.err.println("1. Ouvrez un NOUVEAU terminal (CMD ou PowerShell)");
                System.err.println("");
                System.err.println("2. Démarrer MongoDB:");
                System.err.println("   net start MongoDB");
                System.err.println("");
                System.err.println("   OU si MongoDB n'est pas installé comme service:");
                System.err.println("   mongod --dbpath \"C:\\data\\db\"");
                System.err.println("");
                System.err.println("3. Vérifier que MongoDB fonctionne:");
                System.err.println("   mongosh");
                System.err.println("   (Tapez 'exit' pour quitter)");
                System.err.println("");
                System.err.println("4. Redémarrer cette application");
                System.err.println("");
                System.err.println("════════════════════════════════════════════════════════════");
            } else {
                System.err.println("❌ Erreur au démarrage!");
                System.err.println("Message: " + errorMessage);
                if (cause != null) {
                    System.err.println("Cause: " + cause.getMessage());
                }
                System.err.println("");
                System.err.println("Stack trace complète:");
                e.printStackTrace();
            }

            // Attendre 15 secondes pour que l'utilisateur lise les messages
            try {
                System.err.println("");
                System.err.println("⏳ Fermeture dans 15 secondes...");
                Thread.sleep(15000);
            } catch (InterruptedException ie) {
                Thread.currentThread().interrupt();
            }

            System.exit(1);
        }
    }
}
