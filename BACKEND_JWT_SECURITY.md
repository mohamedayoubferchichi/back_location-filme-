# 🔐 Sécurité JWT dans le Backend

## Vue d'ensemble

Le backend utilise un système de sécurité JWT (JSON Web Tokens) complet pour authentifier et autoriser les utilisateurs.

## 📁 Structure des Fichiers de Sécurité

```
backend-Films/src/main/java/com/locationfilms/
├── config/
│   ├── JwtAuthenticationFilter.java    # Filtre pour valider les tokens JWT
│   ├── JwtUtil.java                     # Utilitaires pour générer/valider les tokens
│   ├── SecurityConfig.java              # Configuration Spring Security
│   └── GlobalExceptionHandler.java      # Gestion globale des erreurs
├── exception/
│   └── JwtAuthenticationException.java  # Exception personnalisée JWT
└── util/
    └── JwtHelper.java                    # Helper pour extraire les infos JWT
```

## 🔑 Composants Principaux

### 1. **JwtUtil** - Génération et Validation des Tokens

**Fonctions principales** :
- `generateToken(username, role)` - Génère un token JWT
- `validateToken(token, username)` - Valide un token pour un utilisateur
- `extractUsername(token)` - Extrait le nom d'utilisateur du token
- `extractExpiration(token)` - Extrait la date d'expiration
- `getRoleFromToken(token)` - Extrait le rôle du token
- `isTokenExpired(token)` - Vérifie si le token est expiré

**Configuration** (`application.properties`) :
```properties
jwt.secret=your-secret-key-change-in-production-use-a-long-and-random-string-here
jwt.expiration=86400000  # 24 heures en millisecondes
```

### 2. **JwtAuthenticationFilter** - Filtre de Sécurité

Ce filtre intercepte **toutes les requêtes** et :
- ✅ Extrait le token du header `Authorization: Bearer <token>`
- ✅ Valide le token JWT
- ✅ Configure l'authentification Spring Security
- ✅ Gère les erreurs (token expiré, signature invalide, etc.)

**Fonctionnement** :
1. Vérifie la présence du header `Authorization`
2. Extrait le token (après "Bearer ")
3. Décode et valide le token
4. Charge les détails de l'utilisateur
5. Configure le contexte de sécurité

### 3. **SecurityConfig** - Configuration Spring Security

**Endpoints publics** (pas de token requis) :
- `/api/auth/**` - Authentification (register, login)
- `/api/Films` - Liste des véhicules (lecture seule)
- `/swagger-ui/**` - Documentation Swagger
- `/api-docs/**` - API Docs

**Endpoints protégés** :
- `/api/admin/**` - Nécessite le rôle `ROLE_ADMIN`
- `/api/reservations/**` - Nécessite une authentification (`isAuthenticated()`)
- Tous les autres endpoints - Nécessitent une authentification

### 4. **JwtHelper** - Utilitaire pour les Contrôleurs

**Fonctions utiles** :
```java
@Autowired
private JwtHelper jwtHelper;

// Récupérer le nom d'utilisateur actuel
String username = jwtHelper.getCurrentUsername();

// Récupérer le rôle actuel
String role = jwtHelper.getCurrentUserRole();

// Vérifier si c'est un admin
boolean isAdmin = jwtHelper.isAdmin();

// Vérifier si l'utilisateur est authentifié
boolean authenticated = jwtHelper.isAuthenticated();
```

### 5. **GlobalExceptionHandler** - Gestion des Erreurs

Gère automatiquement :
- ✅ **ExpiredJwtException** - Token expiré → `401 UNAUTHORIZED`
- ✅ **SignatureException** - Signature invalide → `401 UNAUTHORIZED`
- ✅ **JwtAuthenticationException** - Erreur d'authentification → `401 UNAUTHORIZED`
- ✅ **AccessDeniedException** - Accès refusé → `403 FORBIDDEN`
- ✅ **BadCredentialsException** - Mauvais identifiants → `401 UNAUTHORIZED`
- ✅ **AuthenticationException** - Erreur d'authentification → `401 UNAUTHORIZED`

## 🛡️ Utilisation dans les Contrôleurs

### Exemple 1 : Endpoint protégé avec authentification

```java
@PostMapping("/Film/{FilmId}")
@PreAuthorize("isAuthenticated()")
@Operation(summary = "Créer une réservation", 
           security = @SecurityRequirement(name = "bearerAuth"))
public ResponseEntity<?> createReservation(
        @PathVariable String FilmId,
        @Valid @RequestBody ReservationRequest request) {
    
    // Vérifier l'authentification
    if (!jwtHelper.isAuthenticated()) {
        return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                .body(Map.of("error", "Authentification requise", "code", "UNAUTHORIZED"));
    }
    
    // Récupérer l'utilisateur connecté
    String username = jwtHelper.getCurrentUsername();
    
    // Créer la réservation
    Reservation created = reservationService.createReservation(username, FilmId, request);
    return ResponseEntity.status(HttpStatus.CREATED).body(created);
}
```

### Exemple 2 : Endpoint admin

