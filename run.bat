@echo off
rem Windows
cd /d "%~dp0"
if not exist out mkdir out
dir /s /b src\*.java > out\sources.txt
javac -nowarn -encoding UTF-8 -cp "lib/jars/*;lib/nifty/*" -d out @out\sources.txt || exit /b 1
java -Djava.library.path=lib -cp "out;lib/jars/*;lib/nifty/*;lib/nifty/dependencies/*" com.company.Main
