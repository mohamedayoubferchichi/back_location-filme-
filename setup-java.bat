@echo off
echo ========================================
echo   Configuration JAVA_HOME pour Spring Boot
echo ========================================
echo.

REM Vérifier si Java est installé
echo [1/4] Vérification de l'installation Java...
where java >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✓ Java trouvé dans le PATH
    java -version
    goto :find_java_home
) else (
    echo ✗ Java non trouvé dans le PATH
)

echo.
echo [2/4] Recherche de Java dans les emplacements standards...

REM Chercher dans Program Files\Java
if exist "C:\Program Files\Java" (
    echo ✓ Java trouvé dans C:\Program Files\Java
    dir "C:\Program Files\Java" /b
    goto :select_java
)

REM Chercher dans Program Files (x86)\Java
if exist "C:\Program Files (x86)\Java" (
    echo ✓ Java trouvé dans C:\Program Files (x86)\Java
    dir "C:\Program Files (x86)\Java" /b
    goto :select_java
)

echo.
echo ✗ Java non trouvé automatiquement.
echo.
echo ========================================
echo   INSTRUCTIONS D'INSTALLATION JAVA
echo ========================================
echo.
echo Option 1 - Installer Java via Chocolatey (recommandé) :
echo   choco install openjdk17
echo.
echo Option 2 - Télécharger manuellement :
echo   1. Allez sur : https://adoptium.net/temurin/releases/
echo   2. Téléchargez JDK 17 ou supérieur (Windows x64)
echo   3. Installez-le dans C:\Program Files\Java\
echo.
echo Option 3 - Utiliser le JDK portable :
echo   1. Téléchargez OpenJDK 17 portable
echo   2. Extrayez-le dans un dossier (ex: C:\Java\jdk-17)
echo   3. Utilisez ce chemin comme JAVA_HOME
echo.
echo Après installation, relancez ce script.
echo.
pause
exit /b 1

:select_java
echo.
echo Veuillez entrer le chemin complet vers votre installation Java JDK
echo (Exemple: C:\Program Files\Java\jdk-17)
echo.
set /p JAVA_PATH="Chemin JDK: "

if not exist "%JAVA_PATH%\bin\java.exe" (
    echo ✗ Chemin invalide : %JAVA_PATH%\bin\java.exe introuvable
    pause
    exit /b 1
)

goto :set_java_home

:find_java_home
echo.
echo [3/4] Détermination de JAVA_HOME...
for /f "tokens=2 delims==" %%i in ('where java') do (
    set JAVA_EXE=%%i
)
set JAVA_HOME_CURRENT=%JAVA_EXE:\bin\java.exe=%
set JAVA_HOME_CURRENT=%JAVA_HOME_CURRENT:\bin\javaw.exe=%
echo JAVA_HOME trouvé : %JAVA_HOME_CURRENT%
set JAVA_PATH=%JAVA_HOME_CURRENT%

:set_java_home
echo.
echo [4/4] Configuration de JAVA_HOME...
echo.
echo JAVA_HOME sera configuré pour cette session seulement.
echo.
set JAVA_HOME=%JAVA_PATH%
echo JAVA_HOME=%JAVA_HOME%

REM Tester
echo.
echo Test de compilation...
call mvnw.cmd clean compile -q
if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✓ Configuration réussie !
    echo.
    echo Pour cette session, utilisez :
    echo   set JAVA_HOME=%JAVA_HOME%
    echo   mvnw.cmd spring-boot:run
    echo.
    echo Pour une configuration permanente, ajoutez dans Variables d'environnement :
    echo   Variable: JAVA_HOME
    echo   Valeur: %JAVA_HOME%
    echo.
) else (
    echo.
    echo ✗ Erreur lors de la compilation
    echo Vérifiez que le chemin Java est correct
    echo.
)

pause

