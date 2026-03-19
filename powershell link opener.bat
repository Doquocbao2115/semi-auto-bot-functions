# PowerShell Script for Windows
# Opens a specific URL in multiple Microsoft Edge profiles.

# --- Configuration ---
# YOU MUST EDIT THESE VALUES
$urlToOpen = "https://discord.gg/FRBj59rv"
$edgePath = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
$profileNames = @(
    "Default",
	"Profile 3",
	"Profile 4",
	"Profile 5",
	"Profile 6",
	"Profile 7",
	"Profile 8",
	"Profile 9",
	"Profile 10",
	"Profile 12",
	"Profile 13",
    # Add more profile names here, e.g., "Profile 2"
)
# --- End of Configuration ---

if (-not (Test-Path $edgePath)) {
    Write-Error "Microsoft Edge executable not found at: $edgePath"
    Write-Error "Please update the `$edgePath` variable in the script."
    Read-Host "Press Enter to exit"
    exit
}

Write-Host "Starting to open '$urlToOpen' in multiple Edge profiles..."

foreach ($profile in $profileNames) {
    Write-Host "Opening profile: $profile"
    
    $arguments = @(
        "--profile-directory=$profile",
        $urlToOpen
    )
    
    try {
        Start-Process -FilePath $edgePath -ArgumentList $arguments -ErrorAction Stop
        Start-Sleep -Seconds 2
    }
    catch {
        Write-Error "Failed to start Edge for profile '$profile': $_"
    }
}

Write-Host "Script finished."
Read-Host "Press Enter to close this window"

