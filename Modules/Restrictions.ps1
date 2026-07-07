###########################################################################
# Prevent users from changing the wallpaper
###########################################################################

function Protect-Wallpaper
{
    Write-Info "Applying wallpaper restrictions..."

    Set-RegistryValue `
        -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" `
        -Name "NoChangingWallPaper" `
        -Value 1

    Write-Success "Wallpaper restriction applied."
}

function Protect-LockScreen
{
    Write-Info "Applying lock screen policy..."

    Set-RegistryValue `
        -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" `
        -Name "NoChangingLockScreen" `
        -Value 1

    Write-Success "Lock screen protected."
}

function Unprotect-Wallpaper
{
    Write-Info "Removing wallpaper protection..."

    Remove-RegistryValue `
        -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop" `
        -Name "NoChangingWallPaper"

    Write-Success "Wallpaper protection removed."
}