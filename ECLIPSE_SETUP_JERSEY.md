# Configuration Eclipse pour Jersey-RS et MongoDB

## 🎯 Guide de Configuration Complète

### Étape 1 : Prérequis

1. **Eclipse IDE for Enterprise Java and Web Developers 2025-09**
2. **Java 17 JDK** installé
3. **MongoDB** installé et démarré
4. **Maven** (inclus dans Eclipse)

### Étape 2 : Installer MongoDB

1. Téléchargez MongoDB : https://www.mongodb.com/try/download/community
2. Installez MongoDB
3. Démarrez le service :
   ```cmd
   net start MongoDB
   ```
4. Vérifiez que MongoDB fonctionne :
   ```cmd
   mongosh
   ```

### Étape 3 : Importer le Projet dans Eclipse

1. **Ouvrir Eclipse**

2. **Importer le projet Maven** :
   - `File` → `Import...`
   - `Maven` → `Existing Maven Projects`
   - `Browse...` → Sélectionnez le dossier `backend-Films`
   - Vérifiez que `pom.xml` est détecté
   - Cliquez `Finish`

3. **Attendre la résolution des dépendances Maven**
   - Eclipse télécharge automatiquement toutes les dépendances
   - Cela peut prendre quelques minutes

### Étape 4 : Configurer Java 17

1. **Vérifier les JRE installés** :
   - `Window` → `Preferences` → `Java` → `Installed JREs`
   - Vérifiez que **Java 17** est présent et coché
   - Si absent, cliquez `Add...` et ajoutez votre installation Java 17

2. **Configurer le projet** :
   - Clic droit sur le projet → `Properties`
   - `Java Build Path` → `Libraries`
   - Vérifiez que **JavaSE-17** est présent
   - Si absent, `Add Library...` → `JRE System Library` → `JavaSE-17`

3. **Vérifier le compilateur** :
   - `Properties` → `Java Compiler`
   - Vérifiez que **Compiler compliance level** est à **17**

### Étape 5 : Installer Lombok (Optionnel mais Recommandé)

1. **Télécharger Lombok** :
   - Allez sur : https://projectlombok.org/download
   - Téléchargez `lombok.jar`

2. **Installer dans Eclipse** :
   - Double-cliquez sur `lombok.jar`
   - L'installateur détecte automatiquement Eclipse 2025-09
   - Cochez votre installation Eclipse
   - Cliquez `Install / Update`
   - **Redémarrez Eclipse** (obligatoire !)

3. **Vérifier l'installation** :
   - `Help` → `About Eclipse IDE`
   - Cliquez `Installation Details`
   - Onglet `Plug-ins`
   - Cherchez "lombok" dans la liste

### Étape 6 : Mettre à Jour Maven

1. **Mettre à jour le projet** :
   - Clic droit sur le projet → `Maven` → `Update Project...`
   - Cochez **"Force Update of Snapshots/Releases"**
   - Cochez **"Refresh workspace automatically"**
   - Cliquez `OK`

2. **Vérifier les dépendances** :
   - Dans le projet, ouvrez `Maven Dependencies`
   - Vérifiez que toutes les dépendances sont présentes :
     - `jersey-*.jar`
     - `mongodb-driver-*.jar`
     - `grizzly-*.jar`
     - `jackson-*.jar`
     - `lombok-*.jar`

### Étape 7 : Nettoyer et Compiler

1. **Nettoyer le projet** :
   - `Project` → `Clean...`
   - Sélectionnez `backend-Films`
   - Cliquez `Clean`

2. **Compiler le projet** :
   - `Project` → `Build Project`
   - Vérifiez qu'il n'y a pas d'erreurs dans `Problems` view

### Étape 8 : Lancer l'Application

1. **Ouvrir Main.java** :
   - Naviguez vers `src/main/java/com/locationfilms/Main.java`

2. **Lancer l'application** :
   - Clic droit sur `Main.java`
   - `Run As` → `Java Application`
   - L'application démarre dans la console

3. **Vérifier le démarrage** :
   - Vous devriez voir :
     ```
     ================================================
     Application REST démarrée avec Jersey-RS
     URL: http://localhost:3001/
     MongoDB: mongodb://localhost:27017
     Base de données: locationfilms
     ================================================
     Appuyez sur Entrée pour arrêter le serveur...
     ```

4. **Tester l'API** :
   - Ouvrez un navigateur ou Postman
   - Testez : `GET http://localhost:3001/api/Films`
   - Vous devriez recevoir une réponse JSON (probablement vide au début)

### Étape 9 : Configuration MongoDB (Optionnel)

Si MongoDB n'est pas sur `localhost:27017`, modifiez :

1. **Dans le code** :
   - Ouvrez `MongoDBConnection.java`
   - Modifiez `CONNECTION_STRING` :
     ```java
     private static final String CONNECTION_STRING = "mongodb://votre-host:27017";
     ```

2. **Ou via variables système** :
   - Clic droit sur `Main.java` → `Run As` → `Run Configurations...`
   - Onglet `Arguments`
   - Dans `VM arguments`, ajoutez :
     ```
     -Dmongodb.uri=mongodb://votre-host:27017
     -Dmongodb.database=locationfilms
     ```

## 🐛 Résolution des Problèmes

### Problème : Erreurs de compilation

**Solution** :
1. Vérifiez que Java 17 est configuré
2. `Project` → `Clean...` → `Build Project`
3. Vérifiez `Problems` view pour les erreurs spécifiques

### Problème : Dépendances Maven non résolues

**Solution** :
1. Vérifiez votre connexion Internet
2. `Window` → `Preferences` → `Maven` → Décochez `Offline`
3. Clic droit sur le projet → `Maven` → `Update Project` (Force Update)

### Problème : MongoDB non accessible

**Solution** :
1. Vérifiez que MongoDB est démarré :
   ```cmd
   net start MongoDB
   ```
2. Testez la connexion :
   ```cmd
   mongosh
   ```
3. Vérifiez l'URI dans `MongoDBConnection.java`

### Problème : Port 3001 déjà utilisé

**Solution** :
1. Modifiez le port dans `Main.java` :
   ```java
   public static final String BASE_URI = "http://localhost:8080/";
   ```
2. Ou arrêtez l'application qui utilise le port 3001

### Problème : Erreurs Lombok

**Solution** :
1. Vérifiez que Lombok est installé (`Help` → `About Eclipse`)
2. Redémarrez Eclipse
3. `Project` → `Clean...`

## ✅ Checklist de Vérification

- [ ] Eclipse 2025-09 installé
- [ ] Java 17 JDK installé et configuré
- [ ] MongoDB installé et démarré
- [ ] Projet Maven importé dans Eclipse
- [ ] Java 17 configuré comme JRE du projet
- [ ] Maven mis à jour (Force Update)
- [ ] Toutes les dépendances Maven résolues
- [ ] Lombok installé (optionnel)
- [ ] Projet compile sans erreurs
- [ ] Application démarre correctement
- [ ] MongoDB accessible
- [ ] API répond sur `http://localhost:3001`

## 📚 Ressources Utiles

- **Eclipse** : https://www.eclipse.org/downloads/
- **MongoDB** : https://www.mongodb.com/
- **Jersey** : https://eclipse-ee4j.github.io/jersey/
- **Lombok** : https://projectlombok.org/

## 🎉 Vous êtes prêt !

Votre projet est maintenant configuré et prêt à être utilisé dans Eclipse avec Jersey-RS et MongoDB !