```java
@GetMapping("/admin/users")
@PreAuthorize("hasRole('ADMIN')")
@Operation(summary = "Liste tous les utilisateurs (Admin)", 
           security = @SecurityRequirement(name = "bearerAuth"))
public ResponseEntity<?> getAllUsers() {
    // Seuls les admins peuvent accéder
    // Le filtre JWT vérifie automatiquement le token et le rôle
    return ResponseEntity.ok(userService.getAllUsers());
}
```

## 🔒 Structure d'un Token JWT

Un token JWT contient :
```json
{
  "sub": "username",
  "role": "client",
  "iat": 1234567890,
  "exp": 1234654290
}
```

- `sub` (Subject) : Nom d'utilisateur
- `role` : Rôle de l'utilisateur (client/admin)
- `iat` (Issued At) : Date d'émission
- `exp` (Expiration) : Date d'expiration

## 📝 Flux d'Authentification

### 1. **Inscription/Connexion**
```
Client → POST /api/auth/register ou /api/auth/login
       ← Token JWT + User Info
```

### 2. **Requête Authentifiée**
```
Client → GET /api/reservations/my-reservations
         Headers: Authorization: Bearer <token>
       ← Liste des réservations
```

### 3. **Validation du Token**
```
1. JwtAuthenticationFilter intercepte la requête
2. Extrait le token du header Authorization
3. Valide la signature et l'expiration
4. Charge UserDetails depuis la base de données
5. Configure SecurityContext avec l'authentification
6. Spring Security vérifie @PreAuthorize
7. Le contrôleur reçoit la requête authentifiée
```

## ⚠️ Gestion des Erreurs

### Token Expiré
```json
{
  "error": "Token JWT expiré. Veuillez vous reconnecter.",
  "code": "TOKEN_EXPIRED"
}
```
**Status** : `401 UNAUTHORIZED`

### Token Invalide
```json
{
  "error": "Token JWT invalide. Signature incorrecte.",
  "code": "INVALID_TOKEN"
}
```
**Status** : `401 UNAUTHORIZED`

### Accès Refusé
```json
{
  "error": "Accès refusé. Vous n'avez pas les permissions nécessaires.",
  "code": "ACCESS_DENIED"
}
```
**Status** : `403 FORBIDDEN`

## 🎯 Bonnes Pratiques

### 1. **Toujours utiliser @PreAuthorize**
```java
@PreAuthorize("isAuthenticated()")  // Pour les utilisateurs authentifiés
@PreAuthorize("hasRole('ADMIN')")   // Pour les admins uniquement
```

### 2. **Utiliser JwtHelper dans les contrôleurs**
```java
@Autowired
private JwtHelper jwtHelper;

// Au lieu de :
Authentication auth = SecurityContextHolder.getContext().getAuthentication();
String username = auth.getName();

// Utiliser :
String username = jwtHelper.getCurrentUsername();
```

### 3. **Gérer les erreurs proprement**
```java
if (!jwtHelper.isAuthenticated()) {
    return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
            .body(Map.of("error", "Authentification requise", "code", "UNAUTHORIZED"));
}
```

### 4. **Vérifier les permissions**
```java
// Vérifier que la ressource appartient à l'utilisateur
if (!reservation.getUser().getNom().equals(jwtHelper.getCurrentUsername())) {
    return ResponseEntity.status(HttpStatus.FORBIDDEN)
            .body(Map.of("error", "Accès refusé", "code", "FORBIDDEN"));
}
```

## 🔍 Débogage

### Logs du Filtre JWT
Le filtre JWT log automatiquement :
- ✅ Extraction réussie du token
- ⚠️ Token expiré
- ❌ Signature invalide
- ❌ Erreurs de parsing

### Vérifier un Token
```java
// Dans un contrôleur ou service
@Autowired
private JwtUtil jwtUtil;

String username = jwtUtil.extractUsername(token);
String role = jwtUtil.getRoleFromToken(token);
boolean isValid = jwtUtil.validateToken(token, username);
```

## ✅ Checklist de Sécurité

- [x] Filtre JWT configuré et actif
- [x] Validation automatique des tokens
- [x] Gestion des erreurs JWT (expiré, invalide)
- [x] Protection des endpoints avec @PreAuthorize
- [x] Vérification des rôles pour les endpoints admin
- [x] Helper JwtHelper pour faciliter l'utilisation
- [x] Messages d'erreur clairs avec codes
- [x] CORS configuré pour le frontend
- [x] Logs pour le débogage

## 🚀 Résumé

Le système de sécurité JWT est **complètement intégré** dans le backend :

- ✅ **Filtre automatique** : Valide tous les tokens JWT
- ✅ **Gestion d'erreurs** : Messages clairs pour chaque type d'erreur
- ✅ **Utilitaires** : JwtHelper pour faciliter l'utilisation
- ✅ **Protection** : Tous les endpoints sensibles sont protégés
- ✅ **Logs** : Débogage facilité avec les logs

**Tous les endpoints protégés utilisent maintenant le système JWT centralisé !**

