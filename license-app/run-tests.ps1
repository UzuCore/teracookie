# Builds the Java helpers, then compiles and runs the standalone tests.
# ASCII only: PowerShell 5.1 reads BOM-less UTF-8 as ANSI and breaks Korean.
#
# Usage: powershell -ExecutionPolicy Bypass -File run-tests.ps1
$ErrorActionPreference = "Stop"

$root = $PSScriptRoot
$sdk  = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { Join-Path $env:LOCALAPPDATA "Android\Sdk" }
$aj   = "$sdk\platforms\android-35\android.jar"
$b    = "$root\build"

& powershell -ExecutionPolicy Bypass -File "$root\build-helpers.ps1"
if ($LASTEXITCODE -ne 0) { throw "build-helpers failed" }

New-Item -ItemType Directory -Force "$b\tests" | Out-Null
$tests = (Get-ChildItem -Recurse "$root\test" -Filter *.java).FullName
$priorErrorAction = $ErrorActionPreference
$ErrorActionPreference = "Continue"
$testOut = & javac -encoding UTF-8 -source 8 -target 8 -nowarn -bootclasspath $aj `
    -cp "$b\classes;$b\stubs" -d "$b\tests" $tests 2>&1
$testCode = $LASTEXITCODE
$ErrorActionPreference = $priorErrorAction
$testOut | Where-Object { $_ -notmatch "warning|Note:|deprecat" } | ForEach-Object { Write-Output $_ }
if ($testCode -ne 0) { throw "test compile failed" }

$cp = "$b\tests;$b\classes;$b\stubs;$aj"
java -cp $cp com.gajae.teraboxhelper.AnrLabelTest
if ($LASTEXITCODE -ne 0) { throw "AnrLabelTest failed" }

java -cp $cp com.gajae.teraboxhelper.StageLedgerTest
if ($LASTEXITCODE -ne 0) { throw "StageLedgerTest failed" }

java -cp $cp com.gajae.teraboxhelper.AdBudgetTest
if ($LASTEXITCODE -ne 0) { throw "AdBudgetTest failed" }

java -cp $cp com.gajae.teraboxhelper.AccountKeyTest
if ($LASTEXITCODE -ne 0) { throw "AccountKeyTest failed" }

java -cp $cp com.gajae.teraboxhelper.PerfProfilerTest
if ($LASTEXITCODE -ne 0) { throw "PerfProfilerTest failed" }

java -cp $cp com.gajae.teraboxhelper.AdTimingPolicyTest
if ($LASTEXITCODE -ne 0) { throw "AdTimingPolicyTest failed" }

java -cp $cp com.gajae.teraboxhelper.CaptureRequestGateTest
if ($LASTEXITCODE -ne 0) { throw "CaptureRequestGateTest failed" }

java -cp $cp com.gajae.teraboxhelper.StageLedgerCodecTest
if ($LASTEXITCODE -ne 0) { throw "StageLedgerCodecTest failed" }

java -cp $cp com.gajae.teraboxhelper.ServiceHandleTest
if ($LASTEXITCODE -ne 0) { throw "ServiceHandleTest failed" }

java -cp $cp com.gajae.teraboxhelper.ScreenClassifierTest
if ($LASTEXITCODE -ne 0) { throw "ScreenClassifierTest failed" }

java -cp $cp com.gajae.teraboxhelper.AdPatternTraceTest
if ($LASTEXITCODE -ne 0) { throw "AdPatternTraceTest failed" }

java -cp $cp com.gajae.teraboxhelper.AdCloseControllerTest
if ($LASTEXITCODE -ne 0) { throw "AdCloseControllerTest failed" }

java -cp $cp com.gajae.teraboxhelper.MBridgeSkipCloseTest
if ($LASTEXITCODE -ne 0) { throw "MBridgeSkipCloseTest failed" }

java -cp $cp com.gajae.teraboxhelper.VunglePixelGateTest
if ($LASTEXITCODE -ne 0) { throw "VunglePixelGateTest failed" }

java -cp $cp com.gajae.teraboxhelper.TimeoutRecoveryPolicyTest
if ($LASTEXITCODE -ne 0) { throw "TimeoutRecoveryPolicyTest failed" }

java -cp $cp com.gajae.teraboxhelper.HandoverDecisionRealTest
if ($LASTEXITCODE -ne 0) { throw "HandoverDecisionRealTest failed" }
java -cp $cp com.gajae.teraboxhelper.AdCountdownProbeTest
if ($LASTEXITCODE -ne 0) { throw "AdCountdownProbeTest failed" }

Write-Output "TESTS_OK"
