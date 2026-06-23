
$path = "c:\project\www.cyient.com\index.html"
$content = Get-Content -Path $path -Raw
$content = $content -replace ' style=""', ''
Set-Content -Path $path -Value $content -NoNewline
