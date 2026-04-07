@echo off
:: Ensure we are in the script's directory
cd /d "%~dp0"
setlocal
title DICOM Viewer Launcher

echo ==================================================
echo RADFLOW | Clinical DICOM Viewer
echo ==================================================

:: 1. Verify Environment
echo [1/3] Checking environment...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] java command not found!
    echo Please install JDK 17 and add it to your PATH.
    pause
    exit /b 1
)

:: 2. Compile
echo [2/3] Compiling source files...
javac -cp ".;lib/*" Main.java gui/*.java dao/*.java model/*.java service/*.java
if %errorlevel% neq 0 (
    echo [ERROR] Compilation failed!
    pause
    exit /b %errorlevel%
)

:: 3. Run
echo [3/3] Launching application...
:: Single line command to avoid batch line-continuation issues
java -cp ".;lib/*" --add-opens=java.desktop/javax.imageio.stream=ALL-UNNAMED --add-opens=java.desktop/java.awt.image=ALL-UNNAMED --add-opens=java.base/java.lang=ALL-UNNAMED --add-opens=java.base/java.nio=ALL-UNNAMED --add-opens=java.base/sun.nio.ch=ALL-UNNAMED -Djava.library.path="lib/windows-x86-64" -Dorg.dcm4che3.imageio.opencv=false Main

if %errorlevel% neq 0 (
    echo.
    echo [CRITICAL] Application exited with error code: %errorlevel%
    echo 1. Ensure XAMPP MySQL is started ^(Port 3306^).
    echo 2. Ensure database 'radflow_db' exists or root can create it.
)

echo.
echo Press any key to close this terminal...
pause
endlocal
