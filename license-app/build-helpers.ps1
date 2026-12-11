# Builds the Java helper classes in license-app\src into smali and copies them
# into D:\terabox\decoded\smali. App classes referenced from Java (a.A, a.t,
# RewardAccessibilityService, ...) are compiled from license-app\stubs only as
# a classpath; the stubs are never packaged.
#
# Usage: powershell -ExecutionPolicy Bypass -File build-helpers.ps1
$ErrorActionPreference = "Stop"
$root    = $PSScriptRoot
$project = Split-Path -Parent $root
$decoded = Join-Path $project "decoded"
$sdk     = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { Join-Path $env:LOCALAPPDATA "Android\Sdk" }
$aj      = "$sdk\platforms\android-35\android.jar"
$d8      = "$sdk\build-tools\35.0.0\d8.bat"
$apktool = Join-Path $project "rebuild-tools\apktool.jar"
# No previous APK is needed. The dex is converted to smali by putting it into a
# container APK, and that container is assembled from the decoded tree itself. The
# old code looked for a signed release in release\, which a fresh clone does not
# have - so building required a build, and only the author could do it.
foreach ($dependency in @($aj, $d8, $apktool)) {
    if (-not (Test-Path -LiteralPath $dependency)) { throw "Missing build dependency: $dependency" }
}

$b = "$root\build"
Remove-Item -Recurse -Force $b -ErrorAction SilentlyContinue
New-Item -ItemType Directory "$b\stubs","$b\classes","$b\dex","$b\tmp" | Out-Null

# 1. stubs (classpath only)
$stubSrc = (Get-ChildItem -Recurse "$root\stubs" -Filter *.java).FullName
# Capture output before testing the exit code. Piping javac into Where-Object
# overwrites $LASTEXITCODE with the filter's status, so a clean compile that only
# printed "Note: ... uses a deprecated API" was reported as a failure and blocked
# the build. javac writes those notes to stderr, which PowerShell also surfaces as
# an error record.
$prevErrorActionStub = $ErrorActionPreference
$ErrorActionPreference = "Continue"
$stubOut = & javac -encoding UTF-8 -source 8 -target 8 -nowarn -bootclasspath $aj -d "$b\stubs" $stubSrc 2>&1
$stubCode = $LASTEXITCODE
$ErrorActionPreference = $prevErrorActionStub
$stubOut | Where-Object { $_ -notmatch "warning|Note:|deprecat" } | ForEach-Object { Write-Output $_ }
if ($stubCode -ne 0) { throw "stub compile failed" }

# 2. real helper classes
$src = (Get-ChildItem -Recurse "$root\src" -Filter *.java).FullName
# Same as the stub compile above: keep javac's exit code separate from the
# pipeline so a deprecation Note is not mistaken for a build failure.
# $ErrorActionPreference is "Stop" for this script, and javac writes "Note:
# ... uses a deprecated API" to stderr, which PowerShell turns into a terminating
# error before the output can be filtered. Relax it for the compiler calls only.
$prevErrorAction = $ErrorActionPreference
$ErrorActionPreference = "Continue"
$srcOut = & javac -encoding UTF-8 -source 8 -target 8 -nowarn -bootclasspath $aj -cp "$b\stubs" -d "$b\classes" $src 2>&1
$srcCode = $LASTEXITCODE
$ErrorActionPreference = $prevErrorAction
$srcOut | Where-Object { $_ -notmatch "warning|Note:|deprecat" } | ForEach-Object { Write-Output $_ }
if ($srcCode -ne 0) { throw "helper compile failed" }

# 3. dex (only helper classes)
$classes = (Get-ChildItem -Recurse "$b\classes" -Filter *.class).FullName
& $d8 --release --min-api 26 --lib $aj --classpath "$b\stubs" --output "$b\dex" $classes
if ($LASTEXITCODE -ne 0) { throw "d8 failed" }

# 4. baksmali via apktool: assemble a container from the decoded tree, then put the
# new dex in it as classes2.dex. Assembling first is what removes the need for a
# prior release APK: `apktool b` works on the sources alone.
$container = Join-Path $b "tmp\container.apk"
java -jar $apktool b $decoded -o $container | Out-Null
if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $container)) {
    throw "container assembly failed"
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$z = [System.IO.Compression.ZipFile]::Open($container, 'Update')
$oldDex = $z.GetEntry('classes2.dex')
if ($oldDex) { $oldDex.Delete() }
[System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($z, "$b\dex\classes.dex", 'classes2.dex') | Out-Null
$z.Dispose()
java -jar $apktool d -r -f -o "$b\tmp\out" $container | Out-Null
if ($LASTEXITCODE -ne 0) { throw "baksmali failed" }

# 5. copy generated smali into the decoded tree (replacing previous copies)
$gen = "$b\tmp\out\smali_classes2"
$manifest = Join-Path $root "generated-smali.txt"
$previous = if (Test-Path $manifest) { @(Get-Content $manifest) } else { @() }
$generated = @()
$count = 0
foreach ($f in Get-ChildItem -Recurse $gen -Filter *.smali) {
    $rel = $f.FullName.Substring($gen.Length + 1)
    $generated += $rel
    $dst = Join-Path "$decoded\smali" $rel
    New-Item -ItemType Directory (Split-Path $dst) -Force | Out-Null
    Copy-Item $f.FullName $dst -Force
    $count++
}
if ($count -lt 1) { throw "No generated smali found" }
# Only remove classes that a previous successful build explicitly owned.
# Never prune decompiled app classes merely because a static scan missed a call.
$stale = @($previous | Where-Object { $_ -and $_ -notin $generated })
foreach ($rel in $stale) {
    if ($rel -notmatch '^com[\\/]gajae[\\/]teraboxhelper[\\/][^\\/]+\.smali$') {
        throw "Unexpected entry in generated smali manifest: $rel"
    }
    $dst = Join-Path "$decoded\smali" $rel
    if (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Force }
}
$generated | Sort-Object -Unique | Set-Content -Path $manifest -Encoding Ascii
Remove-Item -Recurse -Force "$b\tmp"
Write-Output "HELPERS_OK copied=$count stale_removed=$($stale.Count)"
