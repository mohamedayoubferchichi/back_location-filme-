package com.locationfilms.config;

import com.locationfilms.service.CustomUserDetailsService;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

/**
 * Filtre JWT pour authentifier les requêtes avec token Bearer
 * Ce filtre intercepte toutes les requêtes et valide le token JWT
 */
@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {
    
    @Autowired
    private CustomUserDetailsService userDetailsService;
    
    @Autowired
    private JwtUtil jwtUtil;
    
    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        
        final String authorizationHeader = request.getHeader("Authorization");
        
        String username = null;
        String jwt = null;
        
        // Extraire le token du header Authorization
        if (authorizationHeader != null && authorizationHeader.startsWith("Bearer ")) {
            jwt = authorizationHeader.substring(7);
            try {
                username = jwtUtil.extractUsername(jwt);
                logger.debug("Token JWT extrait pour l'utilisateur: " + username);
            } catch (io.jsonwebtoken.ExpiredJwtException e) {
                logger.warn("Token JWT expiré: " + e.getMessage());
                // Ne pas bloquer la requête ici, laisser Spring Security gérer
            } catch (io.jsonwebtoken.security.SignatureException e) {
                logger.error("Signature JWT invalide: " + e.getMessage());
                // Ne pas bloquer la requête ici, laisser Spring Security gérer
            } catch (Exception e) {
                logger.error("Erreur lors du parsing du token JWT: " + e.getMessage());
                // Ne pas bloquer la requête ici, laisser Spring Security gérer
            }
        } else {
            logger.debug("Aucun header Authorization trouvé pour: " + request.getRequestURI());
        }
        
        // Valider le token et configurer l'authentification
        if (username != null && SecurityContextHolder.getContext().getAuthentication() == null) {
            try {
                UserDetails userDetails = this.userDetailsService.loadUserByUsername(username);
                
                // Valider le token
                if (jwtUtil.validateToken(jwt, username)) {
                    UsernamePasswordAuthenticationToken authToken = new UsernamePasswordAuthenticationToken(
                            userDetails, null, userDetails.getAuthorities());
                    authToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                    SecurityContextHolder.getContext().setAuthentication(authToken);
                    logger.debug("Authentification configurée pour l'utilisateur: " + username);
                } else {
                    logger.warn("Token JWT invalide pour l'utilisateur: " + username);
                }
            } catch (Exception e) {
                logger.error("Erreur lors de la validation du token pour l'utilisateur " + username + ": " + e.getMessage());
                // Ne pas bloquer la requête, laisser Spring Security gérer l'authentification
            }
        }
        
        chain.doFilter(request, response);
    }
}

