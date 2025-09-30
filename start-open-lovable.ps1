# Open Lovable - AI Website Builder
# Script de inicialização automática

Write-Host "================================" -ForegroundColor Cyan
Write-Host "   Open Lovable - AI Builder   " -ForegroundColor Green
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Definir diretório do projeto
$projectPath = "D:\Desktop\love\open-lovable"
Set-Location $projectPath

# Verificar se Node.js está instalado
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js detectado: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js não encontrado! Instale o Node.js primeiro." -ForegroundColor Red
    Write-Host "Download: https://nodejs.org" -ForegroundColor Yellow
    Read-Host "Pressione Enter para sair"
    exit 1
}

# Verificar dependências
if (!(Test-Path "node_modules")) {
    Write-Host "📦 Instalando dependências..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ Erro ao instalar dependências!" -ForegroundColor Red
        Read-Host "Pressione Enter para sair"
        exit 1
    }
}

Write-Host ""
Write-Host "🚀 Iniciando servidor de desenvolvimento..." -ForegroundColor Green
Write-Host "🌐 Acesse: http://localhost:3000" -ForegroundColor Cyan
Write-Host "⚠️  Para parar o servidor, pressione Ctrl+C" -ForegroundColor Yellow
Write-Host ""

# Aguardar um pouco e abrir o navegador automaticamente
Start-Job -ScriptBlock {
    Start-Sleep 5
    Start-Process "http://localhost:3000"
} | Out-Null

# Iniciar o servidor
npm run dev
