# Downloads the course files into a new folder. For Windows PowerShell.
# Run:  powershell -ExecutionPolicy Bypass -File .\get-course-files.ps1
$ErrorActionPreference = "Stop"

$Url = "https://github.com/ravdy/ai-agents-fundamentals/archive/refs/heads/main.zip"
$Folder = "ai-agents-fundamentals"

if (Test-Path $Folder) {
    Write-Host "There is already a folder named $Folder here. Rename or move it, then run this again."
    exit 1
}

$Tmp = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString())
New-Item -ItemType Directory -Path $Tmp | Out-Null
try {
    Write-Host "Downloading the course files..."
    Invoke-WebRequest -Uri $Url -OutFile (Join-Path $Tmp "course.zip") -UseBasicParsing
    Expand-Archive -Path (Join-Path $Tmp "course.zip") -DestinationPath (Join-Path $Tmp "course")
    $Inner = Get-ChildItem (Join-Path $Tmp "course") -Directory | Select-Object -First 1
    Move-Item $Inner.FullName $Folder
    Write-Host "Done. The files are in: $(Join-Path (Get-Location) $Folder)"
    Write-Host "Next: open README.md in that folder."
}
finally {
    Remove-Item $Tmp -Recurse -Force
}
