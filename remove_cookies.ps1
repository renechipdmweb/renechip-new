
$files = Get-ChildItem -Recurse -Filter *.html | Select-String -Pattern "cookielaw" | Select-Object -Property Path -Unique | ForEach-Object { $_.Path }

foreach ($file in $files) {
    Write-Host "Processing $file"
    $content = Get-Content -Path $file -Raw
    
    # regexes to remove the script blocks and comments
    # pattern 1: full block in head
    $pattern1 = '(?s)\s*<!--\s*OneTrust Cookies Consent Notice start .*?OneTrust Cookies Consent Notice end .*?-->'
    $content = $content -replace $pattern1, ''
    
    # pattern 2: loose script tags if comments are missing or different
    $pattern2 = '(?s)\s*<script[^>]*src="https://cdn\.cookielaw\.org/.*?/script>'
    $content = $content -replace $pattern2, ''
    
    # pattern 3: OptanonWrapper function scripts
    $pattern3 = '(?s)\s*<script[^>]*>\s*function OptanonWrapper\(\)\s*\{[^\}]*\}\s*</script>'
    $content = $content -replace $pattern3, ''
    
    # pattern 4: remaining OneTrust comments
    $pattern4 = '(?s)\s*<!--\s*OneTrust Cookies Consent Notice end\s*-->'
    $content = $content -replace $pattern4, ''

    Set-Content -Path $file -Value $content -NoNewline
}
