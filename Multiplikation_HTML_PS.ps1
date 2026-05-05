# Multiplikationstabellen als HTML generieren

# HTML-Grundgerüst
$html = @"
<!DOCTYPE html>
<html lang='de'>
<head>
<meta charset='UTF-8'>
<title>Multiplikationstabellen</title>
<style>
    body { font-family: Arial; margin: 20px; }
    h2 { color: #2a7ae2; }
    table { border-collapse: collapse; margin-bottom: 25px; }
    td, th { border: 1px solid #ccc; padding: 6px 12px; text-align: center; }
    th { background-color: #f0f0f0; }
</style>
</head>
<body>
<h1>Multiplikationstabellen</h1>
"@

# Tabellen generieren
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

# HTML schließen
$html += @"
</body>
</html>
"@

# Datei speichern
$outputPath = "multiplikation.html"
$html | Out-File -Encoding UTF8 $outputPath

Write-Host "HTML-Datei wurde erstellt bzw. aktualisiert: $outputPath" -ForegroundColor Green
