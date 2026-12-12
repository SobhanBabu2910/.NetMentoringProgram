param(
    [string]$ProjectKey = "CodeStyleWebApi"
)

$ErrorActionPreference = "Stop"

Set-Location (Join-Path $PSScriptRoot "..")

if (-not $env:SONAR_TOKEN) {
    throw "Set SONAR_TOKEN before running analysis."
}

$project = "CodeStyleWebApi/CodeStyleWebApi.csproj"

dotnet sonarscanner begin `
    "/k:$ProjectKey" `
    "/d:sonar.host.url=http://localhost:9000" `
    "/d:sonar.token=$env:SONAR_TOKEN" `
    "/d:sonar.qualitygate.wait=true"

if ($LASTEXITCODE -ne 0) {
    throw "SonarScanner begin failed."
}

dotnet build $project --no-incremental

if ($LASTEXITCODE -ne 0) {
    throw "Project build failed."
}

dotnet sonarscanner end `
    "/d:sonar.token=$env:SONAR_TOKEN"

if ($LASTEXITCODE -ne 0) {
    throw "SonarScanner analysis or Quality Gate failed."
}
