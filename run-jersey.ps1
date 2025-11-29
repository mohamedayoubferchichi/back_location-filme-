# Script de démarrage pour Jersey REST Application
# Configure automatiquement JAVA_HOME et lance l'application

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Backend Location Voitures - Jersey" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration JAVA_HOME
$env:JAVA_HOME = "C:\Program Files\Java\jdk-25"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

Write-Host "JAVA_HOME = $env:JAVA_HOME" -ForegroundColor Green
Write-Host ""

# Vérifier que MongoDB est démarré (optionnel)
Write-Host "Note: Assurez-vous que MongoDB est démarré sur mongodb://localhost:27017" -ForegroundColor Yellow
Write-Host ""

# Lancer l'application
Write-Host "Démarrage de l'application..." -ForegroundColor Cyan
Write-Host ""

& .\mvnw.cmd exec:java -Dexec.mainClass="com.locationvoitures.Main"

