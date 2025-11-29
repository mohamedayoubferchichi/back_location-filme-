# Configuration Eclipse pour Lombok

## Problème
Eclipse ne reconnaît pas les getters/setters générés par Lombok, causant des erreurs de compilation.

## Solution : Installer Lombok dans Eclipse

### Méthode 1 : Installation automatique (Recommandée)

1. **Télécharger Lombok** :
   - Allez sur : https://projectlombok.org/download
   - Téléchargez `lombok.jar`

2. **Installer Lombok dans Eclipse** :
   ```bash
   # Exécutez lombok.jar
   java -jar lombok.jar
   ```
   - La fenêtre d'installation s'ouvre
   - Sélectionnez votre installation Eclipse
   - Cliquez sur "Install / Update"
   - Redémarrez Eclipse

### Méthode 2 : Installation manuelle

1. **Localiser lombok.jar** :
   - Dans votre projet Maven, cherchez dans : `~/.m2/repository/org/projectlombok/lombok/`
   - Ou téléchargez depuis https://projectlombok.org/download

2. **Configurer Eclipse** :
   - Dans Eclipse, allez dans `Help` → `About Eclipse IDE`
   - Cliquez sur `Installation Details`
   - Onglet `Configuration` → Cherchez `eclipse.home.location`
   - Copiez le chemin (ex: `file:/C:/eclipse/`)
   - Créez un fichier `eclipse.ini` dans le dossier Eclipse avec :
   ```
   -vmargs
   -javaagent:chemin/vers/lombok.jar
   ```

3. **Redémarrer Eclipse**

### Après installation

1. **Nettoyer et reconstruire le projet** :
   - Clic droit sur le projet → `Maven` → `Update Project`
   - Cochez "Force Update of Snapshots/Releases"
   - Cliquez OK

2. **Vérifier que Lombok est installé** :
   - `Help` → `About Eclipse IDE` → `Installation Details`
   - Cherchez "lombok" dans la liste

3. **Activer l'annotation processing** :
   - Clic droit sur le projet → `Properties`
   - `Java Compiler` → `Annotation Processing`
   - Cochez "Enable annotation processing"
   - `Java Compiler` → `Errors/Warnings`
   - Vérifiez que les avertissements Lombok sont en "Warning" ou "Ignore"

### Si les erreurs persistent

1. **Nettoyer le projet** :
   - `Project` → `Clean...` → Sélectionnez votre projet → OK

2. **Actualiser Maven** :
   - Clic droit sur le projet → `Maven` → `Reload Projects`

3. **Vérifier les dépendances** :
   - `Maven Dependencies` doit contenir `lombok-*.jar`

