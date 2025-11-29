# Script de démarrage amélioré pour Spring Boot
# Vérifie MongoDB et garde la fenêtre ouverte

$Host.UI.RawUI.WindowTitle = "Backend Location Voitures - Spring Boot"

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  DEMARRAGE DU BACKEND - LOCATION DE VOITURES" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Configuration de Java
Write-Host "[1/4] Configuration de Java..." -ForegroundColor Yellow
$javaExe = (Get-Command java -ErrorAction SilentlyContinue).Source
if ($javaExe) {
    $javaHome = Split-Path (Split-Path $javaExe)
    $env:JAVA_HOME = $javaHome
    Write-Host "[OK] Java trouvé: $env:JAVA_HOME" -ForegroundColor Green
} else {
    $possiblePaths = @(
        "C:\Program Files\Java\jdk-25",
        "C:\Program Files\Java\jdk-21",
        "C:\Program Files\Java\jdk-17",
        "C:\Program Files\Java\jdk-11"
    )
    
    $found = $false
    foreach ($path in $possiblePaths) {
        if (Test-Path "$path\bin\java.exe") {
            $env:JAVA_HOME = $path
            Write-Host "[OK] Java trouvé: $env:JAVA_HOME" -ForegroundColor Green
            $found = $true
            break
        }
    }
    
    if (-not $found) {
        Write-Host "[ERREUR] Java non trouvé!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Veuillez installer Java 17 ou supérieur." -ForegroundColor Yellow
        Write-Host "Ou configurez JAVA_HOME manuellement." -ForegroundColor Yellow
        Write-Host ""
        Read-Host "Appuyez sur Entrée pour quitter"
        exit 1
    }
}

$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
Write-Host ""

# Vérification de MongoDB
Write-Host "[2/4] Vérification de MongoDB..." -ForegroundColor Yellow
$mongoPort = Get-NetTCPConnection -LocalPort 27017 -ErrorAction SilentlyContinue
if ($mongoPort) {
    Write-Host "[OK] MongoDB semble être en cours d'exécution sur le port 27017" -ForegroundColor Green
} else {
    Write-Host "[ATTENTION] MongoDB ne semble pas être démarré sur le port 27017" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Pour démarrer MongoDB:" -ForegroundColor Yellow
    Write-Host "  1. Ouvrez un autre terminal" -ForegroundColor Yellow
    Write-Host "  2. Exécutez: net start MongoDB" -ForegroundColor Yellow
    Write-Host "  3. Ou: mongod --dbpath `"C:\data\db`"" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "L'application va quand même essayer de démarrer..." -ForegroundColor Yellow
    Write-Host "Si elle s'arrête, c'est probablement à cause de MongoDB." -ForegroundColor Yellow
    Write-Host ""
    Start-Sleep -Seconds 3
}
Write-Host ""

# Vérification du port 3001
Write-Host "[3/4] Vérification du port 3001..." -ForegroundColor Yellow
$port3001 = Get-NetTCPConnection -LocalPort 3001 -ErrorAction SilentlyContinue
if ($port3001) {
    Write-Host "[ERREUR] Le port 3001 est déjà utilisé!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Pour libérer le port:" -ForegroundColor Yellow
    Write-Host "  1. Fermez l'application qui utilise le port 3001" -ForegroundColor Yellow
    Write-Host "  2. Ou modifiez le port dans application.properties" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
} else {
    Write-Host "[OK] Le port 3001 est libre" -ForegroundColor Green
}
Write-Host ""

# Démarrage de l'application
Write-Host "[4/4] Démarrage de l'application Spring Boot..." -ForegroundColor Yellow
Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  L'application va démarrer. Ne fermez pas cette fenêtre!" -ForegroundColor Cyan
Write-Host "  Pour arrêter: Appuyez sur Ctrl+C" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "URL de l'API: http://localhost:3001" -ForegroundColor Green
Write-Host "Swagger UI: http://localhost:3001/swagger-ui.html" -ForegroundColor Green
Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Lancer l'application
try {
    & .\mvnw.cmd spring-boot:run
} catch {
    Write-Host ""
    Write-Host "================================================================" -ForegroundColor Red
    Write-Host "  L'APPLICATION S'EST ARRÊTÉE" -ForegroundColor Red
    Write-Host "================================================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Causes possibles:" -ForegroundColor Yellow
    Write-Host "  - MongoDB n'est pas démarré" -ForegroundColor Yellow
    Write-Host "  - Erreur de configuration" -ForegroundColor Yellow
    Write-Host "  - Port déjà utilisé" -ForegroundColor Yellow
    Write-Host "  - Erreur de compilation" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Consultez les messages d'erreur ci-dessus pour plus de détails." -ForegroundColor Yellow
    Write-Host ""
}

Read-Host "Appuyez sur Entrée pour quitter"

