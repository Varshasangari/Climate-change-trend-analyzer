@echo off
REM Build the project JAR file

echo ================================================
echo  Building Climate Change Trend Analyzer
echo ================================================
echo.

echo Compiling Scala sources...
sbt compile

echo.
echo Creating assembly JAR...
sbt assembly

echo.
echo Build complete!
echo JAR location: target\scala-2.12\ClimateChangeTrendAnalyzer-assembly-1.0.jar
echo.

pause
