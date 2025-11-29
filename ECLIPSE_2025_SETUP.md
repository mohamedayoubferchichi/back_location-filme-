# Configuration Eclipse IDE 2025-09 pour le Projet

## ✅ Vérification de la Configuration Actuelle

Votre projet est déjà configuré avec :
- ✅ Fichiers `.project` et `.classpath` présents
- ✅ Dossier `.settings` avec les configurations nécessaires
- ✅ Java 17 configuré
- ✅ Annotation Processing activé (pour Lombok)
- ✅ Maven configuré
- ✅ Encodage UTF-8

## 🚀 Guide d'Importation dans Eclipse 2025-09

### Étape 1 : Prérequis

1. **Eclipse IDE for Enterprise Java and Web Developers - 2025-09** installé
2. **Java 17 JDK** installé et configuré dans Eclipse
3. **Maven** intégré (inclus dans Eclipse Enterprise)

### Étape 2 : Vérifier Java 17 dans Eclipse

1. Ouvrez Eclipse
2. `Window` → `Preferences` → `Java` → `Installed JREs`
3. Vérifiez que **Java 17** est présent et coché
4. Si absent :
   - Cliquez `Add...`
   - Sélectionnez `Standard VM`
   - `Next`
   - `JRE home` : Naviguez vers votre installation Java 17
   - `Finish`
   - Cochez Java 17 comme JRE par défaut

### Étape 3 : Importer le Projet Maven

1. `File` → `Import...`
2. `Maven` → `Existing Maven Projects`
3. `Next`
4. `Browse...` → Sélectionnez le dossier `backend-Films`
5. Vérifiez que `pom.xml` est détecté
6. Cliquez `Finish`

### Étape 4 : Installer Lombok (Important !)

Le projet utilise Lombok pour générer automatiquement les getters/setters.

#### Installation Automatique (Recommandée)

1. **Télécharger Lombok** :
   - Allez sur : https://projectlombok.org/download
   - Téléchargez `lombok.jar`

2. **Installer dans Eclipse** :
   - Double-cliquez sur `lombok.jar`
   - L'installateur détecte automatiquement Eclipse 2025-09
   - Cochez votre installation Eclipse
   - Cliquez `Install / Update`
   - Redémarrez Eclipse (obligatoire !)

3. **Vérifier l'installation** :
   - `Help` → `About Eclipse IDE`
   - Cliquez `Installation Details`
   - Onglet `Plug-ins`
   - Cherchez "lombok" dans la liste
   - Si présent : ✅ Installation réussie !

### Étape 5 : Configurer le Projet

1. **Mettre à jour Maven** :
   - Clic droit sur le projet → `Maven` → `Update Project...`
   - Cochez **"Force Update of Snapshots/Releases"**
   - Cochez **"Refresh workspace automatically"`**
   - Cliquez `OK`

2. **Vérifier Annotation Processing** :
   - Clic droit sur le projet → `Properties`
   - `Java Compiler` → `Annotation Processing`
   - ✅ Vérifiez que **"Enable annotation processing"** est coché
   - ✅ Vérifiez que **"Enable processing in editor"** est coché
   - `Apply and Close`

3. **Nettoyer le projet** :
   - `Project` → `Clean...`
   - Sélectionnez `backend-Films`
   - Cliquez `Clean`

### Étape 6 : Vérifier la Configuration

1. **Vérifier le Build Path** :
   - Clic droit sur le projet → `Properties`
   - `Java Build Path` → `Libraries`
   - Vérifiez :
     - ✅ `JRE System Library [JavaSE-17]`
     - ✅ `Maven Dependencies` (avec toutes les dépendances)
     - ✅ `lombok-*.jar` dans Maven Dependencies

2. **Vérifier les Erreurs** :
   - Ouvrez `Problems` view (`Window` → `Show View` → `Problems`)
   - Les erreurs liées à Lombok devraient disparaître après redémarrage

## 🎯 Lancer l'Application Spring Boot

### Méthode 1 : Run As Java Application

1. Ouvrez `locationfilmsApplication.java`
2. Clic droit → `Run As` → `Java Application`
3. L'application démarre sur `http://localhost:8080`

