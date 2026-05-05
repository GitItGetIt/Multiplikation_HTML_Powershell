# Multiplikationstabellen – HTML-Generator mit PowerShell

Dieses Projekt erzeugt Multiplikationstabellen als HTML-Datei.  
Die Tabellen werden dynamisch mit PowerShell generiert und in einer formatierten HTML-Struktur ausgegeben.  
Das Projekt zeigt, wie man mit PowerShell einfache HTML-Reports erstellt – inklusive CSS, Tabellen und automatischer Dateiausgabe.

## Screenshot
![screenshot_Multiplikation_HTML_PS](screenshot_Multiplikation_HTML_PS.png)

## Features
- Dynamische Generierung von Multiplikationstabellen (1–10)
- Ausgabe als HTML-Datei
- Eingebettetes CSS für saubere Darstellung
- Automatische Erstellung bzw. Aktualisierung der HTML-Datei
- Klar strukturierter, leicht verständlicher PowerShell-Code

## Ausführen

PowerShell öffnen und im Projektordner folgendes ausführen:

```powershell
.\Multiplikation_HTML.ps1
```

Die Datei **multiplikation.html** wird im selben Ordner erstellt bzw. aktualisiert.

## Code-Auszug

```powershell
foreach ($i in 1..10) {
    $html += "<h2>Multiplikation mit $i</h2>"
    $html += "<table>"
    $html += "<tr><th>Rechnung</th><th>Ergebnis</th></tr>"

    foreach ($j in 1..10) {
        $result = $i * $j
        $html += "<tr><td>$i × $j</td><td>$result</td></tr>"
    }

    $html += "</table>"
}
```

## Voraussetzungen
- Windows
- PowerShell 5 oder höher
- Ein beliebiger Webbrowser (zum Öffnen der HTML-Datei)

## Zweck des Projekts
Demonstration der HTML-Generierung mit PowerShell, inklusive dynamischer Tabellen, CSS-Formatierung und automatischer Dateiausgabe.
