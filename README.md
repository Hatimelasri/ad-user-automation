# AD User Automation (PowerShell)

PowerShell-Skript zur automatisierten Benutzerverwaltung in Active Directory: Benutzer aus einer CSV-Datei anlegen, Gruppen zuweisen, Konten sperren, mit Logging und Fehlerbehandlung.

## Ziel
Wiederkehrende Admin-Aufgaben (neue Mitarbeiter anlegen, Abteilungen zuweisen, Konten sperren) per Skript statt per Klick erledigen: schneller, weniger Tippfehler, nachvollziehbar durch ein Protokoll.

## Lab-Umgebung
- Windows Server 2022 Standard Evaluation in VirtualBox (Host: 8 GB RAM, VM: 2 GB RAM, 2 CPUs)
- Domain Controller `DC01`, Domäne `lab.local`, feste IP, DNS auf dem Server selbst
- OU `Mitarbeiter` mit den Sicherheitsgruppen `GRP_Vertrieb`, `GRP_IT`, `GRP_Buchhaltung`

## Funktionen
- Benutzer aus CSV anlegen und der passenden Gruppe zuweisen (`Create`)
- Benutzer sperren (`Disable`)
- Prüfung auf bereits vorhandene Konten (keine Duplikate)
- Logdatei mit Zeitstempel und Log-Level (INFO, WARN, ERROR)
- Fehlerbehandlung mit try/catch
- Startpasswort wird zur Laufzeit abgefragt, keine Passwörter im Code
- Neue Benutzer müssen das Kennwort bei der ersten Anmeldung ändern

## Nutzung
1. `users.example.csv` nach `users.csv` kopieren und anpassen
2. PowerShell als Administrator öffnen, in den Projektordner wechseln
3. `.\Create-ADUsers.ps1` ausführen und das Startpasswort eingeben

Aufbau der CSV: `FirstName,LastName,Username,Group,Action` (Action: `Create` oder `Disable`)

## Tests
| Test | Ergebnis |
|---|---|
| Benutzer anlegen | 3 Benutzer in OU `Mitarbeiter`, richtige Gruppen |
| Duplikat-Test (zweiter Lauf) | `existiert bereits`, nichts doppelt angelegt |
| Sperr-Test (`Disable`) | Konto deaktiviert, `Enabled: False` |

## Screenshots

### Tests und Log
![Tests und Log](screenshots/01-tests-und-log.png)

### OU mit Benutzern und Gruppen
![OU und Gruppen](screenshots/02-ou-und-gruppen.png)

### Gruppenmitgliedschaft (Max Muster in GRP_IT)
![Mitglied von](screenshots/03-mitglied-von.png)

### Domäne
![Domäne](screenshots/04-ad-domain.png)

## Probleme und Lösungen
- **"Verzeichnisobjekt nicht gefunden":** Das Skript fand die OU `Mitarbeiter` nicht, weil ich statt einer OU und Gruppen versehentlich drei OUs angelegt hatte. Mit `Get-ADOrganizationalUnit` den Distinguished Name geprüft, OU und Gruppen korrekt angelegt, danach lief das Skript.
- **Großes I statt kleinem L im Benutzernamen:** Beim Abtippen entstand `Itest` statt `ltest`. Das Skript hat die CSV korrekt verarbeitet. Zeigt, wie wichtig exakte Eingaben sind.
- **Ausführungsrichtlinie:** `Set-ExecutionPolicy -Scope Process` gilt nur für die aktuelle Sitzung.

## Was ich gelernt habe
- Aufbau eines Active-Directory-Labs: Domain Controller, DNS, OU, Gruppen
- Warum ein DC eine statische IP braucht und DNS auf sich selbst zeigt
- Automatisierung mit PowerShell: `Import-Csv`, `New-ADUser`, `Add-ADGroupMember`, try/catch
- Strukturierte Fehlersuche anhand von Logs und Fehlermeldungen

## Geplante Erweiterungen
- `-WhatIf`-Modus für Probeläufe
- Zufällige Startpasswörter
- Windows-11-Client in die Domäne aufnehmen und Anmeldung testen
- Ordnerfreigabe nur für `GRP_IT`

*Alle Daten in diesem Repository sind erfunden.*
