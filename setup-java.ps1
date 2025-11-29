Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Configuration JAVA_HOME pour Spring Boot" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Fonction pour vérifier Java
function Test-JavaInstallation {
    try {
        $javaVersion = java -version 2>&1 | Select-Object -First 1
        Write-Host "[1/4] ✓ Java trouvé dans le PATH" -ForegroundColor Green
        java -version
        return $true
    } catch {
        Write-Host "[1/4] ✗ Java non trouvé dans le PATH" -ForegroundColor Red
        return $false
    }
}

# Fonction pour trouver Java dans les emplacements standards
function Find-JavaPath {
    Write-Host ""
    Write-Host "[2/4] Recherche de Java dans les emplacements standards..." -ForegroundColor Yellow
    
    $possiblePaths = @(
        "C:\Program Files\Java",
        "C:\Program Files (x86)\Java",
        "C:\Java",
        "$env:ProgramFiles\Java",
        "$env:ProgramFiles(x86)\Java"
    )
    
    $foundPaths = @()
    
    foreach ($path in $possiblePaths) {
        if (Test-Path $path) {
            $javaDirs = Get-ChildItem $path -Directory -ErrorAction SilentlyContinue | Where-Object {
                $_.Name -match "jdk-?\d+" -or $_.Name -match "java-?\d+" -or $_.Name -match "jdk" -or $_.Name -match "jre"
            }
            
            if ($javaDirs) {
                Write-Host "✓ Java trouvé dans: $path" -ForegroundColor Green
                foreach ($dir in $javaDirs) {
                    $fullPath = Join-Path $path $dir.Name
                    if (Test-Path "$fullPath\bin\java.exe") {
                        $foundPaths += $fullPath
                        Write-Host "  - $fullPath" -ForegroundColor Cyan
                    }
                }
            }
        }
    }
    
    return $foundPaths
}

# Vérifier Java dans PATH
$javaInPath = Test-JavaInstallation

if ($javaInPath) {
    # Trouver JAVA_HOME depuis le PATH
    try {
        $javaExe = (Get-Command java).Source
        $javaHome = Split-Path (Split-Path $javaExe)
        Write-Host ""
        Write-Host "[3/4] JAVA_HOME trouvé: $javaHome" -ForegroundColor Green
        $JAVA_HOME = $javaHome
    } catch {
        Write-Host "[3/4] Impossible de déterminer JAVA_HOME automatiquement" -ForegroundColor Yellow
        $foundPaths = Find-JavaPath
        
        if ($foundPaths.Count -gt 0) {
            if ($foundPaths.Count -eq 1) {
                $JAVA_HOME = $foundPaths[0]
                Write-Host "Utilisation de: $JAVA_HOME" -ForegroundColor Green
            } else {
                Write-Host ""
                Write-Host "Plusieurs installations Java trouvées:" -ForegroundColor Yellow
                for ($i = 0; $i -lt $foundPaths.Count; $i++) {
                    Write-Host "  [$i] $($foundPaths[$i])" -ForegroundColor Cyan
                }
                $choice = Read-Host "Sélectionnez un numéro"
                if ($choice -match '^\d+$' -and $choice -lt $foundPaths.Count) {
                    $JAVA_HOME = $foundPaths[$choice]
                } else {
                    Write-Host "Choix invalide" -ForegroundColor Red
                    exit 1
                }
            }
        } else {
            $manualPath = Read-Host "Entrez le chemin complet vers votre JDK (ex: C:\Program Files\Java\jdk-17)"
            if (Test-Path "$manualPath\bin\java.exe") {
                $JAVA_HOME = $manualPath
            } else {
                Write-Host "✗ Chemin invalide" -ForegroundColor Red
                exit 1
            }
        }
    }
} else {
    # Chercher Java dans les emplacements standards
    $foundPaths = Find-JavaPath
    
    if ($foundPaths.Count -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Red
        Write-Host "  JAVA NON TROUVÉ" -ForegroundColor Red
        Write-Host "========================================" -ForegroundColor Red
        Write-Host ""
        Write-Host "Option 1 - Installer via Chocolatey (recommandé):" -ForegroundColor Yellow
        Write-Host "  choco install openjdk17" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Option 2 - Télécharger manuellement:" -ForegroundColor Yellow
        Write-Host "  1. Allez sur: https://adoptium.net/temurin/releases/" -ForegroundColor Cyan
        Write-Host "  2. Téléchargez JDK 17 ou supérieur (Windows x64)" -ForegroundColor Cyan
        Write-Host "  3. Installez-le" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Option 3 - JDK portable:" -ForegroundColor Yellow
        Write-Host "  1. Téléchargez OpenJDK 17 portable" -ForegroundColor Cyan
        Write-Host "  2. Extrayez-le dans un dossier (ex: C:\Java\jdk-17)" -ForegroundColor Cyan
        Write-Host ""
        Read-Host "Appuyez sur Entrée pour quitter"
        exit 1
    } elseif ($foundPaths.Count -eq 1) {
        $JAVA_HOME = $foundPaths[0]
    } else {
        Write-Host ""
        Write-Host "Plusieurs installations Java trouvées:" -ForegroundColor Yellow
        for ($i = 0; $i -lt $foundPaths.Count; $i++) {
            Write-Host "  [$i] $($foundPaths[$i])" -ForegroundColor Cyan
        }
        $choice = Read-Host "Sélectionnez un numéro"
        if ($choice -match '^\d+$' -and $choice -lt $foundPaths.Count) {
            $JAVA_HOME = $foundPaths[$choice]
        } else {
            Write-Host "Choix invalide" -ForegroundColor Red
            exit 1
        }
    }
}

# Configurer JAVA_HOME
Write-Host ""
Write-Host "[4/4] Configuration de JAVA_HOME..." -ForegroundColor Yellow
$env:JAVA_HOME = $JAVA_HOME
Write-Host "JAVA_HOME = $env:JAVA_HOME" -ForegroundColor Green

# Test
Write-Host ""
Write-Host "Test de compilation..." -ForegroundColor Yellow
& ".\mvnw.cmd" clean compile -q

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✓ Configuration réussie !" -ForegroundColor Green
    Write-Host ""
    Write-Host "Pour cette session PowerShell, utilisez:" -ForegroundColor Cyan
    Write-Host '  $env:JAVA_HOME = "' + $JAVA_HOME + '"' -ForegroundColor Yellow
    Write-Host "  .\mvnw.cmd spring-boot:run" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Pour une configuration permanente:" -ForegroundColor Cyan
    Write-Host "  1. Ouvrez Variables d'environnement (sysdm.cpl)" -ForegroundColor Yellow
    Write-Host "  2. Ajoutez la variable système:" -ForegroundColor Yellow
    Write-Host "     Variable: JAVA_HOME" -ForegroundColor White
    Write-Host "     Valeur: $JAVA_HOME" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "✗ Erreur lors de la compilation" -ForegroundColor Red
    Write-Host "Vérifiez que le chemin Java est correct" -ForegroundColor Yellow
    Write-Host ""
}

Read-Host "Appuyez sur Entrée pour quitter"

