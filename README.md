# AD User Automation (PowerShell)

Automatisches Anlegen und Sperren von Active-Directory-Benutzern aus einer CSV-Datei, inklusive Gruppenzuweisung und Logging.

## Lab
Windows Server 2022 (VirtualBox), Domäne lab.local, OU "Mitarbeiter", Gruppen GRP_Vertrieb, GRP_IT, GRP_Buchhaltung.

## Funktionen
- Benutzer aus CSV anlegen und Gruppen zuweisen
- Benutzer sperren
- Prüfung auf bereits vorhandene Konten
- Logdatei mit Zeitstempel und Fehlerbehandlung (try/catch)
- Passwortabfrage zur Laufzeit, keine Passwörter im Code

## Nutzung
1. users.example.csv nach users.csv kopieren
2. .\Create-ADUsers.ps1 in einer PowerShell mit Administratorrechten ausführen

Alle Daten in diesem Repository sind erfunden.
