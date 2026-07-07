###########################################################################
# Wallpaper Module
###########################################################################

$Global:WallpaperFolder = "C:\Wallpapers"

$Global:Wallpaper = Join-Path $Global:WallpaperFolder "wallpaper.jpeg"

$Global:LockScreen = Join-Path $Global:WallpaperFolder "lockscreen.jpeg"


function Initialize-WallpaperFolder
{
    Write-Info "Checking wallpaper folder..."

    if (!(Test-Path $Global:WallpaperFolder))
    {
        New-Item `
            -ItemType Directory `
            -Path $Global:WallpaperFolder | Out-Null

        Write-Success "Wallpaper folder created."
    }
    else
    {
        Write-Info "Wallpaper folder already exists."
    }

}



function Copy-WallpaperFiles
{
    Write-Info "Copying wallpaper files..."

    $Images = Join-Path $PSScriptRoot "..\Images"

    Copy-Item `
        "$Images\wallpaper.jpeg" `
        $Global:Wallpaper `
        -Force

    Copy-Item `
        "$Images\lockscreen.jpeg" `
        $Global:LockScreen `
        -Force

    Write-Success "Wallpaper files copied."
}



function Test-WallpaperFiles
{
    Write-Info "Validating wallpaper files..."

    if (!(Test-Path $Global:Wallpaper))
    {
        throw "Wallpaper image not found."
    }

    if (!(Test-Path $Global:LockScreen))
    {
        throw "Lock screen image not found."
    }

    Write-Success "Wallpaper files validated."
}

###########################################################################
# Applies the desktop wallpaper
###########################################################################

function Set-Wallpaper
{
    Write-Info "Applying wallpaper..."

    Set-ItemProperty `
        -Path "HKCU:\Control Panel\Desktop" `
        -Name Wallpaper `
        -Value $Global:Wallpaper

    [Wallpaper]::SystemParametersInfo(
        20,
        0,
        $Global:Wallpaper,
        3
    ) | Out-Null

    Write-Success "Wallpaper applied."
}




###########################################################################
# Private helper
###########################################################################

Add-Type @"
using System;
using System.Runtime.InteropServices;

public class Wallpaper
{
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(
        int uAction,
        int uParam,
        string lpvParam,
        int fuWinIni
    );
}
"@