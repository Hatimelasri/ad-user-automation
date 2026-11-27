param(
    [string]$CsvPath = ".\users.csv",
    [string]$LogPath = ".\logs\ad-import.log",
    [string]$OU      = "OU=Mitarbeiter,DC=lab,DC=local"
)

Import-Module ActiveDirectory
New-Item -ItemType Directory -Force -Path (Split-Path $LogPath) | Out-Null

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $line = "{0} [{1}] {2}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Level, $Message
    Add-Content -Path $LogPath -Value $line
    Write-Host $line
}

# Startpasswort wird abgefragt, nie in Datei oder Repo speichern
$password = Read-Host "Startpasswort" -AsSecureString

foreach ($u in Import-Csv $CsvPath) {
    try {
        switch ($u.Action) {
            "Create" {
                if (Get-ADUser -Filter "SamAccountName -eq '$($u.Username)'") {
                    Write-Log "Benutzer $($u.Username) existiert bereits" "WARN"
                    continue
                }
                New-ADUser -Name "$($u.FirstName) $($u.LastName)" `
                    -GivenName $u.FirstName -Surname $u.LastName `
                    -SamAccountName $u.Username `
                    -UserPrincipalName "$($u.Username)@lab.local" `
                    -Path $OU -AccountPassword $password `
                    -Enabled $true -ChangePasswordAtLogon $true
                Add-ADGroupMember -Identity $u.Group -Members $u.Username
                Write-Log "Benutzer $($u.Username) angelegt, Gruppe $($u.Group)"
            }
            "Disable" {
                Disable-ADAccount -Identity $u.Username
                Write-Log "Benutzer $($u.Username) gesperrt"
            }
            default { Write-Log "Unbekannte Aktion: $($u.Action)" "WARN" }
        }
    }
    catch {
        Write-Log "Fehler bei $($u.Username): $($_.Exception.Message)" "ERROR"
    }
}