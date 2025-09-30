@echo off
title Open Lovable - AI Website Builder
echo ================================
echo   Open Lovable - Starting...
echo ================================
echo.

cd /d "D:\Desktop\love\open-lovable"

echo Verificando dependencias...
if not exist "node_modules" (
    echo Instalando dependencias do Node.js...
    npm install
)

echo.
echo Iniciando servidor de desenvolvimento...
echo Acesse: http://localhost:3000
echo.
echo Para parar o servidor, pressione Ctrl+C
echo.

npm run dev

pause
