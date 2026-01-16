function Get-IsInstalled
{
    param (
        [string]$ProgramName
    )

    if(Get-Command $ProgramName -ErrorAction SilentlyContinue)
    {
        return $true
    } else
    {
        return $false
    }
}

function Get-IsDotfilesSymlink
{
    param (
        [string]$Path
    )

    $item = Get-Item $Path -ErrorAction SilentlyContinue
    if ($item -and $item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)
    {
        return $true
    }
    else
    {
        return $false
    }
}

function Install-Package
{
    param (
        [string]$PackageName
    )

    Write-Host "Installing $PackageName ..."
    winget install $PackageName

    # Check if any errors occurred during installation
    if ($LASTEXITCODE -ne 0)
    {
        Write-Error "Failed to install $PackageName"
        exit $LASTEXITCODE
    }
}

# Check if nvim is installed
if (-not (Get-IsInstalled "nvim"))
{
    Install-Package "Neovim.Neovim"
} else {
    Write-Host "nvim is already installed."
}

# Check if nvim config symlink exists
if (-not (Get-IsDotfilesSymlink "$env:LOCALAPPDATA\nvim"))
{
    New-Item -Path  "$env:LOCALAPPDATA\nvim" -ItemType Junction -Target "$PSScriptRoot\.config\nvim\"
} else {
    Write-Host "nvim config symlink already exists."
}

# Nvim needs c, c++ or zig installed. It's easiest to just install zig
if (-not (Get-IsInstalled "zig"))
{
    Install-Package "zig.zig"
} else {
    Write-Host "zig is already installed."
}

# Ripgrep is useful for nvim plugins
if (-not (Get-IsInstalled "rg"))
{
    Install-Package "BurntSushi.ripgrep.MSVC"
} else {
    Write-Host "ripgrep is already installed."
}


# I find powershell 7 useful
if (-not (Get-IsInstalled "pwsh"))
{
    Install-Package "Microsoft.PowerShell"
} else {
    Write-Host "PowerShell 7 is already installed."
}

# I find powershell 7 useful
if (-not (Get-IsInstalled "python --version"))
{
    Install-Package "Python.Python.3.13"
} else {
    Write-Host "Python is already installed."
}
