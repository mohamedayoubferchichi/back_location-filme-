# Architecture MVC du Projet

## Structure MVC Complète

Le projet suit l'architecture **MVC (Model-View-Controller)** avec Spring Boot :

```
backend-Films/
└── src/main/java/com/locationfilms/
    ├── locationfilmsApplication.java  # Point d'entrée Spring Boot
    │
    ├── controller/        # ✅ CONTROLLER (Couche Présentation)
    │   ├── AuthController.java
    │   ├── FilmController.java
    │   ├── UserController.java
    │   ├── ReservationController.java
    │   └── TestController.java
    │
    ├── service/           # ✅ SERVICE (Couche Métier)
    │   ├── AuthService.java
    │   ├── UserService.java
    │   ├── FilmService.java
    │   ├── ReservationService.java
    │   └── CustomUserDetailsService.java
    │
    ├── repository/        # ✅ REPOSITORY (Couche Accès Données)
    │   ├── UserRepository.java
    │   ├── FilmRepository.java
    │   └── ReservationRepository.java
    │
    ├── entity/            # ✅ MODEL (Modèle de Données - Entités JPA)
    │   ├── User.java
    │   ├── Film.java
    │   └── Reservation.java
    │
    ├── dto/               # ✅ DTO (Data Transfer Objects)
    │   ├── UserDto.java
    │   ├── LoginRequest.java
    │   ├── RegisterRequest.java
    │   └── JwtResponse.java
    │
    └── config/            # ✅ CONFIGURATION (Configuration Spring)
        ├── SecurityConfig.java
        ├── JwtUtil.java
        ├── JwtAuthenticationFilter.java
        ├── SwaggerConfig.java
        ├── GlobalExceptionHandler.java
        └── DataInitializer.java
```

## Flux MVC dans le Projet

### 1. **CONTROLLER** (Couche Présentation)
**Rôle** : Recevoir les requêtes HTTP, valider les données, appeler les services

**Exemple** : `AuthController.java`
```java
@RestController
@RequestMapping("/api/auth")
public class AuthController {
    @Autowired
    private AuthService authService;  // Injection du service
    
    @PostMapping("/register")
    public ResponseEntity<?> register(@Valid @RequestBody RegisterRequest request) {
        // Appel au service (couche métier)
        JwtResponse response = authService.register(request);
        return ResponseEntity.ok(response);
    }
}
```

### 2. **SERVICE** (Couche Métier)
**Rôle** : Contenir la logique métier, traiter les données, appeler les repositories

**Exemple** : `AuthService.java`
```java
@Service
@Transactional
public class AuthService {
    @Autowired
    private UserRepository userRepository;  // Injection du repository
    
    public JwtResponse register(RegisterRequest request) {
        // Logique métier
        User user = new User();
        user.setNom(request.getNom());
        // ...
        
        // Appel au repository (couche données)
        user = userRepository.save(user);
        
        // Retourne le résultat
        return new JwtResponse(token, convertToDto(user));
    }
}
```

### 3. **REPOSITORY** (Couche Accès Données)
**Rôle** : Interagir avec la base de données via JPA

**Exemple** : `UserRepository.java`
```java
@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByNom(String nom);
    boolean existsByNom(String nom);
}
```

### 4. **MODEL** (Modèle de Données)
**Rôle** : Représenter les entités de la base de données

**Exemple** : `User.java`
```java
@Entity
@Table(name = "users")
@Getter
@Setter
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank
    private String nom;
    
    // Relations JPA
    @OneToMany(mappedBy = "user")
    private List<Reservation> reservations;
}
```

### 5. **DTO** (Data Transfer Objects)
**Rôle** : Transférer des données entre les couches sans exposer les entités

**Exemple** : `UserDto.java`
```java
@Getter
@Setter
public class UserDto {
    private Long id;
    private String nom;
    private String email;
    // Pas de password pour la sécurité
}
```

## Flux de Données MVC

```
Client (Frontend React)
    ↓
    ↓ HTTP Request
    ↓
┌─────────────────────────────────────┐
│  CONTROLLER                         │  ← Reçoit les requêtes
│  - AuthController                   │     Valide les données
│  - FilmController               │     Appelle les services
│  - UserController                   │
└─────────────────────────────────────┘
    ↓
    ↓ Appel de méthodes
    ↓
┌─────────────────────────────────────┐
│  SERVICE (Logique Métier)           │  ← Contient la logique
│  - AuthService                      │     Traite les données
│  - FilmService                  │     Appelle les repositories
│  - UserService                      │
└─────────────────────────────────────┘
    ↓
    ↓ Appel de méthodes JPA
    ↓
┌─────────────────────────────────────┐
│  REPOSITORY (Accès Données)         │  ← Interagit avec la DB
│  - UserRepository                   │     Requêtes JPA
│  - FilmRepository               │     CRUD operations
│  - ReservationRepository            │
└─────────────────────────────────────┘
    ↓
    ↓ SQL / JPA Queries
    ↓
┌─────────────────────────────────────┐
│  DATABASE (H2)                      │  ← Stockage des données
│  - Tables: users, Films, etc.  │
└─────────────────────────────────────┘
```

## Avantages de cette Architecture MVC

✅ **Séparation des responsabilités** : Chaque couche a un rôle précis
✅ **Maintenabilité** : Code organisé et facile à modifier
✅ **Testabilité** : Chaque couche peut être testée indépendamment
✅ **Réutilisabilité** : Les services peuvent être réutilisés
✅ **Sécurité** : Contrôle centralisé dans les controllers
✅ **Évolutivité** : Facile d'ajouter de nouvelles fonctionnalités

## Respect des Principes MVC

- ✅ **MODEL** : Entités JPA (User, Film, Reservation)
- ✅ **VIEW** : Frontend React (dans `location-films/`)
- ✅ **CONTROLLER** : Controllers REST Spring Boot
- ✅ **SERVICE** : Logique métier séparée
- ✅ **REPOSITORY** : Accès aux données abstrait

