# Installation et Configuration de Java pour Spring Boot

## Problème

Vous rencontrez l'erreur :
```
Error: JAVA_HOME not found in your environment.
```

## Solution Rapide

### Option 1 : Utiliser le script automatique (Recommandé)

**Windows (Batch)** :
```cmd
setup-java.bat
```

**Windows (PowerShell)** :
```powershell
.\setup-java.ps1
```

Ces scripts vont :
1. Détecter automatiquement votre installation Java
2. Configurer JAVA_HOME pour la session
3. Tester la compilation

### Option 2 : Configuration manuelle

#### Étape 1 : Installer Java 17 (si pas installé)

**Option A - Via Chocolatey (le plus simple)** :
```powershell
# Installer Chocolatey si pas déjà installé
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# Installer OpenJDK 17
choco install openjdk17
```

**Option B - Téléchargement manuel** :
1. Aller sur : https://adoptium.net/temurin/releases/
2. Télécharger **JDK 17** ou supérieur pour Windows x64
3. Installer dans `C:\Program Files\Java\jdk-17` (par exemple)

**Option C - JDK Portable** :
1. Télécharger OpenJDK 17 portable
2. Extraire dans `C:\Java\jdk-17`

#### Étape 2 : Configurer JAVA_HOME

**Méthode 1 - Configuration permanente (Recommandée)** :

1. Appuyer sur `Win + R`
2. Taper `sysdm.cpl` et appuyer sur Entrée
3. Aller dans l'onglet **Avancé**
4. Cliquer sur **Variables d'environnement**
5. Dans **Variables système**, cliquer sur **Nouveau**
6. Nom de la variable : `JAVA_HOME`
7. Valeur : `C:\Program Files\Java\jdk-17` (remplacer par votre chemin)
8. Cliquer sur **OK**
9. Dans la liste des variables système, trouver **Path** et cliquer sur **Modifier**
10. Cliquer sur **Nouveau** et ajouter : `%JAVA_HOME%\bin`
11. Cliquer sur **OK** partout
12. **Redémarrer le terminal** (important !)

**Méthode 2 - Configuration temporaire (Session actuelle)** :

**Windows (CMD)** :
```cmd
set JAVA_HOME=C:\Program Files\Java\jdk-17
set PATH=%JAVA_HOME%\bin;%PATH%
```

**Windows (PowerShell)** :
```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-17"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
```

#### Étape 3 : Vérifier l'installation

```cmd
java -version
```

Vous devriez voir quelque chose comme :
```
openjdk version "17.0.x" ...
```

#### Étape 4 : Tester Spring Boot

```cmd
cd backend-Films
mvnw.cmd clean compile
mvnw.cmd spring-boot:run
```

## Vérification rapide

### Vérifier si Java est installé

**Windows (CMD)** :
```cmd
where java
```

**Windows (PowerShell)** :
```powershell
Get-Command java -ErrorAction SilentlyContinue
```

### Trouver le chemin d'installation Java

Si Java est dans le PATH :
```powershell
(Get-Command java).Source
```

Chercher dans les emplacements standards :
```powershell
Get-ChildItem "C:\Program Files\Java" -ErrorAction SilentlyContinue
Get-ChildItem "C:\Program Files (x86)\Java" -ErrorAction SilentlyContinue
```

## Emplacements courants de Java

- `C:\Program Files\Java\jdk-17`
- `C:\Program Files\Java\jdk-21`
- `C:\Program Files (x86)\Java\jdk-17`
- `C:\Java\jdk-17`

## Problèmes courants

### "Java n'est pas reconnu comme commande"
- Java n'est pas dans le PATH
- Ajoutez `%JAVA_HOME%\bin` au PATH (voir Méthode 1 ci-dessus)

### "JAVA_HOME point vers JRE au lieu de JDK"
- JAVA_HOME doit pointer vers le JDK (dossier contenant `bin`, `lib`, etc.)
- Ne pas pointer vers le JRE

### "Permission denied"
- Exécutez le terminal en tant qu'administrateur si nécessaire
- Vérifiez les permissions du dossier Java

## Après configuration

Une fois JAVA_HOME configuré, vous pouvez démarrer Spring Boot :

```cmd
cd backend-Films
mvnw.cmd spring-boot:run
```

L'application sera disponible sur : http://localhost:3001

## Support

Si vous rencontrez toujours des problèmes :
1. Vérifiez que Java 17+ est installé : `java -version`
2. Vérifiez JAVA_HOME : `echo %JAVA_HOME%` (CMD) ou `$env:JAVA_HOME` (PowerShell)
3. Vérifiez le PATH : `echo %PATH%` (CMD) ou `$env:PATH` (PowerShell)

