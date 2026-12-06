$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $root
try {
    & (Join-Path $root "gradlew.bat") shadowJar --no-daemon
    if ($LASTEXITCODE -ne 0) { throw "Gradle shadowJar build failed: $LASTEXITCODE" }
    $distDir = Join-Path $root "build\dist"
    New-Item -ItemType Directory -Force -Path $distDir | Out-Null
    Copy-Item (Join-Path $root "build\libs\jnic-3.7.0-all.jar") (Join-Path $distDir "jnic-3.7.0-deobf.jar") -Force
    Write-Output "Built full shadow JAR: $(Join-Path $distDir 'jnic-3.7.0-deobf.jar')"
} finally {
    Pop-Location
}
