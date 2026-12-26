param([switch]$Offline)
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot
$web = Join-Path $root "quiz-management-system"
$vswhere = Join-Path ${env:ProgramFiles(x86)} "Microsoft Visual Studio\Installer\vswhere.exe"
$compiler = & $vswhere -latest -products * -find "MSBuild\Current\Bin\Roslyn\csc.exe" | Select-Object -First 1
if (!$compiler) { throw "Visual Studio C# compiler not found" }
$database = "QuizTest_" + [Guid]::NewGuid().ToString("N")
$exe = Join-Path $env:TEMP "$database.exe"
$sources = (Get-ChildItem "$web\Data\*.cs","$web\Security\*.cs","$web\Models\*.cs","$web\Services\*.cs").FullName
try {
    & $compiler /nologo "/out:$exe" /r:System.Configuration.dll /r:System.Data.DataSetExtensions.dll "$PSScriptRoot\WorkflowTests.cs" @sources
    if ($LASTEXITCODE) { throw "Compilation failed" }
    if ($Offline) {
        & $exe
    } else {
        "<configuration><connectionStrings><add name=""QuizDatabase"" connectionString=""Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=$database;Integrated Security=True;Connect Timeout=8"" /></connectionStrings></configuration>" | Set-Content "$exe.config" -Encoding UTF8
        & $exe "$root\database\setup.sql"
    }
    if ($LASTEXITCODE) { throw "Verification failed" }
} finally {
    Remove-Item -LiteralPath $exe,"$exe.config" -Force -ErrorAction SilentlyContinue
}
