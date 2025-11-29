# Backend Location Films - Jersey REST avec MongoDB

Application REST développée avec **Jersey-RS (JAX-RS)** et **MongoDB** pour le système de location de Films.

## 🎯 Architecture

- **Framework REST** : Jersey-RS (JAX-RS 3.1.3)
- **Base de données** : MongoDB
- **Serveur HTTP** : Grizzly (embarqué)
- **Sérialisation JSON** : Jackson
- **Authentification** : JWT
- **Hachage de mots de passe** : BCrypt

## 📋 Prérequis

1. **Java 17** ou supérieur
2. **Maven 3.6+**
3. **MongoDB** installé et démarré (par défaut sur `mongodb://localhost:27017`)
4. **Eclipse IDE for Enterprise Java and Web Developers 2025-09**

## 🚀 Installation et Configuration

### 1. Installer MongoDB

**Windows** :
- Téléchargez MongoDB depuis : https://www.mongodb.com/try/download/community
- Installez MongoDB
- Démarrez le service MongoDB :
  ```cmd
  net start MongoDB
  ```

**Vérifier que MongoDB fonctionne** :
```cmd
mongosh
```

### 2. Configuration du Projet dans Eclipse

1. **Ouvrir Eclipse 2025-09**

2. **Importer le projet Maven** :
   - `File` → `Import...`
   - `Maven` → `Existing Maven Projects`
   - Sélectionnez le dossier `backend-Films`
   - Cliquez `Finish`

3. **Mettre à jour Maven** :
   - Clic droit sur le projet → `Maven` → `Update Project...`
   - Cochez **"Force Update of Snapshots/Releases"**
   - Cliquez `OK`

4. **Vérifier Java 17** :
   - Clic droit sur le projet → `Properties`
   - `Java Build Path` → `Libraries`
   - Vérifiez que **JavaSE-17** est présent

5. **Installer Lombok** (si nécessaire) :
   - Téléchargez `lombok.jar` depuis : https://projectlombok.org/download
   - Double-cliquez sur `lombok.jar`
   - Sélectionnez votre installation Eclipse
   - Cliquez `Install / Update`
   - Redémarrez Eclipse

### 3. Configuration MongoDB

Le projet se connecte par défaut à :
- **URI** : `mongodb://localhost:27017`
- **Base de données** : `locationfilms`

Pour changer la configuration, modifiez les variables système ou le fichier `mongodb.properties`.

### 4. Lancer l'Application

#### Option 1 : Depuis Eclipse

1. Ouvrez `Main.java`
2. Clic droit → `Run As` → `Java Application`
3. L'application démarre sur `http://localhost:3001`

#### Option 2 : En ligne de commande

```bash
cd backend-Films
mvn clean compile exec:java -Dexec.mainClass="com.locationfilms.Main"
```

Ou avec le wrapper Maven :
```bash
mvnw.cmd clean compile exec:java -Dexec.mainClass="com.locationfilms.Main"
```

#### Option 3 : Créer un JAR exécutable

```bash
mvn clean package
java -jar target/backend-Films-1.0.0.jar
```

## 📡 Endpoints API

### Authentification

- `POST /api/auth/register` - Inscription
- `POST /api/auth/login` - Connexion
- `POST /api/auth/admin/login` - Connexion admin

### Véhicules

- `GET /api/Films` - Liste tous les véhicules
- `GET /api/Films?q=search` - Recherche de véhicules
- `GET /api/admin/Films` - Liste tous les véhicules (admin)
- `POST /api/admin/Films` - Créer un véhicule (admin)
- `PUT /api/admin/Films/{id}` - Mettre à jour un véhicule (admin)
- `DELETE /api/admin/Films/{id}` - Supprimer un véhicule (admin)

### Réservations

- `GET /api/admin/reservations` - Liste toutes les réservations (admin)
- `PUT /api/admin/reservations/{id}` - Mettre à jour le statut d'une réservation (admin)

## 🔧 Structure du Projet

