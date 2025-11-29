@echo off
title Backend Location Voitures - Démarrage Rapide
color 0A

echo ================================================================
echo   DEMARRAGE RAPIDE - BACKEND LOCATION DE VOITURES
echo ================================================================
echo.

REM Vérifier MongoDB
echo [1/3] Verification de MongoDB...
netstat -an | findstr ":27017" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] MongoDB est demarre
) else (
    echo [ATTENTION] MongoDB ne semble pas etre demarre
    echo.
    echo Voulez-vous demarrer MongoDB maintenant? (O/N)
    set /p start_mongo=
    if /i "%start_mongo%"=="O" (
        echo Demarrage de MongoDB...
        net start MongoDB
        if %ERRORLEVEL% EQU 0 (
            echo [OK] MongoDB demarre
            timeout /t 2 /nobreak >nul
        ) else (
            echo [ERREUR] Impossible de demarrer MongoDB
            echo.
            echo Essayez manuellement: net start MongoDB
            echo Ou: mongod --dbpath "C:\data\db"
            echo.
            pause
            exit /b 1
        )
    ) else (
        echo [ATTENTION] Le backend va essayer de demarrer sans MongoDB
        echo Si MongoDB n'est pas disponible, le backend s'arretera.
        echo.
        timeout /t 3 /nobreak >nul
    )
)
echo.

REM Vérifier le port 3001
echo [2/3] Verification du port 3001...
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
echo [3/3] Demarrage du backend...
echo.
echo ================================================================
echo   Le backend va demarrer. Ne fermez pas cette fenetre!
echo   Pour arreter: Appuyez sur Ctrl+C
echo ================================================================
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
pause

