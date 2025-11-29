# Projet SOA - Location de Films 🎬

Système complet de location de films développé avec Spring Boot (backend) et React (frontend).

## 🎥 Description

Une plateforme moderne de location de films en streaming avec une interface élégante et des fonctionnalités complètes de gestion.

## 📁 Structure du Projet

```
location-films/
├── backend-films/           # Backend Spring Boot
│   ├── src/
│   │   ├── main/java/       # Code source Java
│   │   └── main/resources/  # Configuration
│   └── pom.xml              # Configuration Maven
├── location-films-frontend/ # Frontend React
│   ├── src/                 # Code source React
│   └── package.json         # Dépendances npm
├── start.bat                # Script de démarrage Windows
├── start.ps1                # Script de démarrage PowerShell
└── package.json             # Scripts de gestion du projet
```

## 🎯 Prérequis

### Backend (Spring Boot)
- Java 17 ou supérieur
- Maven 3.6+ (inclus dans le projet via Maven Wrapper)
- MongoDB (optionnel, H2 par défaut)

### Frontend (React)
- Node.js 16+ et npm

## 🚀 Installation

### Installation complète (Recommandé)

1. **Installer les dépendances du frontend** :
   ```bash
   cd location-films-frontend
   npm install
   cd ..
   ```

2. **Compiler le backend** :
   ```bash
   cd backend-films
   mvnw clean install
   cd ..
   ```

   Ou sur Windows :
   ```cmd
   cd backend-films
   mvnw.cmd clean install
   cd ..
   ```

### Démarrage Rapide

#### Option 1 : Utiliser les scripts fournis

**Windows (Batch)** :
```cmd
start.bat
```

**Windows (PowerShell)** :
```powershell
.\start.ps1
```

#### Option 2 : Démarrage manuel

**Terminal 1 - Backend** :
```bash
cd backend-films
mvnw spring-boot:run
```

**Terminal 2 - Frontend** :
```bash
cd location-films-frontend
npm start
```

## 🌐 Accès à l'Application

- **Frontend** : http://localhost:3000
- **Backend API** : http://localhost:3001
- **Swagger UI** : http://localhost:3001/swagger-ui.html
- **H2 Console** : http://localhost:3001/h2-console
  - JDBC URL: `jdbc:h2:mem:locationfilmsdb`
  - Username: `sa`
  - Password: (vide)

## 👤 Compte Admin par Défaut

Un compte administrateur est créé automatiquement au démarrage :

- **Nom d'utilisateur** : `admin`
- **Mot de passe** : `admin123`

## ✨ Fonctionnalités

### Backend (Spring Boot)
✅ Web Service REST avec Spring Boot  
✅ Entités JPA avec relations (@OneToMany, @ManyToMany)  
✅ Spring Security avec JWT  
✅ Gestion des rôles (USER, ADMIN)  
✅ Validation des données (@Valid)  
✅ Documentation API avec Swagger/OpenAPI  
✅ Services et Repositories  
✅ Configuration CORS  

### Frontend (React)
✅ Interface utilisateur React moderne avec thème cinéma  
✅ Design premium avec animations et effets  
✅ Consommation des API REST  
✅ Authentification JWT  
✅ Gestion des utilisateurs (Admin)  
✅ Gestion des films (Admin)  
✅ Gestion des locations (Admin)  
✅ Recherche et filtrage de films  
✅ Thème sombre avec couleurs or et bleu  

## 🏗️ Architecture

### Backend
- **Packages** :
  - `entity` : Entités JPA (User, Film, Reservation)
  - `repository` : Repositories Spring Data JPA
  - `service` : Services métier
  - `controller` : Controllers REST
  - `config` : Configuration (Security, JWT, Swagger)
  - `dto` : Data Transfer Objects

### Frontend
- **Composants React** :
  - `App.js` : Composant principal avec routing et design cinéma
  - `Login.js` : Authentification
  - `Admin.js` : Panel administrateur
  - `navbar.js` : Barre de navigation
  - Autres composants (FAQ, CentresLivraison, etc.)

## 📡 API Documentation

La documentation complète de l'API est disponible via Swagger :
- Accédez à http://localhost:3001/swagger-ui.html
- Toutes les routes sont documentées avec exemples
- Possibilité de tester les endpoints directement depuis Swagger

## 🔌 Endpoints Principaux

### Authentification
- `POST /api/auth/register` - Inscription
- `POST /api/auth/login` - Connexion
- `POST /api/auth/admin/login` - Connexion admin

### Films
- `GET /api/films` - Liste des films (public)
- `GET /api/admin/films` - Liste complète (admin)
- `POST /api/admin/films` - Créer (admin)
- `PUT /api/admin/films/{id}` - Modifier (admin)
- `DELETE /api/admin/films/{id}` - Supprimer (admin)

### Utilisateurs (Admin uniquement)
- `GET /api/admin/users` - Liste
- `PUT /api/admin/users/{id}` - Modifier
- `DELETE /api/admin/users/{id}` - Supprimer

### Locations (Admin uniquement)
- `GET /api/admin/reservations` - Liste
- `PUT /api/admin/reservations/{id}` - Modifier statut

## 💾 Base de Données

- **Type** : H2 Database (en mémoire) / MongoDB (optionnel)
- **Initialisation** : Automatique au démarrage
- **Admin par défaut** : Créé automatiquement

## 🛠️ Technologies

### Backend
- Spring Boot 3.2.0
- Spring Security
- Spring Data JPA
- JWT (JSON Web Token)
- Swagger/OpenAPI 3
- H2 Database / MongoDB
- Lombok
- Maven

### Frontend
- React 19
- React Router DOM
- Bootstrap 5
- CSS personnalisé avec thème cinéma
- Fetch API

## 🎨 Design

Le frontend utilise un thème cinéma premium avec :
- Palette de couleurs : Or (#FFD700), Orange (#FFA500), Bleu foncé (#16213e), Noir (#1a1a2e)
- Animations fluides et effets de hover
- Cartes avec effet de glow
- Scrollbar personnalisée
- Design responsive

## 🧪 Tests

### Backend
```bash
cd backend-films
mvnw test
```

### Frontend
```bash
cd location-films-frontend
npm test
```

## ❓ Problèmes Courants

### Le backend ne démarre pas
- Vérifiez que Java 17+ est installé : `java -version`
- Vérifiez que le port 3001 est libre

### Le frontend ne peut pas se connecter au backend
- Vérifiez que le backend est démarré sur le port 3001
- Vérifiez la configuration CORS dans `SecurityConfig.java`

### Erreur Maven
- Utilisez le Maven Wrapper inclus : `mvnw` ou `mvnw.cmd`
- Vérifiez votre connexion Internet (Maven télécharge les dépendances)

## 🤝 Contribution

1. Créer une branche pour votre fonctionnalité
2. Commiter vos changements
3. Pousser vers la branche
4. Ouvrir une Pull Request

## 📄 Licence

Ce projet est développé dans le cadre d'un projet académique SOA.

## 👥 Auteurs

Équipe de développement - Projet SOA

## 🎬 Fonctionnalités à venir

- [ ] Système de notation des films
- [ ] Recommandations personnalisées
- [ ] Bandes-annonces intégrées
- [ ] Système de favoris
- [ ] Historique de visionnage
- [ ] Mode sombre/clair
