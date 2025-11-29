Write-Host "Compilation du projet..." -ForegroundColor Yellow

# Utiliser javac directement pour compiler
$srcDir = "src\main\java"
$targetDir = "target\classes"

# Créer le répertoire target si nécessaire
if (-Not (Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}

# Trouver tous les fichiers Java
$javaFiles = Get-ChildItem -Path $srcDir -Filter *.java -Recurse

# Compiler
Write-Host "Fichiers Java trouvés: $($javaFiles.Count)" -ForegroundColor Cyan

foreach ($file in $javaFiles) {
    Write-Host "- $($file.FullName)" -ForegroundColor Gray
}

Write-Host ""
Write-Host "Utilisation de Maven..." -ForegroundColor Yellow

# Utiliser Maven local s'il existe
$mavenDir = "$env:USERPROFILE\.m2\apache-maven-3.9.5"
if (Test-Path "$mavenDir\bin\mvn.cmd") {
    $env:M2_HOME = $mavenDir
    $env:Path = "$mavenDir\bin;$env:Path"
    & "$mavenDir\bin\mvn.cmd" clean compile 2>&1 | Tee-Object -Variable output
} else {
    Write-Host "Maven non trouvé, impossible de compiler" -ForegroundColor Red
}

Write-Host ""
Read-Host "Appuyez sur Entrée pour continuer"
