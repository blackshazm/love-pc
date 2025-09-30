@echo off
title Open Lovable - System Check
color 0A

echo.
echo  ╔══════════════════════════════════════════════════════════════════╗
echo  ║                                                                  ║
echo  ║                🔧 OPEN LOVABLE - SYSTEM CHECK 🔧                 ║
echo  ║                                                                  ║
echo  ╚══════════════════════════════════════════════════════════════════╝
echo.

cd /d "D:\Desktop\love\open-lovable"

echo ⚙️  Verificando Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js não encontrado!
    echo 📥 Baixe em: https://nodejs.org
    pause
    exit /b 1
) else (
    echo ✅ Node.js OK
)

echo.
echo ⚙️  Verificando npm...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm não encontrado!
    pause
    exit /b 1
) else (
    echo ✅ npm OK
)

echo.
echo 📦 Verificando dependências...
if exist "node_modules" (
    echo ✅ Dependências instaladas
) else (
    echo ⚠️  Dependências não encontradas
    echo 📦 Instalando dependências...
    npm install
    if errorlevel 1 (
        echo ❌ Erro ao instalar dependências!
        pause
        exit /b 1
    )
    echo ✅ Dependências instaladas com sucesso!
)

echo.
echo 🔑 Verificando arquivo de configuração...
if exist ".env.local" (
    echo ✅ Arquivo .env.local encontrado
    
    findstr /C:"E2B_API_KEY=" .env.local >nul
    if errorlevel 1 (
        echo ⚠️  E2B_API_KEY não configurada
    ) else (
        echo ✅ E2B_API_KEY configurada
    )
    
    findstr /C:"FIRECRAWL_API_KEY=" .env.local >nul
    if errorlevel 1 (
        echo ⚠️  FIRECRAWL_API_KEY não configurada
    ) else (
        echo ✅ FIRECRAWL_API_KEY configurada
    )
    
    findstr /C:"OPENAI_API_KEY=" .env.local >nul
    if errorlevel 1 (
        echo ⚠️  OPENAI_API_KEY não configurada
    ) else (
        echo ✅ OPENAI_API_KEY configurada
    )
) else (
    echo ❌ Arquivo .env.local não encontrado!
    echo 📝 Copie o arquivo .env.example para .env.local e configure as APIs
)

echo.
echo 🌐 Verificando porta...
netstat -an | findstr ":3000 " >nul
if errorlevel 1 (
    echo ✅ Porta 3000 disponível
) else (
    echo ⚠️  Porta 3000 ocupada - será usada porta 3001
)

echo.
echo  ╔══════════════════════════════════════════════════════════════════╗
echo  ║                                                                  ║
echo  ║                     ✅ VERIFICAÇÃO COMPLETA ✅                    ║
echo  ║                                                                  ║
echo  ║  Sistema pronto para uso!                                        ║
echo  ║  Execute o launcher.bat para iniciar                             ║
echo  ║                                                                  ║
echo  ╚══════════════════════════════════════════════════════════════════╝
echo.
pause