### Méthode 2 : Run As Spring Boot App

1. Clic droit sur le projet → `Run As` → `Spring Boot App`
2. (Si l'option n'apparaît pas, installez Spring Tools via `Help` → `Eclipse Marketplace`)

### Méthode 3 : Maven Run

1. Clic droit sur le projet → `Run As` → `Maven build...`
2. Goals : `spring-boot:run`
3. Cliquez `Run`

## 🔧 Configuration Recommandée pour Eclipse 2025-09

### Plugins Utiles (Optionnels)

1. **Spring Tools 4** :
   - `Help` → `Eclipse Marketplace`
   - Cherchez "Spring Tools 4"
   - Installez pour un meilleur support Spring Boot

2. **Lombok** (déjà installé si vous avez suivi l'étape 4)

### Paramètres Recommandés

1. **Window** → `Preferences` → `Java` → `Editor` → `Content Assist` :
   - Augmentez `Auto activation delay` à 0ms
   - Activez `Enable auto activation`

2. **Window** → `Preferences` → `General` → `Workspace` :
   - Vérifiez `Text file encoding` : UTF-8
   - `Build automatically` : coché

3. **Window** → `Preferences` → `Maven` :
   - `Download repository index updates on startup` : coché
   - `Offline` : décoché

## 🐛 Résolution des Problèmes Courants

### Problème : Erreurs Lombok persistantes

**Solution** :
1. Vérifiez que Lombok est installé (`Help` → `About Eclipse` → `Installation Details`)
2. Redémarrez Eclipse
3. `Project` → `Clean...` → Sélectionnez le projet
4. Clic droit → `Maven` → `Update Project` (Force Update)

### Problème : Java 17 non reconnu

**Solution** :
1. `Window` → `Preferences` → `Java` → `Installed JREs`
2. Ajoutez Java 17 si absent
3. Clic droit sur le projet → `Properties` → `Java Build Path`
4. Vérifiez que JavaSE-17 est sélectionné

### Problème : Maven ne télécharge pas les dépendances

**Solution** :
1. Vérifiez votre connexion Internet
2. `Window` → `Preferences` → `Maven` → Décochez `Offline`
3. Clic droit sur le projet → `Maven` → `Update Project` (Force Update)
4. Vérifiez `Problems` view pour les erreurs Maven

### Problème : L'application ne démarre pas

**Solution** :
1. Vérifiez que le port 8080 n'est pas utilisé
2. Vérifiez `application.properties` pour la configuration
3. Vérifiez les logs dans la console Eclipse
4. Essayez de compiler avec Maven en ligne de commande :
   ```bash
   cd backend-Films
   mvnw.cmd clean compile
   ```

## ✅ Checklist de Vérification

- [ ] Eclipse 2025-09 installé
- [ ] Java 17 JDK installé et configuré dans Eclipse
- [ ] Projet Maven importé dans Eclipse
- [ ] Lombok installé dans Eclipse
- [ ] Eclipse redémarré après installation Lombok
- [ ] Maven mis à jour (Force Update)
- [ ] Annotation Processing activé
- [ ] Projet nettoyé (Clean)
- [ ] Aucune erreur dans Problems view
- [ ] Application démarre correctement

## 📚 Ressources

- **Eclipse 2025-09** : https://www.eclipse.org/downloads/
- **Lombok** : https://projectlombok.org/
- **Spring Boot** : https://spring.io/projects/spring-boot
- **Maven** : https://maven.apache.org/

## 🎉 Vous êtes prêt !

Votre projet est maintenant configuré pour Eclipse IDE 2025-09. Vous pouvez commencer à développer !

