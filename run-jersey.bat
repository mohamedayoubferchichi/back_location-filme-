@echo off
REM Script de démarrage pour Jersey REST Application
REM Configure automatiquement JAVA_HOME et lance l'application

echo ========================================
echo   Backend Location Voitures - Jersey
echo ========================================
echo.

REM Configuration JAVA_HOME
set "JAVA_HOME=C:\Program Files\Java\jdk-25"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo JAVA_HOME = %JAVA_HOME%
echo.

REM Vérifier que MongoDB est démarré (optionnel)
echo Note: Assurez-vous que MongoDB est demarre sur mongodb://localhost:27017
echo.

REM Lancer l'application
echo Demarrage de l'application...
echo.

call mvnw.cmd exec:java -Dexec.mainClass="com.locationvoitures.Main"

