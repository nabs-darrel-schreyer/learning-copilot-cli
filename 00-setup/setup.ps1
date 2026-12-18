param(
	[switch]$Prerelease
)

$ErrorActionPreference = 'Stop'

Write-Host "GitHub Copilot CLI setup for Windows (WinGet)" -ForegroundColor Cyan

if ($PSVersionTable.PSVersion.Major -lt 6) {
	throw "PowerShell 6 or later is required. Current version: $($PSVersionTable.PSVersion)"
}

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
	throw "WinGet is not available on this machine. Install App Installer from the Microsoft Store and retry."
}

$packageId = if ($Prerelease) { 'GitHub.Copilot.Prerelease' } else { 'GitHub.Copilot' }

Write-Host "Installing package '$packageId' with WinGet..." -ForegroundColor Yellow

$wingetArgs = @(
	'install'
	'--id', $packageId
	'--exact'
	'--source', 'winget'
	'--accept-package-agreements'
	'--accept-source-agreements'
)

& winget @wingetArgs

$wingetNoApplicableUpdateExitCode = -1978335189

if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne $wingetNoApplicableUpdateExitCode) {
	throw "WinGet failed with exit code $LASTEXITCODE"
}

if ($LASTEXITCODE -eq $wingetNoApplicableUpdateExitCode) {
	Write-Host "Copilot CLI is already installed and up to date." -ForegroundColor Green
}

Write-Host "Installation command completed." -ForegroundColor Green

$copilotCommand = Get-Command copilot -ErrorAction SilentlyContinue

if ($null -eq $copilotCommand) {
	Write-Warning "Copilot CLI may be installed but not yet available in this terminal session."
	Write-Warning "Close and reopen the terminal, then run: copilot --version"
	exit 0
}

Write-Host "Installed Copilot CLI version:" -ForegroundColor Green
& copilot --version

Write-Host "Next step: run 'copilot' and use /login to authenticate if prompted." -ForegroundColor Cyan
