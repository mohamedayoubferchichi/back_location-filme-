@echo off
title Backend Location Voitures - Démarrage Complet
color 0A

echo ================================================================
echo   DEMARRAGE COMPLET - BACKEND + MONGODB
echo ================================================================
echo.

REM Vérifier et démarrer MongoDB
echo [ETAPE 1/2] Verification et demarrage de MongoDB...
netstat -an | findstr ":27017" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] MongoDB est deja demarre
) else (
    echo [INFO] MongoDB n'est pas demarre, tentative de demarrage...
    net start MongoDB >nul 2>&1
    if %ERRORLEVEL% EQU 0 (
        echo [OK] MongoDB demarre avec succes
        timeout /t 3 /nobreak >nul
    ) else (
        echo [ATTENTION] Impossible de demarrer MongoDB automatiquement
        echo.
        echo SOLUTIONS:
        echo   1. Demarrer MongoDB manuellement: net start MongoDB
        echo   2. Ou: mongod --dbpath "C:\data\db"
        echo.
        echo Le backend va quand meme essayer de demarrer...
        echo Si MongoDB n'est pas disponible, le backend s'arretera.
        echo.
        timeout /t 5 /nobreak >nul
    )
)
echo.

REM Vérifier le port 3001
echo [ETAPE 2/2] Verification du port 3001...
netstat -an | findstr ":3001" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [ERREUR] Le port 3001 est deja utilise!
    echo.
    echo Pour liberer le port:
    echo   netstat -ano ^| findstr ":3001"
    echo   taskkill /PID ^<PID^> /F
    echo.
    pause
    exit /b 1
) else (
    echo [OK] Le port 3001 est libre
)
echo.

REM Démarrer le backend
echo ================================================================
echo   DEMARRAGE DU BACKEND
echo ================================================================
echo.
echo Le backend va demarrer maintenant.
echo Ne fermez pas cette fenetre!
echo.
echo Pour arreter: Appuyez sur Ctrl+C
echo.
echo URL de l'API: http://localhost:3001
echo Swagger UI: http://localhost:3001/swagger-ui.html
echo.
echo ================================================================
echo.

call mvnw.cmd spring-boot:run

echo.
echo ================================================================
echo   L'APPLICATION S'EST ARRETEE
echo ================================================================
echo.
echo Si le backend s'est arrete a cause de MongoDB:
echo   1. Ouvrez un nouveau terminal
echo   2. Executez: net start MongoDB
echo   3. Redemarrez ce script: START.bat
echo.
pause
