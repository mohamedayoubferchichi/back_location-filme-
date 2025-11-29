# 🔧 Fix : Backend qui s'arrête automatiquement

## ✅ Modifications Apportées

J'ai modifié le backend pour :
1. ✅ Afficher des messages d'erreur plus clairs
2. ✅ Détecter rapidement si MongoDB n'est pas disponible (timeout de 5 secondes)
3. ✅ Afficher des instructions précises si MongoDB n'est pas démarré
4. ✅ Améliorer la gestion des erreurs au démarrage

## 🚀 Solution : Démarrer MongoDB AVANT le Backend

**Le backend a besoin de MongoDB pour fonctionner.** Si MongoDB n'est pas démarré, le backend s'arrêtera automatiquement.

### Étape 1 : Démarrer MongoDB

**Option A - Service Windows (Recommandé):**
```cmd
net start MongoDB
```

**Option B - Ligne de commande:**
```cmd
mongod --dbpath "C:\data\db"
```
⚠️ **Important:** Gardez cette fenêtre ouverte !

### Étape 2 : Vérifier que MongoDB fonctionne

```cmd
mongosh
```

Si vous voyez le prompt MongoDB, c'est bon ! Tapez `exit` pour quitter.

### Étape 3 : Démarrer le Backend

```cmd
start-backend.bat
```

Ou:
```cmd
.\start-backend.ps1
```

## 📋 Checklist de Démarrage

Avant de lancer le backend, vérifiez :

- [ ] MongoDB est démarré
  - Test: `mongosh` doit fonctionner
  - Ou: `netstat -an | findstr ":27017"` doit afficher une ligne
  
- [ ] Le port 3001 est libre
  - Test: `netstat -an | findstr ":3001"` ne doit rien afficher
  
- [ ] Java 17+ est installé
  - Test: `java -version`

## 🐛 Si le Backend S'Arrête Toujours

### 1. Vérifier les Logs

Quand vous lancez le backend, lisez les messages d'erreur. Ils vous diront exactement quel est le problème.

### 2. Erreur : "Connection refused" ou "MongoDB"

**Solution:**
```cmd
net start MongoDB
```

Puis redémarrez le backend.

### 3. Erreur : "Port 3001 already in use"

**Solution:**
```cmd
netstat -ano | findstr ":3001"
taskkill /PID <PID> /F
```

Ou changez le port dans `application.properties`:
```properties
server.port=3002
```

### 4. Erreur : "JAVA_HOME not found"

**Solution:**
Installez Java 17+ ou configurez JAVA_HOME:
```cmd
setx JAVA_HOME "C:\Program Files\Java\jdk-17"
```

Redémarrez le terminal.

## 🔍 Messages d'Erreur Améliorés

Maintenant, si le backend s'arrête, vous verrez des messages clairs comme :

```
❌ Erreur au démarrage de l'application!
⚠️  PROBLÈME: MongoDB n'est pas disponible!

SOLUTION:
1. Démarrer MongoDB dans un terminal séparé:
   net start MongoDB
   Ou: mongod --dbpath "C:\data\db"

2. Vérifier que MongoDB fonctionne:
   mongosh

3. Redémarrer cette application
```

## ✅ Vérifier que le Backend Fonctionne

Une fois démarré, vous devriez voir :

```
===============================================================
  BACKEND LOCATION DE FilmS - DÉMARRAGE
===============================================================

✅ MongoDB est connecté et fonctionne correctement!
✅ L'application est prête à recevoir des requêtes!

📍 API disponible sur: http://localhost:3001
📍 Swagger UI: http://localhost:3001/swagger-ui.html
📍 Documentation API: http://localhost:3001/v3/api-docs

===============================================================
  Appuyez sur Ctrl+C pour arrêter l'application
===============================================================
```

## 🎯 Workflow Recommandé

1. **Terminal 1 - MongoDB:**
   ```cmd
   net start MongoDB
   ```
   (Ou gardez `mongod --dbpath "C:\data\db"` en cours d'exécution)

2. **Terminal 2 - Backend:**
   ```cmd
   cd backend-Films
   start-backend.bat
   ```

3. **Vérifier:**
   - Ouvrez: http://localhost:3001/swagger-ui.html
   - Testez: http://localhost:3001/api/Films

## 📝 Notes Importantes

- **MongoDB doit être démarré AVANT le backend**
- Le backend ne peut pas démarrer sans MongoDB
- Si MongoDB s'arrête, le backend continuera mais les fonctionnalités MongoDB ne fonctionneront pas
- Pour arrêter le backend: `Ctrl+C` dans la fenêtre de console

## 🆘 Support

Si le problème persiste après avoir suivi ces étapes :

1. Vérifiez les logs dans la console
2. Vérifiez que MongoDB fonctionne: `mongosh`
3. Vérifiez que le port 3001 est libre
4. Vérifiez que Java est installé: `java -version`

