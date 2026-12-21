@echo off
rem Загрузка модов «Живой аниме-мир» (Minecraft 1.20.1, Forge)
rem Двойной клик — и моды скачиваются в .minecraft\mods
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\download.ps1" %*
pause
