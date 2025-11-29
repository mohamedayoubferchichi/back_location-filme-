# Comment Démarrer MongoDB

## ⚠️ Important

**MongoDB doit être démarré AVANT de lancer le backend !**

Si MongoDB n'est pas démarré, le backend va s'arrêter immédiatement avec une erreur de connexion.

## 🚀 Méthodes pour Démarrer MongoDB

### Méthode 1 : Service Windows (Recommandé)

Si MongoDB est installé comme service Windows :

```cmd
net start MongoDB
```

Pour arrêter :
```cmd
net stop MongoDB
```

### Méthode 2 : Ligne de Commande

Si MongoDB n'est pas installé comme service :

1. **Créer le dossier de données** (si nécessaire) :
   ```cmd
   mkdir C:\data\db
   ```

2. **Démarrer MongoDB** :
   ```cmd
   mongod --dbpath "C:\data\db"
   ```

   **Important** : Gardez cette fenêtre ouverte ! MongoDB doit rester en cours d'exécution.

### Méthode 3 : MongoDB Compass (Interface Graphique)

1. Installez MongoDB Compass
2. Lancez MongoDB Compass
3. Connectez-vous à `mongodb://localhost:27017`

## ✅ Vérifier que MongoDB est Démarré

### Test 1 : Vérifier le Port

**Windows:**
```cmd
netstat -an | findstr ":27017"
```

**PowerShell:**
```powershell
Get-NetTCPConnection -LocalPort 27017
```

Si vous voyez une ligne avec `:27017`, MongoDB est démarré.

### Test 2 : Connexion avec mongosh

```cmd
mongosh
```

Si MongoDB est démarré, vous verrez :
```
Current Mongosh Log ID: ...
Connecting to: mongodb://127.0.0.1:27017/?directConnection=true&serverSelectionTimeoutMS=2000
Using MongoDB: ...
Using Mongosh: ...
```

Pour quitter mongosh : tapez `exit`

### Test 3 : Test de Connexion depuis le Backend

Une fois le backend démarré, vérifiez les logs. Vous devriez voir :
```
Connected to MongoDB
```

## 🔧 Installation de MongoDB

Si MongoDB n'est pas installé :

### Windows

1. **Télécharger MongoDB Community Server** :
   - Allez sur : https://www.mongodb.com/try/download/community
   - Sélectionnez Windows
   - Téléchargez le fichier `.msi`

2. **Installer MongoDB** :
   - Exécutez le fichier `.msi`
   - Choisissez "Complete" installation
   - Cochez "Install MongoDB as a Service"
   - Cochez "Install MongoDB Compass" (optionnel mais recommandé)

3. **Vérifier l'installation** :
   ```cmd
   mongod --version
   mongosh --version
   ```

### Alternative : MongoDB via Docker

Si vous avez Docker installé :

```cmd
docker run -d -p 27017:27017 --name mongodb mongo:latest
```

Pour arrêter :
```cmd
docker stop mongodb
```

Pour redémarrer :
```cmd
docker start mongodb
```

## 🐛 Problèmes Courants

### Erreur : "MongoDB service not found"

**Solution :** MongoDB n'est pas installé comme service. Utilisez la méthode 2 (ligne de commande).

### Erreur : "Port 27017 already in use"

**Solution :** Un autre processus utilise le port 27017. Trouvez et arrêtez-le :
```cmd
netstat -ano | findstr ":27017"
taskkill /PID <PID> /F
```

### Erreur : "Data directory not found"

**Solution :** Créez le dossier de données :
```cmd
mkdir C:\data\db
```

### Erreur : "Access denied"

**Solution :** Exécutez la commande en tant qu'administrateur.

## 📝 Configuration du Backend

Le backend est configuré pour se connecter à :
- **Host** : localhost
- **Port** : 27017
- **Database** : locationfilms

Ces paramètres sont dans `application.properties` :
```properties
spring.data.mongodb.uri=mongodb://localhost:27017/locationfilms
spring.data.mongodb.database=locationfilms
```

## ✅ Checklist de Démarrage

Avant de lancer le backend :

- [ ] MongoDB est installé
- [ ] MongoDB est démarré (vérifier avec `netstat` ou `mongosh`)
- [ ] Le port 27017 est libre
- [ ] Le dossier de données existe (si utilisation manuelle)

## 🎯 Workflow Recommandé

1. **Démarrer MongoDB** (dans un terminal séparé) :
   ```cmd
   net start MongoDB
   ```
   Ou :
   ```cmd
   mongod --dbpath "C:\data\db"
   ```

2. **Vérifier que MongoDB fonctionne** :
   ```cmd
   mongosh
   ```
   Tapez `exit` pour quitter.

3. **Démarrer le backend** :
   ```cmd
   start-backend.bat
   ```

4. **Vérifier que le backend fonctionne** :
   - Ouvrez : http://localhost:3001/swagger-ui.html
   - Ou : http://localhost:3001/api/Films

## 📞 Support

Si MongoDB ne démarre pas :
1. Vérifiez les logs dans la console
2. Vérifiez que le port 27017 n'est pas utilisé
3. Vérifiez les permissions du dossier de données
4. Réinstallez MongoDB si nécessaire

