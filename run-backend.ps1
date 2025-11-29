# Script de démarrage pour le backend avec installation automatique de Maven si nécessaire
$Host.UI.RawUI.WindowTitle = "Backend Location Films - Démarrage"

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  DEMARRAGE - BACKEND LOCATION DE FILMS" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Maven est installé
Write-Host "[1/4] Verification de Maven..." -ForegroundColor Yellow
$mavenExists = Get-Command mvn -ErrorAction SilentlyContinue

if (-not $mavenExists) {
    Write-Host "[INFO] Maven n'est pas installe globalement." -ForegroundColor Yellow
    
    # Vérifier si on a une version locale de Maven
    $localMaven = ".\apache-maven\bin\mvn.cmd"
    if (Test-Path $localMaven) {
        Write-Host "[OK] Maven local trouve" -ForegroundColor Green
        $mavenCmd = $localMaven
    } else {
        Write-Host "[INFO] Telechargement de Maven (portable)..." -ForegroundColor Yellow
        $mavenVersion = "3.9.5"
        # Essayer plusieurs miroirs
        $mavenUrls = @(
            "https://archive.apache.org/dist/maven/maven-3/$mavenVersion/binaries/apache-maven-$mavenVersion-bin.zip",
            "https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/$mavenVersion/apache-maven-$mavenVersion-bin.zip"
        )
        $mavenZip = "maven.zip"
        $downloadSuccess = $false
        
        foreach ($mavenUrl in $mavenUrls) {
            try {
                Write-Host "Tentative de telechargement depuis: $mavenUrl" -ForegroundColor Gray
                [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
                $progressPreference = 'silentlyContinue'
                Invoke-WebRequest -Uri $mavenUrl -OutFile $mavenZip -UseBasicParsing -TimeoutSec 60
                $downloadSuccess = $true
                break
            } catch {
                Write-Host "Echec avec ce miroir, tentative suivante..." -ForegroundColor Yellow
            }
        }
        
        if ($downloadSuccess) {
            try {
                # Extraire
                Write-Host "Extraction de Maven..." -ForegroundColor Yellow
                Expand-Archive -Path $mavenZip -DestinationPath "." -Force
                Rename-Item -Path "apache-maven-$mavenVersion" -NewName "apache-maven" -Force
                Remove-Item $mavenZip
                
                Write-Host "[OK] Maven installe localement!" -ForegroundColor Green
                $mavenCmd = ".\apache-maven\bin\mvn.cmd"
            } catch {
                Write-Host "[ERREUR] Impossible d'extraire Maven: $_" -ForegroundColor Red
                Write-Host ""
                Read-Host "Appuyez sur Entree pour quitter"
                exit 1
            }
        } else {
            Write-Host "[ERREUR] Impossible de telecharger Maven depuis tous les miroirs" -ForegroundColor Red
            Write-Host ""
            Write-Host "Solution alternative: Installez Maven manuellement" -ForegroundColor Yellow
            Write-Host "1. Visitez: https://maven.apache.org/download.cgi" -ForegroundColor Yellow
            Write-Host "2. Telechargez et installez Maven" -ForegroundColor Yellow
            Write-Host "3. Relancez ce script" -ForegroundColor Yellow
            Write-Host ""
            Read-Host "Appuyez sur Entree pour quitter"
            exit 1
        }
    }
} else {
    Write-Host "[OK] Maven est installe" -ForegroundColor Green
    $mavenCmd = "mvn"
}
Write-Host ""

# Vérifier MongoDB
Write-Host "[2/4] Verification de MongoDB..." -ForegroundColor Yellow
$mongoPort = Get-NetTCPConnection -LocalPort 27017 -ErrorAction SilentlyContinue
if ($mongoPort) {
    Write-Host "[OK] MongoDB est demarre" -ForegroundColor Green
} else {
    Write-Host "[ATTENTION] MongoDB ne semble pas etre demarre" -ForegroundColor Yellow
    Write-Host ""
    $startMongo = Read-Host "Voulez-vous demarrer MongoDB maintenant? (O/N)"
    if ($startMongo -eq "O" -or $startMongo -eq "o") {
        Write-Host "Demarrage de MongoDB..." -ForegroundColor Yellow
        Start-Process -FilePath "net" -ArgumentList "start", "MongoDB" -Verb RunAs -Wait -NoNewWindow
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[OK] MongoDB demarre" -ForegroundColor Green
            Start-Sleep -Seconds 2
        } else {
            Write-Host "[ERREUR] Impossible de demarrer MongoDB" -ForegroundColor Red
            Write-Host ""
            Write-Host "Essayez manuellement: net start MongoDB" -ForegroundColor Yellow
            Write-Host "Ou: mongod --dbpath C:\\data\\db" -ForegroundColor Yellow
            Write-Host ""
            Read-Host "Appuyez sur Entree pour quitter"
            exit 1
        }
    } else {
        Write-Host "[ATTENTION] Le backend va essayer de demarrer sans MongoDB" -ForegroundColor Yellow
        Write-Host "Si MongoDB n'est pas disponible, le backend s'arretera." -ForegroundColor Yellow
        Write-Host ""
        Start-Sleep -Seconds 3
    }
}
Write-Host ""

# Vérifier le port 3001
Write-Host "[3/4] Verification du port 3001..." -ForegroundColor Yellow
$port3001 = Get-NetTCPConnection -LocalPort 3001 -ErrorAction SilentlyContinue
if ($port3001) {
    Write-Host "[ERREUR] Le port 3001  est deja utilise!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Pour liberer le port:" -ForegroundColor Yellow
    Write-Host "  Get-NetTCPConnection -LocalPort 3001" -ForegroundColor Yellow
    Write-Host "  Stop-Process -Id <PID>" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Appuyez sur Entree pour quitter"
    exit 1
} else {
    Write-Host "[OK] Le port 3001 est libre" -ForegroundColor Green
}
Write-Host ""

# Démarrer le backend
Write-Host "[4/4] Demarrage du backend..." -ForegroundColor Yellow
Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  Le backend va demarrer. Ne fermez pas cette fenetre!" -ForegroundColor Cyan
Write-Host "  Pour arreter: Appuyez sur Ctrl+C" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "URL de l'API: http://localhost:3001" -ForegroundColor Green
Write-Host "Swagger UI: http://localhost:3001/swagger-ui.html" -ForegroundColor Green
Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Lancer Maven
if ($mavenCmd -eq "mvn") {
    & mvn spring-boot:run
} else {
    & $mavenCmd spring-boot:run
}

Write-Host ""
Write-Host "================================================================" -ForegroundColor Red
Write-Host "  L'APPLICATION S'EST ARRETEE" -ForegroundColor Red
Write-Host "================================================================" -ForegroundColor Red
Write-Host ""

Read-Host "Appuyez sur Entree pour quitter"
