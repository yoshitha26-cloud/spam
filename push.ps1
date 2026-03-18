# Git push script with token authentication
$token = "ghp_687iu3v4u60bmxv8sm3Z3GYHe5ldaG4AtbEk"
$username = "yoshitha26-cloud"
$repo = "https://github.com/yoshitha26-cloud/spamorix.git"

# Set git credentials temporarily
git config --local credential.helper ""
git config --local credential.https://github.com.username $username
git config --local credential.https://github.com.useHttpPath true

# Create credential file
$credentialPath = "$env:APPDATA\git\credentials"
$credentialDir = Split-Path -Parent $credentialPath
if (-not (Test-Path $credentialDir)) {
    New-Item -ItemType Directory -Path $credentialDir -Force | Out-Null
}

# Store credentials
$credential = "https://${username}:${token}@github.com"
Set-Content -Path $credentialPath -Value $credential -Force

# Configure git to use the credential file
git config --global credential.helper "store --file=$credentialPath"

# Change to repo directory and push
Set-Location c:\Users\HP\.gemini\antigravity\scratch\spamorix
Write-Host "Pushing to GitHub..."
git push https://yoshitha26-cloud:$token@github.com/yoshitha26-cloud/spamorix.git main

Write-Host "Push completed!"
