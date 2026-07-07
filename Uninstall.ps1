Clear-Host

. "$PSScriptRoot\Modules\Common.ps1"
. "$PSScriptRoot\Modules\Restrictions.ps1"
. "$PSScriptRoot\Modules\LockScreen.ps1"

Initialize-Log

Write-Info "Corporate Wallpaper Uninstaller started."

Test-Administrator

Unprotect-Wallpaper

Unprotect-LockScreen

Clear-LockScreen

Update-GroupPolicy

Write-Success "Uninstallation completed successfully."

Read-Host "`nPress ENTER to exit"