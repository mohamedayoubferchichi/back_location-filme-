Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   FIX & RUN - Backend Films" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Télécharger Maven si besoin
$mavenVersion = "3.9.5"
$mavenDir = "$env:USERPROFILE\.m2\apache-maven-$mavenVersion"

if (-Not (Test-Path $mavenDir)) {
    Write-Host "[1/4] Téléchargement de Maven $mavenVersion..." -ForegroundColor Yellow
    $mavenZip = "$env:TEMP\apache-maven-$mavenVersion-bin.zip"
    $mavenUrl = "https://archive.apache.org/dist/maven/maven-3/$mavenVersion/binaries/apache-maven-$mavenVersion-bin.zip"
    
    try {
        Invoke-WebRequest -Uri $mavenUrl -OutFile $mavenZip
        Expand-Archive -Path $mavenZip -DestinationPath "$env:USERPROFILE\.m2" -Force
        Remove-Item $mavenZip
        Write-Host "[OK] Maven téléchargé" -ForegroundColor Green
    } catch {
        Write-Host "[ERREUR] Impossible de télécharger Maven: $_" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "[1/4] Maven déjà installé" -ForegroundColor Green
}
Write-Host ""

# 2. Vérifier MongoDB
Write-Host "[2/4] Vérification de MongoDB..." -ForegroundColor Yellow
$mongoRunning = Get-Process mongod -ErrorAction SilentlyContinue
if ($mongoRunning) {
    Write-Host "[OK] MongoDB est démarré" -ForegroundColor Green
} else {
    Write-Host "[ATTENTION] MongoDB ne semble pas être démarré" -ForegroundColor Yellow
    Write-Host "Le backend va essayer de se connecter à localhost:27017" -ForegroundColor Yellow
}
Write-Host ""

# 3. Compiler le projet
Write-Host "[3/4] Compilation du projet..." -ForegroundColor Yellow
$env:M2_HOME = $mavenDir
$env:Path = "$mavenDir\bin;$env:Path"

try {
    & "$mavenDir\bin\mvn.cmd" clean compile -q
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] Projet compilé avec succès" -ForegroundColor Green
    } else {
        Write-Host "[ERREUR] Échec de la compilation" -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host "[ERREUR] Impossible de compiler: $_" -ForegroundColor Red
    exit 1
}
Write-Host ""

# 4. Démarrer le backend
Write-Host "[4/4] Démarrage du backend Spring Boot..." -ForegroundColor Yellow
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "   Backend: http://localhost:3001" -ForegroundColor Green
Write-Host "   Swagger: http://localhost:3001/swagger-ui.html" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Appuyez sur Ctrl+C pour arrêter..." -ForegroundColor Gray
Write-Host ""

& "$mavenDir\bin\mvn.cmd" spring-boot:run
