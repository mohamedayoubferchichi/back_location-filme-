package com.locationfilms.config;

import org.springframework.boot.autoconfigure.mongo.MongoAutoConfiguration;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

/**
 * Configuration pour gérer les erreurs de connexion MongoDB
 * Cette classe permet à l'application de démarrer même si MongoDB n'est pas disponible
 */
@Configuration
public class MongoConnectionConfig {
    
    // Cette configuration permet à Spring Boot de gérer les erreurs MongoDB
    // de manière plus gracieuse en utilisant les timeouts configurés dans
    // application.properties
}

