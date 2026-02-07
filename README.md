# SystemCheck.ps1

**English follows German**

---

## Deutsch

**Beschreibung:**  
Dieses PowerShell-Skript erstellt einen Bericht über das aktuell verwendete System. Es zeigt Informationen zu CPU, RAM und GPU an und speichert die Ergebnisse in einer Textdatei. Es ist für Lernzwecke gedacht, um die Grundlagen von PowerShell zu erkunden.

**Autor:** Selim Kars  
**Startdatum:** 06. Februar 2026  

### Funktionsweise des Skripts Schritt für Schritt

1. **Erstellen einer Bericht-Datei**  
   - `$DateTime` speichert das aktuelle Datum und die Uhrzeit im Format `yyyy.MM.dd HH-mm`.  
   - `$ReportPath` definiert den Pfad, unter dem der Bericht gespeichert wird, inklusive Zeitstempel.

2. **Schreiben des Headers in die Datei**  
   - Das Datum und der Titel `System Check` werden als erste Zeile geschrieben.  
   - Eine Trennlinie `---------------------------` wird als optische Abgrenzung hinzugefügt.  
   - `Out-File` wird verwendet, um den Text in die Datei zu schreiben.

3. **CPU-Informationen auslesen**  
   - Mit `Get-CimInstance Win32_Processor` werden die CPU-Daten abgefragt.  
   - Der Name der CPU wird in die Bericht-Datei geschrieben.

4. **RAM-Informationen auslesen und Empfehlung**  
   - Die Gesamtspeicherkapazität wird mit `Get-CimInstance Win32_ComputerSystem` ermittelt.  
   - Bytes werden in Gigabyte umgerechnet (`[math]::Round($RAMBytes / 1GB)`).  
   - Falls der RAM kleiner als 16 GB ist, wird eine Empfehlung für ein Upgrade in die Datei geschrieben.

5. **GPU-Informationen auslesen**  
   - Mit `Get-CimInstance Win32_VideoController` werden die installierten Grafikkarten abgefragt.  
   - Jede gefundene GPU wird in die Bericht-Datei geschrieben.

**Besonderheiten:**  
- Das Skript zeigt die Grundlagen von PowerShell: Variablen, Cmdlets, Pipes, Formatierung und Bedingungsabfragen (`if`).  
- Die Ausgabe wird in einer separaten Textdatei mit Zeitstempel gespeichert, sodass mehrere Berichte erstellt werden können, ohne bestehende zu überschreiben.

---

## English

**Description:**  
This PowerShell script generates a report about the current system. It shows information about CPU, RAM, and GPU, and saves the results to a text file. The script is intended for learning purposes to explore basic PowerShell functionalities.

**Author:** Selim Kars  
**Start Date:** February 6th, 2026  

### How the script works, step by step

1. **Create a report file**  
   - `$DateTime` stores the current date and time in the format `yyyy.MM.dd HH-mm`.  
   - `$ReportPath` defines the file path for the report, including the timestamp.

2. **Write the header to the file**  
   - The date and the title `System Check` are written as the first line.  
   - A separator line `---------------------------` is added for clarity.  
   - `Out-File` is used to write the text to the file.

3. **Read CPU information**  
   - `Get-CimInstance Win32_Processor` retrieves the CPU data.  
   - The CPU name is written to the report file.

4. **Read RAM information and give recommendation**  
   - Total RAM is retrieved using `Get-CimInstance Win32_ComputerSystem`.  
   - Bytes are converted to gigabytes (`[math]::Round($RAMBytes / 1GB)`).  
   - If RAM is less than 16 GB, a recommendation for an upgrade is written to the file.

5. **Read GPU information**  
   - `Get-CimInstance Win32_VideoController` retrieves installed graphics cards.  
   - Each found GPU is written to the report file.

**Notes:**  
- The script demonstrates basic PowerShell concepts: variables, cmdlets, pipes, formatting, and conditional statements (`if`).  
- The output is saved in a separate text file with a timestamp, allowing multiple reports without overwriting previous ones.
