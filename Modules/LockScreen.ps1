###########################################################################
# Windows 11 Pro (Build 26200+)
#
# The lock screen is configured through:
# HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP
#
# The legacy Policies\Microsoft\Windows\Personalization key was tested
# and is ignored on this environment.
###########################################################################


function Set-LockScreen
{
    Write-Info "Configuring lock screen..."

    $Path = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP"

    Set-RegistryValue `
        -Path $Path `
        -Name "LockScreenImagePath" `
        -Value $Global:LockScreen `
        -Type String

    Set-RegistryValue `
        -Path $Path `
        -Name "LockScreenImageUrl" `
        -Value $Global:LockScreen `
        -Type String

    Set-RegistryValue `
        -Path $Path `
        -Name "LockScreenImageStatus" `
        -Value 1 `
        -Type DWord

    Write-Success "Lock screen configured."
}

function Unprotect-LockScreen
{
    Write-Info "Removing lock screen protection..."

    Remove-RegistryValue `
        -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" `
        -Name "NoChangingLockScreen"

    Write-Success "Lock screen protection removed."
}

function Clear-LockScreen
{
    Write-Info "Removing corporate lock screen..."

    $Path = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP"

    Remove-RegistryValue `
        -Path $Path `
        -Name "LockScreenImagePath"

    Remove-RegistryValue `
        -Path $Path `
        -Name "LockScreenImageUrl"

    Remove-RegistryValue `
        -Path $Path `
        -Name "LockScreenImageStatus"

    Write-Success "Corporate lock screen removed."
}