@echo off
setlocal EnableDelayedExpansion

:: Configurações
set APP_NAME=Open Lovable
set APP_PATH=D:\Desktop\love\open-lovable
set APP_URL=http://localhost:3000

:: Interface
mode con: cols=70 lines=25
color 0A
title %APP_NAME% - AI Website Builder

:MENU
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════════╗
echo  ║                                                                  ║
echo  ║                     🚀 OPEN LOVABLE 🚀                          ║
echo  ║                   AI Website Builder                             ║
echo  ║                                                                  ║
echo  ╠══════════════════════════════════════════════════════════════════╣
echo  ║                                                                  ║
echo  ║  [1] 🌟 Iniciar Aplicação                                       ║
echo  ║  [2] 📦 Instalar Dependências                                   ║
echo  ║  [3] 🔧 Verificar Status                                        ║
echo  ║  [4] 🌐 Abrir no Navegador                                      ║
echo  ║  [5] 📋 Ver Logs                                                ║
echo  ║  [6] ❌ Sair                                                     ║
echo  ║                                                                  ║
echo  ╚══════════════════════════════════════════════════════════════════╝
echo.
set /p choice="  Escolha uma opção (1-6): "

if "%choice%"=="1" goto START_APP
if "%choice%"=="2" goto INSTALL_DEPS
if "%choice%"=="3" goto CHECK_STATUS
if "%choice%"=="4" goto OPEN_BROWSER
if "%choice%"=="5" goto VIEW_LOGS
if "%choice%"=="6" goto EXIT

echo  ❌ Opção inválida! Pressione qualquer tecla...
pause >nul
goto MENU

:START_APP
cls
echo  🚀 Iniciando %APP_NAME%...
cd /d "%APP_PATH%"
echo  📂 Diretório: %APP_PATH%
echo  🌐 URL: %APP_URL%
echo.
echo  ⚠️  Para parar o servidor, feche esta janela ou pressione Ctrl+C
echo.
timeout /t 3 >nul
start "" "http://localhost:3000"
npm run dev
goto MENU

:INSTALL_DEPS
cls
echo  📦 Instalando dependências...
cd /d "%APP_PATH%"
npm install
echo.
echo  ✅ Instalação concluída!
pause
goto MENU

:CHECK_STATUS
cls
echo  🔧 Verificando status do sistema...
echo.
echo  📂 Verificando Node.js...
node --version 2>nul || echo  ❌ Node.js não encontrado!
echo.
echo  📂 Verificando npm...
npm --version 2>nul || echo  ❌ npm não encontrado!
echo.
echo  📂 Verificando dependências...
cd /d "%APP_PATH%"
if exist "node_modules" (
    echo  ✅ Dependências instaladas
) else (
    echo  ❌ Dependências não encontradas - Execute opção 2
)
echo.
pause
goto MENU

:OPEN_BROWSER
start "" "%APP_URL%"
echo  🌐 Navegador aberto em %APP_URL%
timeout /t 2 >nul
goto MENU

:VIEW_LOGS
cls
echo  📋 Verificando logs do sistema...
cd /d "%APP_PATH%"
if exist ".next" (
    echo  📁 Pasta .next encontrada
    dir ".next" /b
) else (
    echo  ❌ Nenhum log encontrado
)
echo.
pause
goto MENU

:EXIT
cls
echo  👋 Obrigado por usar %APP_NAME%!
timeout /t 2 >nul
exit
