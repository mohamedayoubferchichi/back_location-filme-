package com.locationfilms.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.stereotype.Component;

@Component
public class ApplicationStartupListener {
    
    @Autowired(required = false)
    private MongoTemplate mongoTemplate;
    
    @EventListener(ApplicationReadyEvent.class)
    public void onApplicationReady() {
        System.out.println("");
        System.out.println("================================================================");
        System.out.println("  BACKEND LOCATION DE FilmS - DÉMARRAGE");
        System.out.println("================================================================");
        System.out.println("");
        
        if (mongoTemplate != null) {
            try {
                // Tester la connexion MongoDB
                mongoTemplate.getDb().runCommand(org.bson.Document.parse("{ ping: 1 }"));
                System.out.println("✅ MongoDB est connecté et fonctionne correctement!");
                System.out.println("✅ L'application est prête à recevoir des requêtes!");
            } catch (Exception e) {
                System.err.println("❌ MongoDB n'est pas disponible!");
                System.err.println("⚠️  L'application a démarré mais MongoDB n'est pas connecté");
            }
        } else {
            System.err.println("❌ MongoDB n'est pas configuré!");
        }
        
        System.out.println("");
        System.out.println("📍 API disponible sur: http://localhost:3001");
        System.out.println("📍 Swagger UI: http://localhost:3001/swagger-ui.html");
        System.out.println("📍 Documentation API: http://localhost:3001/v3/api-docs");
        System.out.println("");
        
        if (mongoTemplate == null) {
            System.err.println("⚠️  POUR DÉMARRER MONGODB:");
            System.err.println("     1. Ouvrez un nouveau terminal");
            System.err.println("     2. Exécutez: net start MongoDB");
            System.err.println("     3. Ou: mongod --dbpath \"C:\\data\\db\"");
            System.err.println("⚠️  Les fonctionnalités nécessitant MongoDB ne fonctionneront pas");
            System.err.println("⚠️  Redémarrez l'application après avoir démarré MongoDB");
            System.err.println("");
        }
        
        System.out.println("================================================================");
        System.out.println("  Appuyez sur Ctrl+C pour arrêter l'application");
        System.out.println("================================================================");
        System.out.println("");
    }
}

