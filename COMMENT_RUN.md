# Comment Démarrer le Projet Spring Boot

## ✅ Corrections Apportées

Le projet a été converti de Jersey/MongoDB vers **Spring Boot** avec JPA/H2 :

1. ✅ **pom.xml** - Converti vers Spring Boot 3.2.0
2. ✅ **Entités** - Converties de MongoDB vers JPA (User, Film, Reservation)
3. ✅ **Services** - Mis à jour pour utiliser Spring Dependency Injection
4. ✅ **Repositories** - Utilisent maintenant Spring Data JPA
5. ✅ **Configuration** - JWT, Security, Swagger configurés pour Spring Boot
6. ✅ **Application principale** - Créée : `locationfilmsApplication.java`

## 🚀 Démarrage Rapide

### Prérequis
- Java 17 ou supérieur installé
- JAVA_HOME configuré dans les variables d'environnement

### Vérifier Java
```powershell
java -version
# Doit afficher version 17 ou supérieure
```

### Option 1 : Utiliser Maven Wrapper (Recommandé)

**Étape 1 : Compiler le projet**
```powershell
.\mvnw.cmd clean install
```

**Étape 2 : Démarrer l'application**
```powershell
.\mvnw.cmd spring-boot:run
```

### Option 2 : Utiliser les scripts fournis

**Windows :**
```cmd
start.bat
```

**PowerShell :**
```powershell
.\start.ps1
```

### Option 3 : Utiliser Maven installé

```bash
mvn clean install
mvn spring-boot:run
```

## 📍 Accès à l'Application

Une fois démarrée, l'application est accessible sur :
- **API** : http://localhost:3001
- **Swagger UI** : http://localhost:3001/swagger-ui.html
- **H2 Console** : http://localhost:3001/h2-console

## 🔐 Compte Admin par Défaut

- **Nom d'utilisateur** : `admin`
- **Mot de passe** : `admin123`

## 🧪 Test Rapide

1. **Tester l'API** :
   ```
   http://localhost:3001/api/test
   ```

2. **Se connecter en tant qu'admin** :
   ```bash
   POST http://localhost:3001/api/auth/admin/login
   Body: {"nom":"admin","password":"admin123"}
   ```

3. **Utiliser le token** pour accéder aux endpoints admin

## ⚠️ Résolution de Problèmes

### Erreur : JAVA_HOME not found
1. Trouvez l'emplacement de Java :
   ```powershell
   where java
   ```

2. Définissez JAVA_HOME :
   ```powershell
   $env:JAVA_HOME = "C:\Program Files\Java\jdk-17"
   ```

3. Ou ajoutez-le dans les variables d'environnement système

### Erreur : Port 3001 déjà utilisé
Modifiez `server.port` dans `src/main/resources/application.properties`

### Erreur : Maven non trouvé
Utilisez le wrapper Maven inclus : `.\mvnw.cmd` au lieu de `mvn`

## 📚 Documentation Complète

Consultez le fichier **README.md** pour plus de détails.

