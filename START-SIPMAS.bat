@echo off
REM Jalankan animasi SIPMAS dengan audio autoplay aktif.
REM Flag --autoplay-policy mematikan blokir audio browser,
REM jadi musik langsung bunyi tanpa perlu klik/ketik dulu.
REM --user-data-dir memastikan Chrome pakai instance khusus
REM (flag tetap berlaku walau Chrome biasa sedang terbuka).

set "URL=file:///D:/VIDSIPMAS/anim_sipmas.html"
set "PROFILE=%TEMP%\sipmas-chrome-profile"

if exist "C:\Program Files\Google\Chrome\Application\chrome.exe" (
  start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" --autoplay-policy=no-user-gesture-required --user-data-dir="%PROFILE%" "%URL%"
) else if exist "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" (
  start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --autoplay-policy=no-user-gesture-required --user-data-dir="%PROFILE%" "%URL%"
) else (
  start "" "%URL%"
)
