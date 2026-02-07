<#
Das hier ist ein Skript, bei dem am Ende ausgegeben wird, was für ein System ich habe,
hiermit möchte ich mir PowerShell im generellen mal anschauen und, auch wenn nur die basics, ein bisschen lernen.

This is a script which is supoosed to show what kind off system I use, 
I am currently creating this for the purpose of seeing what PowerShell is like and how it's used, so that I can learn more about PowerShell.
#>

<# 
AUTHOR: Selim Kars
File: SystemCheck.ps1
Start Date: 06th Feburary 2026
#>


#Create report-file
$DateTime = Get-Date -Format "yyyy.MM.dd HH-mm"
$ReportPath = "C:\Powershell-scripts\SystemCheck\REPsystemChecker\reports\{$DateTime}_SystemReport.txt" 

#Write file-Header
"$DateTime - System Check" | Out-File $ReportPath
"---------------------------" | Out-File $ReportPath -Append


#Get CPU information
$CPU = Get-CimInstance Win32_Processor

"CPU: $($CPU.Name)" | Out-File $ReportPath -Append
"" | Out-File $ReportPath -Append

#Get Ram information
$RAMBytes = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
$RAMGB = [math]::Round($RAMBytes / 1GB)

"RAM: $RAMGB GB installiert"| Out-File $ReportPath -Append

#Suggest upgrade if less than 16 GB of RAM
if ($RAMGB -lt 16) {
    "Empfehlung: RAM-Upgrade auf mindestens 16 GB empfohlen" | Out-File $ReportPath -Append
}

"" | Out-File $ReportPath -Append

#Get GPU information
$GPU = Get-CimInstance Win32_VideoController

foreach ($g in $GPU) {
    "GPU: $($g.Name)" | Out-File $ReportPath -Append
}
