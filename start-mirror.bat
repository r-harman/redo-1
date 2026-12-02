@echo off
rem Orange & Lemons - local mirror launcher
cd /d "%~dp0site"
start "" http://localhost:8080/
python -m http.server 8080
