###########################################################################
# Common.ps1
#
# Utility functions used throughout the project.
###########################################################################
function Write-Success
{
    param([string]$Message)

    Write-Host $Message -ForegroundColor Green

    Write-Log "SUCCESS" $Message
}


function Write-Info
{
    param([string]$Message)

    Write-Host $Message -ForegroundColor Cyan

    Write-Log "INFO" $Message
}

function Write-WarningMessage
{
    param([string]$Message)

    Write-Host $Message -ForegroundColor Yellow

    Write-Log "WARNING" $Message
}

function Write-ErrorMessage
{
    param([string]$Message)

    Write-Host $Message -ForegroundColor Red

    Write-Log "ERROR" $Message
}
###########################################################################
# Verify Administrator privileges
###########################################################################

function Test-Administrator
{
    $Principal = [Security.Principal.WindowsPrincipal]::new(
        [Security.Principal.WindowsIdentity]::GetCurrent()
    )

    if (-not $Principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))
    {
        Write-ErrorMessage "Run this script as Administrator."
        Pause
        exit
    }

    Write-Success "Administrator privileges verified."
}

function Write-Message
{
    param(
        [string]$Message,
        [string]$Color = "White"
    )

    Write-Host $Message -ForegroundColor $Color
}


###########################################################################
# Global configuration
###########################################################################

$Global:LogFolder = Join-Path $PSScriptRoot "..\Logs"
$Global:LogFile = Join-Path $Global:LogFolder "Installer.log"

function Initialize-Log
{
    if (!(Test-Path $Global:LogFolder))
    {
        New-Item -ItemType Directory -Path $Global:LogFolder | Out-Null
    }

    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    @(
        "=========================================================="
        "Corporate Wallpaper Installer"
        "Started: $Timestamp"
        "=========================================================="
        ""
    ) | Set-Content -Path $Global:LogFile
}

function Write-Log
{
    param(
        [string]$Level,
        [string]$Message
    )

    $Time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    Add-Content `
        -Path $Global:LogFile `
        -Value "$Time [$Level] $Message" `
        -Encoding UTF8
}


function Set-RegistryValue
{
    param(
        [string]$Path,
        [string]$Name,
        [object]$Value,
        [string]$Type = "DWord"
    )

    if (!(Test-Path $Path))
    {
        New-Item -Path $Path -Force | Out-Null
    }

    New-ItemProperty `
        -Path $Path `
        -Name $Name `
        -Value $Value `
        -PropertyType $Type `
        -Force | Out-Null
}

###########################################################################
# Creates or updates a registry value.
###########################################################################

function Get-RegistryValue
{
    param
    (
        [Parameter(Mandatory)]
        [string]$Path,

        [Parameter(Mandatory)]
        [string]$Name
    )

    if (!(Test-Path $Path))
    {
        return $null
    }

    try
    {
        return (Get-ItemProperty -Path $Path -Name $Name -ErrorAction Stop).$Name
    }
    catch
    {
        return $null
    }
}


function Remove-RegistryValue
{
    param
    (
        [Parameter(Mandatory)]
        [string]$Path,

        [Parameter(Mandatory)]
        [string]$Name
    )

    if (Test-Path $Path)
    {
        Remove-ItemProperty `
            -Path $Path `
            -Name $Name `
            -ErrorAction SilentlyContinue
    }
}


function Update-GroupPolicy
{
    Write-Info "Refreshing local policies..."

    gpupdate /target:computer /force | Out-Null

    Write-Success "Policies refreshed."
}