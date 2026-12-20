@echo off
setlocal
cd /d "%~dp0"

set "SPRING_CONFIG_ADDITIONAL_LOCATION=file:./config_files/dev/"
call mvn clean install
if errorlevel 1 (
    echo Maven build failed.
    pause
    exit /b 1
)

call java -jar "%~dp0target\order-service-0.0.1-SNAPSHOT.jar"

pause