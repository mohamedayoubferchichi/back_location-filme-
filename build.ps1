# Script de compilation du backend
# Ce script resout les problemes lies aux espaces dans le chemin

Write-Host "Compilation du Backend Spring Boot..." -ForegroundColor Yellow
Write-Host ""

$backendPath = $PSScriptRoot

# Verifier si Maven est installe
$mavenInstalled = Get-Command mvn -ErrorAction SilentlyContinue

if ($mavenInstalled) {
    Write-Host "Maven detecte, utilisation de Maven global" -ForegroundColor Green
    mvn clean compile -DskipTests
} else {
    Write-Host "Utilisation du Maven Wrapper" -ForegroundColor Cyan
    
    # Utiliser le wrapper avec guillemets pour gerer les espaces
    $mvnwCmd = Join-Path $backendPath "mvnw.cmd"
    
    if (Test-Path $mvnwCmd) {
        & cmd /c "`"$mvnwCmd`" clean compile -DskipTests"
    } else {
        Write-Host "Maven Wrapper introuvable" -ForegroundColor Red
        Write-Host "Veuillez installer Maven ou reparer le wrapper" -ForegroundColor Red
        exit 1
    }
}

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "Compilation reussie!" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "Erreur de compilation" -ForegroundColor Red
    Write-Host "Verifiez les erreurs ci-dessus" -ForegroundColor Red
}
