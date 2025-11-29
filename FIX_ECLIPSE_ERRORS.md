# Guide de Résolution des Erreurs Eclipse

## 🔴 Problème Principal

Eclipse ne reconnaît pas les getters/setters générés par Lombok, causant des erreurs comme :
- `The method getNom() is undefined for the type User`
- `The method setEmail() is undefined for the type User`
- etc.

## ✅ Solution : Installer Lombok dans Eclipse

### Étape 1 : Télécharger Lombok

1. Allez sur : **https://projectlombok.org/download**
2. Téléchargez `lombok.jar` (environ 2-3 MB)

### Étape 2 : Installer Lombok dans Eclipse

**Méthode A - Installation Automatique (Recommandée)** :

1. **Double-cliquez sur `lombok.jar`** que vous avez téléchargé
   - Ou exécutez : `java -jar lombok.jar`
2. Une fenêtre s'ouvre avec la liste des installations Eclipse détectées
3. **Cochez votre installation Eclipse**
4. Cliquez sur **"Install / Update"**
5. **Redémarrez Eclipse** (important !)

**Méthode B - Installation Manuelle** :

1. Trouvez votre fichier `eclipse.ini` (dans le dossier d'installation d'Eclipse)
2. Ajoutez ces lignes AVANT `-vmargs` :
   ```
   -javaagent:chemin/absolu/vers/lombok.jar
   -vmargs
   ```
   Exemple :
   ```
   -javaagent:C:/Users/votre-nom/lombok.jar
   -vmargs
   ```
3. **Redémarrez Eclipse**

### Étape 3 : Vérifier l'Installation

1. Dans Eclipse : `Help` → `About Eclipse IDE`
2. Cliquez sur **"Installation Details"**
3. Onglet **"Plug-ins"**
4. Cherchez **"lombok"** dans la liste
5. Si présent : ✅ Lombok est installé !

### Étape 4 : Configurer le Projet dans Eclipse

1. **Importer le projet Maven** :
   - `File` → `Import` → `Maven` → `Existing Maven Projects`
   - Sélectionnez le dossier `backend-Films`
   - Cliquez `Finish`

2. **Mettre à jour Maven** :
   - Clic droit sur le projet → `Maven` → `Update Project...`
   - Cochez **"Force Update of Snapshots/Releases"**
   - Cliquez `OK`

3. **Activer l'annotation processing** :
   - Clic droit sur le projet → `Properties`
   - `Java Compiler` → `Annotation Processing`
   - ✅ Cochez **"Enable annotation processing"**
   - ✅ Cochez **"Enable processing in editor"**
   - `Apply and Close`

4. **Vérifier le JDK** :
   - `Properties` → `Java Build Path` → `Libraries`
   - Vérifiez que **JavaSE-17** est présent
   - Si non, ajoutez-le : `Add Library` → `JRE System Library` → `JavaSE-17`

5. **Nettoyer le projet** :
   - `Project` → `Clean...`
   - Sélectionnez votre projet
   - Cliquez `Clean`

### Étape 5 : Vérifier les Erreurs

Après redémarrage d'Eclipse et nettoyage :
- Les erreurs de getters/setters devraient disparaître
- Si des erreurs persistent, voir la section "Résolution des Erreurs Résiduelles"

## 🔧 Résolution des Erreurs Résiduelles

### Erreur : "CustomUserDetailsService cannot be resolved"

**Solution** :
1. Vérifiez que tous les fichiers sont dans le bon package
2. Vérifiez les imports :
   ```java
   import com.locationfilms.service.CustomUserDetailsService;
   ```
3. Nettoyez et reconstruisez le projet

### Erreur : "Failed to execute mojo"

**Solution** :
1. Mettez à jour Maven : Clic droit → `Maven` → `Update Project`
2. Vérifiez que Java 17 est configuré dans les préférences Eclipse :
   - `Window` → `Preferences` → `Java` → `Installed JREs`
   - Ajoutez Java 17 si nécessaire

### Erreur : Lombok toujours non reconnu

**Solution Alternative - Désactiver la validation Eclipse** :

1. `Window` → `Preferences` → `Java` → `Compiler` → `Errors/Warnings`
2. Cherchez `Unresolved types/methods`
3. Changez de `Error` à `Warning` ou `Ignore`
4. `Apply and Close`

**Note** : Le code compilera quand même correctement avec Maven !

## 📋 Checklist de Vérification

- [ ] Lombok.jar téléchargé
- [ ] Lombok installé dans Eclipse (via installer ou manuellement)
- [ ] Eclipse redémarré
- [ ] Projet Maven importé dans Eclipse
- [ ] Maven mis à jour (Force Update)
- [ ] Annotation processing activé
- [ ] Java 17 configuré comme JDK
- [ ] Projet nettoyé (Clean)
- [ ] Erreurs vérifiées (devraient être résolues)

## 🚀 Vérification Finale

1. **Vérifier la compilation Maven** :
   ```bash
   cd backend-Films
   mvnw.cmd clean compile
   ```
   Si ça compile avec Maven, le code est correct !

2. **Dans Eclipse** :
   - Clic droit sur le projet → `Run As` → `Maven build...`
   - Goal : `clean compile`
   - Cliquez `Run`
   - Si succès : ✅ Le projet est correctement configuré !

3. **Lancer Spring Boot depuis Eclipse** :
   - Clic droit sur `locationfilmsApplication.java`
   - `Run As` → `Java Application`
   - L'application devrait démarrer !

## 📞 Si les Erreurs Persistent

1. **Vérifier la version d'Eclipse** :
   - Lombok nécessite Eclipse 2020.06 ou supérieur
   - `Help` → `About Eclipse IDE` pour vérifier

2. **Réinstaller Lombok** :
   - Téléchargez la dernière version de Lombok
   - Réinstallez selon les étapes ci-dessus

3. **Utiliser Maven en ligne de commande** :
   - Si Eclipse pose problème, utilisez Maven directement
   - `mvnw.cmd clean install` devrait fonctionner

4. **Créer un nouveau workspace Eclipse** :
   - Parfois, un workspace corrompu cause des problèmes
   - Créez un nouveau workspace et importez le projet

## 💡 Astuce

**Si vous voulez éviter les problèmes avec Lombok dans Eclipse** :
- Utilisez **IntelliJ IDEA** qui supporte Lombok nativement
- Ou utilisez **VS Code** avec l'extension Java

Mais avec la configuration ci-dessus, Eclipse devrait fonctionner correctement !

