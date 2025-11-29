# Script de demarrage du backend
# Ce script demarre le serveur Spring Boot

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Demarrage du Backend Spring Boot" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$backendPath = $PSScriptRoot

# Verifier si MongoDB est en cours d'execution
Write-Host "Verification de MongoDB..." -ForegroundColor Yellow
$mongoProcess = Get-Process mongod -ErrorAction SilentlyContinue
if ($null -eq $mongoProcess) {
    Write-Host "MongoDB ne semble pas etre en cours d'execution" -ForegroundColor Red
    Write-Host "Le backend demarrera mais certaines fonctionnalites" -ForegroundColor Yellow
    Write-Host "ne seront pas disponibles sans MongoDB" -ForegroundColor Yellow
    Write-Host ""
} else {
    Write-Host "MongoDB est en cours d'execution" -ForegroundColor Green
    Write-Host ""
}

# Verifier si Maven est installe
$mavenInstalled = Get-Command mvn -ErrorAction SilentlyContinue

Write-Host "Demarrage du serveur..." -ForegroundColor Yellow
Write-Host "Port: 8080" -ForegroundColor Gray
Write-Host "Base de donnees: MongoDB (localhost:27017)" -ForegroundColor Gray
Write-Host ""

if ($mavenInstalled) {
    Write-Host "Utilisation de Maven global" -ForegroundColor Green
    Write-Host ""
    mvn spring-boot:run
} else {
    Write-Host "Utilisation du Maven Wrapper" -ForegroundColor Cyan
    Write-Host ""
    
    $mvnwCmd = Join-Path $backendPath "mvnw.cmd"
    
    if (Test-Path $mvnwCmd) {
        & cmd /c "`"$mvnwCmd`" spring-boot:run"
    } else {
        Write-Host "Maven Wrapper introuvable" -ForegroundColor Red
        Write-Host ""
        Write-Host "Solutions possibles:" -ForegroundColor Yellow
        Write-Host "1. Installer Maven globalement" -ForegroundColor White
        Write-Host "2. Reparer le Maven Wrapper" -ForegroundColor White
        Write-Host "3. Utiliser un IDE comme IntelliJ IDEA ou Eclipse" -ForegroundColor White
        exit 1
    }
}
