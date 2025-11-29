package com.locationfilms.exception;

/**
 * Exception personnalisée pour les erreurs d'authentification JWT
 */
public class JwtAuthenticationException extends RuntimeException {
    
    public JwtAuthenticationException(String message) {
        super(message);
    }
    
    public JwtAuthenticationException(String message, Throwable cause) {
        super(message, cause);
    }
}

