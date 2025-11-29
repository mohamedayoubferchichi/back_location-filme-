# Script pour installer Maven
$Host.UI.RawUI.WindowTitle = "Installation de Maven"

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  INSTALLATION DE MAVEN" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Maven est déjà installé
$mavenExists = Get-Command mvn -ErrorAction SilentlyContinue
if ($mavenExists) {
    Write-Host "[OK] Maven est déjà installé!" -ForegroundColor Green
    mvn --version
    exit 0
}

Write-Host "[INFO] Installation de Maven via Chocolatey..." -ForegroundColor Yellow
Write-Host ""

# Vérifier si Chocolatey est installé
$chocoExists = Get-Command choco -ErrorAction SilentlyContinue
if (-not $chocoExists) {
    Write-Host "[INFO] Chocolatey n'est pas installé. Installation en cours..." -ForegroundColor Yellow
    Write-Host ""
    
    # Installer Chocolatey
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    try {
        Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
        Write-Host "[OK] Chocolatey installé avec succès!" -ForegroundColor Green
        Write-Host ""
    } catch {
        Write-Host "[ERREUR] Impossible d'installer Chocolatey: $_" -ForegroundColor Red
        Write-Host ""
        Write-Host "Installation manuelle de Maven:" -ForegroundColor Yellow
        Write-Host "1. Téléchargez Maven depuis: https://maven.apache.org/download.cgi" -ForegroundColor Yellow
        Write-Host "2. Extrayez l'archive dans C:\Program Files\Apache\maven" -ForegroundColor Yellow
        Write-Host "3. Ajoutez C:\Program Files\Apache\maven\bin au PATH" -ForegroundColor Yellow
        Write-Host ""
        Read-Host "Appuyez sur Entrée pour quitter"
        exit 1
    }
}

Write-Host "[INFO] Installation de Maven..." -ForegroundColor Yellow
Write-Host ""

try {
    choco install maven -y
    Write-Host ""
    Write-Host "[OK] Maven installé avec succès!" -ForegroundColor Green
    Write-Host ""
    
    # Rafraîchir l'environnement
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
    
    # Vérifier l'installation
    mvn --version
    
    Write-Host ""
    Write-Host "================================================================" -ForegroundColor Green
    Write-Host "  INSTALLATION TERMINÉE!" -ForegroundColor Green
    Write-Host "================================================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Vous pouvez maintenant utiliser 'mvn' au lieu de '.\mvnw.cmd'" -ForegroundColor Cyan
    Write-Host ""
    
} catch {
    Write-Host "[ERREUR] Impossible d'installer Maven: $_" -ForegroundColor Red
    Write-Host ""
    exit 1
}

Read-Host "Appuyez sur Entrée pour continuer"
