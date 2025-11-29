# Simple script to run the backend with automatic Maven download
$Host.UI.RawUI.WindowTitle = "Backend Films - Running"

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  BACKEND LOCATION DE FILMS - DEMARRAGE SIMPLE" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Check for MongoDB
Write-Host "[1/2] Checking MongoDB..." -ForegroundColor Yellow
$mongoPort = Get-NetTCPConnection -LocalPort 27017 -ErrorAction SilentlyContinue
if ($mongoPort) {
    Write-Host "[OK] MongoDB is running" -ForegroundColor Green
} else {
    Write-Host "[WARNING] MongoDB is not running on port 27017" -ForegroundColor Yellow
    Write-Host "The application may fail to start without MongoDB." -ForegroundColor Yellow
    Write-Host ""
}
Write-Host ""

# Check for Maven
Write-Host "[2/2] Checking for Maven..." -ForegroundColor Yellow
$mavenExists = Get-Command mvn -ErrorAction SilentlyContinue

if (-not $mavenExists) {
    Write-Host "[INFO] Maven not installed globally" -ForegroundColor Yellow
    
    # Check for local portable Maven
    $localMaven = ".\apache-maven\bin\mvn.cmd"
    if (-not (Test-Path $localMaven)) {
        Write-Host "[INFO] Downloading portable Maven 3.9.5..." -ForegroundColor Yellow
        
        $mavenVersion = "3.9.5"
        $mavenUrl = "https://archive.apache.org/dist/maven/maven-3/$mavenVersion/binaries/apache-maven-$mavenVersion-bin.zip"
        $mavenZip = "maven-temp.zip"
        
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            $progressPreference = 'silentlyContinue'
            Invoke-WebRequest -Uri $mavenUrl -OutFile $mavenZip -UseBasicParsing -TimeoutSec 120
            
            Write-Host "[INFO] Extracting Maven..." -ForegroundColor Yellow
            Expand-Archive -Path $mavenZip -DestinationPath "." -Force
            Rename-Item -Path "apache-maven-$mavenVersion" -NewName "apache-maven" -Force -ErrorAction SilentlyContinue
            Remove-Item $mavenZip -Force
            
            Write-Host "[OK] Maven installed locally!" -ForegroundColor Green
        } catch {
            Write-Host "[ERROR] Failed to download Maven: $_" -ForegroundColor Red
            Write-Host "" 
            Write-Host "Please install Maven manually from: https://maven.apache.org/download.cgi" -ForegroundColor Yellow
            Write-Host ""
            Read-Host "Press Enter to exit"
            exit 1
        }
    } else {
        Write-Host "[OK] Local Maven found" -ForegroundColor Green
    }
    
    $mavenCmd = ".\apache-maven\bin\mvn.cmd"
} else {
    Write-Host "[OK] Global Maven found" -ForegroundColor Green
    $mavenCmd = "mvn"
}

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  STARTING BACKEND..." -ForegroundColor Cyan
Write-Host "  API URL: http://localhost:3001" -ForegroundColor Green
Write-Host "  Swagger UI: http://localhost:3001/swagger-ui.html" -ForegroundColor Green
Write-Host "  Press Ctrl+C to stop" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Run the application
if ($mavenCmd -eq "mvn") {
    & mvn spring-boot:run
} else {
    & $mavenCmd spring-boot:run
}

Write-Host ""
Write-Host "================================================================" -ForegroundColor Red
Write-Host "  APPLICATION STOPPED" -ForegroundColor Red
Write-Host "================================================================" -ForegroundColor Red
Write-Host ""

Read-Host "Press Enter to exit"
