# Script para criar atalho no Windows
$desktopPath = [Environment]::GetFolderPath("Desktop")
$shortcutPath = Join-Path $desktopPath "Open Lovable.lnk"

# Verificar se o diretório da área de trabalho existe
if (!(Test-Path $desktopPath)) {
    New-Item -ItemType Directory -Path $desktopPath -Force
}

$WshShell = New-Object -comObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut($shortcutPath)
$Shortcut.TargetPath = "D:\Desktop\love\open-lovable\start-open-lovable.bat"
$Shortcut.WorkingDirectory = "D:\Desktop\love\open-lovable"
$Shortcut.Description = "Open Lovable - AI Website Builder"
$Shortcut.IconLocation = "shell32.dll,13"
$Shortcut.Save()

Write-Host "✓ Atalho criado na área de trabalho!" -ForegroundColor Green
Write-Host "📂 Localização: $shortcutPath" -ForegroundColor Cyan
