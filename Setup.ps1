###########################################################################
# Corporate Wallpaper Installer
###########################################################################

Clear-Host

###########################################################################
# Load Modules
###########################################################################

. "$PSScriptRoot\Modules\Common.ps1"
. "$PSScriptRoot\Modules\Wallpaper.ps1"
. "$PSScriptRoot\Modules\Restrictions.ps1"
. "$PSScriptRoot\Modules\LockScreen.ps1"

###########################################################################
# Initialization
###########################################################################

Initialize-Log

Write-Info "Corporate Wallpaper Installer started."

Test-Administrator

###########################################################################
# Wallpaper
###########################################################################

Initialize-WallpaperFolder

Copy-WallpaperFiles

Test-WallpaperFiles

Set-Wallpaper

###########################################################################
# Restrictions
###########################################################################

Protect-Wallpaper

###########################################################################
# Lock Screen
###########################################################################

Set-LockScreen

Protect-LockScreen

###########################################################################
# Finish
###########################################################################

Update-GroupPolicy

Write-Success "Installation completed successfully."

Read-Host "`nPress ENTER to exit"