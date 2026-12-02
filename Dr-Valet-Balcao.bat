@echo off
REM Dr. Valet - abre o sistema como aplicativo e imprime o ticket direto na impressora padrao (sem a janela de impressao).
set URL=https://drvalet.pages.dev
set PERFIL=%LOCALAPPDATA%\DrValet-Balcao
set CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe
if not exist "%CHROME%" set CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe
if not exist "%CHROME%" set CHROME=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe
if exist "%CHROME%" (
  start "" "%CHROME%" --kiosk-printing --user-data-dir="%PERFIL%" --app=%URL%
) else (
  start "" msedge.exe --kiosk-printing --user-data-dir="%PERFIL%" --app=%URL%
)
