# Script de démarrage rapide pour le backend
$Host.UI.RawUI.WindowTitle = "Backend Location Voitures - Démarrage Rapide"

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  DEMARRAGE RAPIDE - BACKEND LOCATION DE VOITURES" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier MongoDB
Write-Host "[1/3] Vérification de MongoDB..." -ForegroundColor Yellow
$mongoPort = Get-NetTCPConnection -LocalPort 27017 -ErrorAction SilentlyContinue
if ($mongoPort) {
    Write-Host "[OK] MongoDB est démarré" -ForegroundColor Green
} else {
    Write-Host "[ATTENTION] MongoDB ne semble pas être démarré" -ForegroundColor Yellow
    Write-Host ""
    $startMongo = Read-Host "Voulez-vous démarrer MongoDB maintenant? (O/N)"
    if ($startMongo -eq "O" -or $startMongo -eq "o") {
        Write-Host "Démarrage de MongoDB..." -ForegroundColor Yellow
        Start-Process -FilePath "net" -ArgumentList "start", "MongoDB" -Wait -NoNewWindow
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[OK] MongoDB démarré" -ForegroundColor Green
            Start-Sleep -Seconds 2
        } else {
            Write-Host "[ERREUR] Impossible de démarrer MongoDB" -ForegroundColor Red
            Write-Host ""
            Write-Host "Essayez manuellement: net start MongoDB" -ForegroundColor Yellow
            Write-Host "Ou: mongod --dbpath `"C:\data\db`"" -ForegroundColor Yellow
            Write-Host ""
            Read-Host "Appuyez sur Entrée pour quitter"
            exit 1
        }
    } else {
        Write-Host "[ATTENTION] Le backend va essayer de démarrer sans MongoDB" -ForegroundColor Yellow
        Write-Host "Si MongoDB n'est pas disponible, le backend s'arrêtera." -ForegroundColor Yellow
        Write-Host ""
        Start-Sleep -Seconds 3
    }
}
Write-Host ""

# Vérifier le port 3001
Write-Host "[2/3] Vérification du port 3001..." -ForegroundColor Yellow
$port3001 = Get-NetTCPConnection -LocalPort 3001 -ErrorAction SilentlyContinue
if ($port3001) {
    Write-Host "[ERREUR] Le port 3001 est déjà utilisé!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Pour libérer le port:" -ForegroundColor Yellow
    Write-Host "  Get-NetTCPConnection -LocalPort 3001" -ForegroundColor Yellow
    Write-Host "  Stop-Process -Id <PID>" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
} else {
    Write-Host "[OK] Le port 3001 est libre" -ForegroundColor Green
}
Write-Host ""

# Démarrer le backend
Write-Host "[3/3] Démarrage du backend..." -ForegroundColor Yellow
Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  Le backend va démarrer. Ne fermez pas cette fenêtre!" -ForegroundColor Cyan
Write-Host "  Pour arrêter: Appuyez sur Ctrl+C" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "URL de l'API: http://localhost:3001" -ForegroundColor Green
Write-Host "Swagger UI: http://localhost:3001/swagger-ui.html" -ForegroundColor Green
Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

& .\mvnw.cmd spring-boot:run

Write-Host ""
Write-Host "================================================================" -ForegroundColor Red
Write-Host "  L'APPLICATION S'EST ARRÊTÉE" -ForegroundColor Red
Write-Host "================================================================" -ForegroundColor Red
Write-Host ""

Read-Host "Appuyez sur Entrée pour quitter"

