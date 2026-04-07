@echo off
setlocal
title DICOM Viewer Launcher

echo ==========================================
echo Starting Clinical DICOM Viewer
echo ==========================================

:: 1. Verify Java Installation
echo [1/3] Checking environment...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java not found! Please install JDK 17 and add it to your PATH.
    pause
    exit /b 1
)

javac -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] JDK (javac) not found! Ensure JDK 17 is in your system PATH.
    pause
    exit /b 1
)

:: 2. Compile Source
echo [2/3] Compiling source files...
javac -encoding UTF-8 -cp ".;lib/*" Main.java gui/*.java dao/*.java model/*.java service/*.java
if %errorlevel% neq 0 (
    echo [ERROR] Compilation failed! Check for syntax errors in the console.
    pause
    exit /b %errorlevel%
)

:: 3. Run Application
:: We add --add-opens to satisfy Java 17 module restrictions for dcm4che.
:: We use simple quotes for batch compatibility.
echo [3/3] Launching application...
java -cp ".;lib/*" ^
    --add-opens=java.desktop/javax.imageio.stream=ALL-UNNAMED ^
    --add-opens=java.desktop/java.awt.image=ALL-UNNAMED ^
    --add-opens=java.base/java.lang=ALL-UNNAMED ^
    --add-opens=java.base/java.nio=ALL-UNNAMED ^
    --add-opens=java.base/sun.nio.ch=ALL-UNNAMED ^
    -Djava.library.path="lib/windows-x86-64" ^
    -Dorg.dcm4che3.imageio.opencv=false ^
    Main

if %errorlevel% neq 0 (
    echo.
    echo [CRITICAL] Application crashed or exited with error code: %errorlevel%
    echo Check if XAMPP MySQL is running.
)

pause
endlocal
