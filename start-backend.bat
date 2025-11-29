@echo off
setlocal enabledelayedexpansion
title Backend Location Voitures - Spring Boot
color 0A

echo ================================================================
echo   DEMARRAGE DU BACKEND - LOCATION DE VOITURES
echo ================================================================
echo.

REM Configuration de JAVA_HOME
echo [1/4] Configuration de Java...
if exist "C:\Program Files\Java\jdk-25\bin\java.exe" (
    set "JAVA_HOME=C:\Program Files\Java\jdk-25"
    goto :java_found
)
if exist "C:\Program Files\Java\jdk-21\bin\java.exe" (
    set "JAVA_HOME=C:\Program Files\Java\jdk-21"
    goto :java_found
)
if exist "C:\Program Files\Java\jdk-17\bin\java.exe" (
    set "JAVA_HOME=C:\Program Files\Java\jdk-17"
    goto :java_found
)

where java >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    for /f "delims=" %%i in ('where java') do (
        set "JAVA_EXE=%%i"
        for %%j in ("%%~dpi..") do set "JAVA_HOME=%%~fj"
        if exist "!JAVA_HOME!\bin\java.exe" (
            goto :java_found
        )
    )
)

echo [ERREUR] Java non trouve!
echo.
echo Veuillez installer Java 17 ou superieur.
echo Ou configurez JAVA_HOME manuellement.
echo.
pause
exit /b 1

:java_found
set "PATH=%JAVA_HOME%\bin;%PATH%"
echo [OK] Java trouve: %JAVA_HOME%
echo.

REM Verification de MongoDB
echo [2/4] Verification de MongoDB...
netstat -an | findstr ":27017" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] MongoDB semble etre en cours d'execution sur le port 27017
) else (
    echo [ATTENTION] MongoDB ne semble pas etre demarre sur le port 27017
    echo.
    echo Pour demarrer MongoDB:
    echo   1. Ouvrez un autre terminal
    echo   2. Executez: net start MongoDB
    echo   3. Ou: mongod --dbpath "C:\data\db"
    echo.
    echo L'application va quand meme essayer de demarrer...
    echo Si elle s'arrete, c'est probablement a cause de MongoDB.
    echo.
    timeout /t 3 /nobreak >nul
)
echo.

REM Verification du port 3001
echo [3/4] Verification du port 3001...
netstat -an | findstr ":3001" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [ERREUR] Le port 3001 est deja utilise!
    echo.
    echo Pour liberer le port:
    echo   1. Fermez l'application qui utilise le port 3001
    echo   2. Ou modifiez le port dans application.properties
    echo.
    pause
    exit /b 1
) else (
    echo [OK] Le port 3001 est libre
)
echo.

REM Demarrage de l'application
echo [4/4] Demarrage de l'application Spring Boot...
echo.
echo ================================================================
echo   L'application va demarrer. Ne fermez pas cette fenetre!
echo   Pour arreter: Appuyez sur Ctrl+C
echo ================================================================
echo.
echo URL de l'API: http://localhost:3001
echo Swagger UI: http://localhost:3001/swagger-ui.html
echo.
echo ================================================================
echo.

REM Lancer l'application et garder la fenetre ouverte
call mvnw.cmd spring-boot:run

REM Si l'application s'arrete, afficher un message
echo.
echo ================================================================
echo   L'APPLICATION S'EST ARRETEE
echo ================================================================
echo.
echo Causes possibles:
echo   - MongoDB n'est pas demarre
echo   - Erreur de configuration
echo   - Port deja utilise
echo   - Erreur de compilation
echo.
echo Consultez les messages d'erreur ci-dessus pour plus de details.
echo.
pause

