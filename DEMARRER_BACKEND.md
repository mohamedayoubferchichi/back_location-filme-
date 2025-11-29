# Guide de Démarrage du Backend

## 🚀 Démarrage Rapide

### Option 1 : Script Amélioré (Recommandé)

**Windows (CMD):**
```cmd
start-backend.bat
```

**Windows (PowerShell):**
```powershell
.\start-backend.ps1
```

Ces scripts :
- ✅ Vérifient que Java est installé
- ✅ Vérifient que MongoDB est démarré
- ✅ Vérifient que le port 3001 est libre
- ✅ Gardent la fenêtre ouverte pour voir les erreurs
- ✅ Affichent des messages clairs en cas de problème

### Option 2 : Scripts Originaux

**Windows:**
```cmd
start.bat
```

**PowerShell:**
```powershell
.\start.ps1
```

### Option 3 : Maven Direct

```bash
.\mvnw.cmd spring-boot:run
```

## ⚠️ Problème : Le Backend S'Arrête Immédiatement

### Causes Possibles :

1. **MongoDB n'est pas démarré** (Cause la plus fréquente)
   - Solution : Démarrer MongoDB avant de lancer le backend
   ```cmd
   net start MongoDB
   ```
   Ou manuellement :
   ```cmd
   mongod --dbpath "C:\data\db"
   ```

2. **Le port 3001 est déjà utilisé**
   - Solution : Fermer l'application qui utilise le port, ou changer le port dans `application.properties`

3. **Erreur de compilation**
   - Solution : Nettoyer et recompiler
   ```cmd
   .\mvnw.cmd clean install
   ```

4. **Java non trouvé**
   - Solution : Installer Java 17+ ou configurer JAVA_HOME

## 🔍 Vérifications Avant de Démarrer

### 1. Vérifier MongoDB

```cmd
mongosh
```

Si MongoDB est démarré, vous verrez :
```
Current Mongosh Log ID: ...
Connecting to: mongodb://127.0.0.1:27017/?directConnection=true&serverSelectionTimeoutMS=2000
```

### 2. Vérifier le Port 3001

**Windows:**
```cmd
netstat -an | findstr ":3001"
```

**PowerShell:**
```powershell
Get-NetTCPConnection -LocalPort 3001
```

Si rien n'apparaît, le port est libre.

### 3. Vérifier Java

```cmd
java -version
```

Doit afficher Java 17 ou supérieur.

## 📝 Logs et Messages

Quand vous utilisez `start-backend.bat` ou `start-backend.ps1`, vous verrez :

- ✅ Messages de succès en vert
- ⚠️ Avertissements en jaune
- ❌ Erreurs en rouge

**Important** : Ne fermez pas la fenêtre de console ! Elle doit rester ouverte pour que le backend fonctionne.

## 🛑 Arrêter le Backend

Pour arrêter le backend :
- Appuyez sur `Ctrl+C` dans la fenêtre de console
- Attendez le message "Application shutdown"

## 🔧 Dépannage

### Le backend démarre puis s'arrête immédiatement

1. **Vérifiez les logs** dans la console pour voir l'erreur exacte
2. **Vérifiez MongoDB** : `net start MongoDB`
3. **Vérifiez le port** : `netstat -an | findstr ":3001"`
4. **Vérifiez Java** : `java -version`

### Erreur : "MongoDB connection failed"

**Solution :**
1. Démarrer MongoDB :
   ```cmd
   net start MongoDB
   ```
2. Vérifier que MongoDB écoute sur le port 27017 :
   ```cmd
   netstat -an | findstr ":27017"
   ```
3. Si MongoDB n'est pas installé comme service, lancez-le manuellement :
   ```cmd
   mongod --dbpath "C:\data\db"
   ```

### Erreur : "Port 3001 already in use"

**Solution :**
1. Trouver le processus qui utilise le port :
   ```cmd
   netstat -ano | findstr ":3001"
   ```
2. Tuer le processus (remplacez PID par le numéro trouvé) :
   ```cmd
   taskkill /PID <PID> /F
   ```
3. Ou changer le port dans `application.properties` :
   ```properties
   server.port=3002
   ```

### Erreur : "JAVA_HOME not found"

**Solution :**
1. Installer Java 17 ou supérieur
2. Ou configurer JAVA_HOME manuellement :
   ```cmd
   setx JAVA_HOME "C:\Program Files\Java\jdk-17"
   ```
3. Redémarrer le terminal

## ✅ Vérifier que le Backend Fonctionne

Une fois démarré, vous devriez voir :
```
Started locationfilmsApplication in X.XXX seconds
```

Testez l'API :
- Ouvrez : http://localhost:3001/api/Films
- Ou : http://localhost:3001/swagger-ui.html

## 📞 Support

Si le problème persiste :
1. Consultez les logs dans la console
2. Vérifiez que tous les prérequis sont installés
3. Vérifiez la configuration dans `application.properties`

