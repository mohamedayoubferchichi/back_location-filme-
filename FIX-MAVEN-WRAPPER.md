# Fix pour le Problème Maven Wrapper

## Problème Rencontré

```
Exception in thread "main" java.lang.RuntimeException: Could not load wrapper properties
```

Ce une erreur indique que le Maven Wrapper (mvnw.cmd) ne peut pas lire correctement le fichier `maven-wrapper.properties`.

## Solutions

### Solution 1: Utiliser le script `run-backend.ps1` (RECOMMANDÉ)

Le script `run-backend.ps1` a été mis à jour pour:
1. Vérifier si Maven est installé
2. Si Maven n'est pas installé, télécharger automatiquement une version portable
3. Utiliser Maven pour lancer le backend

**Pour l'utiliser:**
```powershell
.\run-backend.ps1
```

### Solution 2: Installer Maven manuellement

1. Téléchargez Maven depuis: https://maven.apache.org/download.cgi
2. Extrayez l'archive dans `C:\Program Files\Apache\maven`
3. Ajoutez `C:\Program Files\Apache\maven\bin` à votre variable PATH
4. Redémarrez votre terminal
5. Lancez le backend avec:
```powershell
mvn spring-boot:run
```

### Solution 3: Réparer le Maven Wrapper (Avancé)

Si vous voulez vraiment utiliser le Maven Wrapper, vous devez le régénérer:

1. Installez Maven d'abord (voir Solution 2)
2. Dans le dossier du projet, exécutez:
```powershell
mvn wrapper:wrapper
```
3. Ensuite vous pourrez utiliser:
```powershell
.\mvnw.cmd spring-boot:run
```

## Fichiers Modifiés

- `.mvn/wrapper/maven-wrapper.properties` - Recréé avec le bon encodage
- `run-backend.ps1` - Mis à jour pour télécharger Maven automatiquement
- `LocationFilmsApplication.java` - Nom de classe corrigé (LocationFilmsApplication au lieu de locationfilmsApplication)

## Commandes Utiles

### Démarrer MongoDB
```powershell
net start MongoDB
```

### Vérifier les ports en écoute
```powershell
Get-NetTCPConnection -LocalPort 3001
Get-NetTCPConnection -LocalPort 27017
```

### Vérifier Java
```powershell
java -version
$env:JAVA_HOME
```

### Vérifier Maven
```powershell
mvn --version
```