```
backend-Films/
├── src/main/java/com/locationfilms/
│   ├── Main.java                    # Point d'entrée - Lance le serveur Grizzly
│   ├── JerseyApplication.java       # Configuration JAX-RS
│   ├── config/
│   │   ├── MongoDBConnection.java   # Connexion MongoDB
│   │   └── JwtUtil.java             # Utilitaires JWT
│   ├── dao/                         # Data Access Objects (MongoDB)
│   │   ├── UserDAO.java
│   │   ├── FilmDAO.java
│   │   └── ReservationDAO.java
│   ├── entity/                      # Entités MongoDB
│   │   ├── User.java
│   │   ├── Film.java
│   │   └── Reservation.java
│   ├── resource/                    # Ressources JAX-RS (Controllers)
│   │   ├── AuthResource.java
│   │   ├── FilmResource.java
│   │   ├── ReservationResource.java
│   │   └── CORSFilter.java
│   ├── service/                     # Services métier
│   │   ├── AuthService.java
│   │   ├── UserService.java
│   │   ├── FilmService.java
│   │   └── ReservationService.java
│   └── dto/                         # Data Transfer Objects
│       ├── UserDto.java
│       ├── LoginRequest.java
│       ├── RegisterRequest.java
│       └── JwtResponse.java
└── pom.xml                          # Configuration Maven
```

## 🗄️ Base de Données MongoDB

### Collections

- **users** : Utilisateurs (clients et admins)
- **Films** : Véhicules disponibles
- **reservations** : Réservations

### Structure des Documents

**User** :
```json
{
  "_id": ObjectId("..."),
  "nom": "john_doe",
  "password": "$2a$10$...",
  "email": "john@example.com",
  "prenom": "John",
  "telephone": "0123456789",
  "adresse": "123 Rue Example",
  "role": "client",
  "reservationIds": [],
  "createdAt": "2025-01-01T10:00:00",
  "updatedAt": "2025-01-01T10:00:00"
}
```

**Film** :
```json
{
  "_id": ObjectId("..."),
  "nom": "Peugeot 208",
  "description": "Film compacte",
  "prix": 50.0,
  "image": "peugeot208.jpg",
  "createdAt": "2025-01-01T10:00:00",
  "updatedAt": "2025-01-01T10:00:00"
}
```

**Reservation** :
```json
{
  "_id": ObjectId("..."),
  "userId": ObjectId("..."),
  "FilmId": ObjectId("..."),
  "dateDebut": "2025-01-15",
  "dateFin": "2025-01-20",
  "prixTotal": 250.0,
  "statut": "en_attente",
  "reduction": 0.0,
  "remise": 0.0,
  "createdAt": "2025-01-01T10:00:00",
  "updatedAt": "2025-01-01T10:00:00"
}
```

## 🐛 Résolution des Problèmes

### Erreur : MongoDB non accessible

**Solution** :
1. Vérifiez que MongoDB est démarré :
   ```cmd
   net start MongoDB
   ```
2. Vérifiez la connexion :
   ```cmd
   mongosh
   ```
3. Vérifiez l'URI dans `MongoDBConnection.java`

### Erreur : Port 3001 déjà utilisé

**Solution** :
- Modifiez le port dans `Main.java` :
  ```java
  public static final String BASE_URI = "http://localhost:8080/";
  ```

### Erreur : Dépendances Maven non résolues

**Solution** :
1. Clic droit sur le projet → `Maven` → `Update Project`
2. Cochez "Force Update of Snapshots/Releases"
3. Vérifiez votre connexion Internet

### Erreur : Lombok non reconnu

**Solution** :
1. Installez Lombok dans Eclipse (voir section Installation)
2. Redémarrez Eclipse
3. `Project` → `Clean...`

## 📝 Notes Importantes

1. **MongoDB doit être démarré** avant de lancer l'application
2. Les **IDs sont des ObjectId MongoDB** (String dans les DTOs)
3. Le **CORS est activé** pour `http://localhost:3000` (frontend)
4. Les **mots de passe sont hachés** avec BCrypt
5. Les **tokens JWT** expirent après 24 heures par défaut

## 🎓 Pour les Étudiants

Ce projet suit l'architecture **REST orientée services** avec :
- **Jersey-RS** pour les services REST
- **MongoDB** comme base de données NoSQL
- **Grizzly** comme serveur HTTP embarqué
- Architecture en couches : Resource → Service → DAO → MongoDB

## 📚 Ressources

- **Jersey Documentation** : https://eclipse-ee4j.github.io/jersey/
- **MongoDB Java Driver** : https://www.mongodb.com/docs/drivers/java/
- **Grizzly HTTP Server** : https://javaee.github.io/grizzly/

## ✅ Checklist de Vérification

- [ ] MongoDB installé et démarré
- [ ] Java 17 configuré dans Eclipse
- [ ] Projet Maven importé dans Eclipse
- [ ] Maven mis à jour (Force Update)
- [ ] Lombok installé (si nécessaire)
- [ ] Application démarre sans erreur
- [ ] MongoDB accessible sur `mongodb://localhost:27017`
- [ ] API accessible sur `http://localhost:3001`

