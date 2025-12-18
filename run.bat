@echo off
REM Climate Change Trend Analyzer - Windows Run Script
REM Author: Varsha Sangari N K (927623BAD120)

echo ================================================
echo  Climate Change Trend Analyzer
echo  Spark and Scala Project
echo ================================================
echo.

echo Starting Spark backend server...
echo.
echo This will:
echo   1. Initialize Apache Spark
echo   2. Start web server on http://localhost:8080
echo   3. Launch Spark UI on http://localhost:4040
echo.

sbt "runMain com.climate.analyzer.WebBackendServer"

pause
