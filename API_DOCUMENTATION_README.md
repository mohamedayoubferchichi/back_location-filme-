# Documentation API - Location Films

Ce document explique comment utiliser la documentation API de l'application Location Films.

## Fichiers de documentation

- **`API_DOCUMENTATION.yaml`** : Fichier OpenAPI 3.0.3 complet décrivant tous les endpoints de l'API

## Accès à la documentation interactive (Swagger UI)

L'application Spring Boot est configurée avec Swagger/OpenAPI. Une fois l'application démarrée, vous pouvez accéder à la documentation interactive via :

**URL :** `http://localhost:3001/swagger-ui.html` ou `http://localhost:3001/swagger-ui/index.html`

### Utilisation de Swagger UI

1. **Démarrer l'application backend**
   ```bash
   cd backend-Films
   mvn spring-boot:run
   ```

2. **Ouvrir Swagger UI dans votre navigateur**
   - Accédez à `http://localhost:3001/swagger-ui.html`

3. **Tester les endpoints**
   - Cliquez sur un endpoint pour voir les détails
   - Cliquez sur "Try it out" pour tester l'endpoint
   - Remplissez les paramètres requis
   - Cliquez sur "Execute" pour envoyer la requête

4. **Authentification JWT**
   - Pour les endpoints protégés, vous devez d'abord vous authentifier via `/api/auth/login` ou `/api/auth/admin/login`
   - Copiez le token JWT retourné
   - Cliquez sur le bouton "Authorize" en haut de la page Swagger
   - Entrez le token dans le format : `Bearer <votre-token>`
   - Cliquez sur "Authorize" puis "Close"

## Structure de l'API

### Endpoints publics (sans authentification)

- `POST /api/auth/register` - Inscription d'un nouvel utilisateur
- `POST /api/auth/login` - Connexion utilisateur
- `POST /api/auth/admin/login` - Connexion administrateur
- `GET /api/Films` - Liste des véhicules disponibles

### Endpoints utilisateur (authentification requise)

- `POST /api/reservations/Film/{FilmId}` - Créer une réservation
- `GET /api/reservations/my-reservations` - Mes réservations
- `GET /api/reservations/{id}` - Détails d'une réservation

### Endpoints administrateur (rôle ADMIN requis)

**Véhicules :**
- `GET /api/admin/Films` - Liste tous les véhicules
- `POST /api/admin/Films` - Créer un véhicule
- `PUT /api/admin/Films/{id}` - Mettre à jour un véhicule
- `DELETE /api/admin/Films/{id}` - Supprimer un véhicule

**Réservations :**
- `GET /api/admin/reservations` - Liste toutes les réservations
- `PUT /api/admin/reservations/{id}` - Mettre à jour le statut d'une réservation

**Utilisateurs :**
- `GET /api/admin/users` - Liste tous les utilisateurs
- `PUT /api/admin/users/{id}` - Mettre à jour un utilisateur
- `DELETE /api/admin/users/{id}` - Supprimer un utilisateur

## Utilisation du fichier OpenAPI

### Visualiser avec des outils externes

Le fichier `API_DOCUMENTATION.yaml` peut être utilisé avec plusieurs outils :

1. **Swagger Editor** (en ligne)
   - Allez sur https://editor.swagger.io/
   - Collez le contenu du fichier YAML
   - Visualisez et testez l'API

2. **Postman**
   - Importez le fichier YAML dans Postman
   - Postman générera automatiquement une collection avec tous les endpoints

3. **Insomnia**
   - Importez le fichier OpenAPI dans Insomnia
   - Créez des requêtes pour tester l'API

4. **Redoc**
   - Utilisez Redoc pour générer une documentation HTML élégante
   - Commande : `npx @redocly/cli preview-docs API_DOCUMENTATION.yaml`

### Générer une documentation HTML statique

```bash
# Avec Redoc
npx @redocly/cli build-docs API_DOCUMENTATION.yaml -o api-docs.html

# Avec Swagger Codegen
swagger-codegen generate -i API_DOCUMENTATION.yaml -l html2 -o ./docs
```

## Exemples d'utilisation

### 1. Inscription d'un utilisateur

```bash
curl -X POST http://localhost:3001/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "jean_dupont",
    "password": "motdepasse123",
    "confirmPassword": "motdepasse123",
    "email": "jean.dupont@example.com",
    "prenom": "Jean",
    "telephone": "0123456789",
    "adresse": "123 Rue Example, Paris"
  }'
```

### 2. Connexion

```bash
curl -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "jean_dupont",
    "password": "motdepasse123"
  }'
```

Réponse :
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "type": "Bearer",
  "user": {
    "id": "...",
    "nom": "jean_dupont",
    "email": "jean.dupont@example.com",
    "role": "client"
  }
}
```

### 3. Créer une réservation (avec token JWT)

```bash
curl -X POST http://localhost:3001/api/reservations/Film/507f1f77bcf86cd799439011 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer <votre-token-jwt>" \
  -d '{
    "dateDebut": "2024-06-01",
    "dateFin": "2024-06-05",
    "prixTotal": 359.96,
    "reduction": 0.0,
    "remise": 0.0
  }'
```

## Codes de statut HTTP

- `200` - Succès
- `201` - Créé avec succès
- `400` - Erreur de validation
- `401` - Non authentifié
- `403` - Accès refusé (permissions insuffisantes)
- `404` - Ressource non trouvée
- `500` - Erreur serveur

## Notes importantes

1. **Authentification JWT** : La plupart des endpoints nécessitent un token JWT valide dans l'en-tête `Authorization: Bearer <token>`

2. **Rôles** : 
   - `client` : Utilisateurs normaux
   - `admin` : Administrateurs avec accès complet

3. **Format des dates** : Utilisez le format ISO 8601 (`YYYY-MM-DD` pour les dates, `YYYY-MM-DDTHH:mm:ss` pour les datetime)

4. **CORS** : L'API accepte les requêtes depuis `http://localhost:3000` (frontend React)

## Support

Pour toute question ou problème, contactez : contact@locationfilms.com

