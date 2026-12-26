param([Parameter(Mandatory)][ValidateLength(1,255)][string]$Username)
$ErrorActionPreference = "Stop"
$web = Join-Path (Split-Path $PSScriptRoot) "quiz-management-system"
Add-Type -Path "$web\Security\PasswordHasher.cs"
$config = [xml](Get-Content "$web\Web.config" -Raw)
$settings = $config.configuration.connectionStrings.add | Where-Object name -eq "QuizDatabase"
$connection = New-Object System.Data.SqlClient.SqlConnection $settings.connectionString
try {
    $connection.Open()
    $command = $connection.CreateCommand()
    $command.CommandText = "SELECT COL_LENGTH('dbo.users','password_hash')"
    if ($command.ExecuteScalar() -is [DBNull]) { throw "Run setup.sql for a fresh database or complete the existing account migration first." }
    $password = Read-Host "Administrator password" -AsSecureString
    if ($password.Length -gt 255 -or $password.Length -eq 0) { throw "Enter 1 to 255 characters." }
    $credential = New-Object System.Net.NetworkCredential $Username,$password
    $hash = [QuizManagementSystem.Security.PasswordHasher]::Hash($credential.Password)
    $command.CommandText = "INSERT INTO dbo.users (username,password_hash,is_admin) SELECT @name,@hash,1 WHERE NOT EXISTS (SELECT 1 FROM dbo.users WITH (UPDLOCK,HOLDLOCK) WHERE username=@name)"
    $command.Parameters.Add("@name", [System.Data.SqlDbType]::VarChar, 255).Value = $Username
    $command.Parameters.Add("@hash", [System.Data.SqlDbType]::VarChar, 255).Value = $hash
    if ($command.ExecuteNonQuery() -ne 1) { throw "That username already exists." }
    Write-Output "Administrator created."
} finally {
    $connection.Dispose()
}
