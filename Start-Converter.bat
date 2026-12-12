@echo off
REM Serves the converter at http://localhost:8765 and opens it in your browser.
REM Keep this window open while converting; close it when you are done.
cd /d "%~dp0"
start "" "http://localhost:8765/"
py -m http.server 8765 --bind 127.0.0.1 || python -m http.server 8765 --bind 127.0.0.1
