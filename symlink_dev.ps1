# Create a symlink for the Blender addon (dev setup)

# Get the folder where this script is located
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Blender extensions directory (user_default)
$UserProfile = [Environment]::GetFolderPath("ApplicationData")
$BlenderExtensionsDir = Join-Path $UserProfile "Blender Foundation\Blender\4.5\extensions\user_default"

# Ensure the parent folder exists
if (-not (Test-Path -LiteralPath $BlenderExtensionsDir)) {
    Write-Host "Creating parent folder: $BlenderExtensionsDir"
    New-Item -ItemType Directory -Path $BlenderExtensionsDir -Force | Out-Null
}

# Target link path
$LinkDir = Join-Path $BlenderExtensionsDir "odc_public"

# Check if link already exists
if (Test-Path $LinkDir) {
    Write-Host "Removing existing link or folder: $LinkDir"
    Remove-Item -Path $LinkDir -Force -Recurse
}

# Create symbolic link
Write-Host "Creating symbolic link:"
Write-Host "`t$LinkDir -> $ScriptDir"
New-Item -ItemType SymbolicLink -Path $LinkDir -Target $ScriptDir -Force

# Verify
if (Test-Path $LinkDir) {
    Write-Host "Symbolic link created successfully."
} else {
    Write-Host "Failed to create symbolic link."
}
