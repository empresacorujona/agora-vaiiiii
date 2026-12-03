$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$pages = Get-ChildItem -LiteralPath $root -Filter '*.md' | Where-Object Name -Match '^\d{2}-' | Sort-Object Name
if ($pages.Count -ne 32) { throw "Esperadas 32 páginas Markdown; encontradas $($pages.Count)." }
$sections = foreach ($page in $pages) {
    $content = Get-Content -LiteralPath $page.FullName -Raw -Encoding utf8
    "<!-- PAGE $($page.BaseName) -->`n$content"
}
$markdown = $sections -join "`n`n---`n`n"
Set-Content -LiteralPath (Join-Path $root 'tcc.md') -Value $markdown -Encoding utf8

function Convert-Inline([string]$s) {
    $s = [System.Net.WebUtility]::HtmlEncode($s)
    $s = [regex]::Replace($s, '\*\*(.+?)\*\*', '<strong>$1</strong>')
    $s = [regex]::Replace($s, '\*(.+?)\*', '<em>$1</em>')
    $s = [regex]::Replace($s, '\[(.+?)\]\((https?://[^ )]+)\)', '<a href="$2">$1</a>')
    return $s
}
function Convert-Markdown([string]$md) {
    $out = [System.Collections.Generic.List[string]]::new()
    $paragraph = [System.Collections.Generic.List[string]]::new()
    $listOpen = $false
    foreach ($line in ($md -split "`r?`n")) {
        $t = $line.Trim()
        if (-not $t) {
            if ($paragraph.Count) { $out.Add('<p>' + (Convert-Inline ($paragraph -join ' ')) + '</p>'); $paragraph.Clear() }
            if ($listOpen) { $out.Add('</ul>'); $listOpen = $false }
            continue
        }
        if ($t -match '^<!-- PAGE ') { continue }
        if ($t -match '^#{1,6} ') {
            if ($paragraph.Count) { $out.Add('<p>' + (Convert-Inline ($paragraph -join ' ')) + '</p>'); $paragraph.Clear() }
            if ($listOpen) { $out.Add('</ul>'); $listOpen = $false }
            $level = [Math]::Min(6, ([regex]::Match($t, '^#+')).Length)
            $text = $t -replace '^#{1,6} ', ''
            $out.Add("<h$level>$(Convert-Inline $text)</h$level>")
            continue
        }
        if ($t -match '^[-*] ') {
            if ($paragraph.Count) { $out.Add('<p>' + (Convert-Inline ($paragraph -join ' ')) + '</p>'); $paragraph.Clear() }
            if (-not $listOpen) { $out.Add('<ul>'); $listOpen = $true }
            $out.Add('<li>' + (Convert-Inline ($t -replace '^[-*] ', '')) + '</li>')
            continue
        }
        if ($t -match '^---+$') { continue }
        $paragraph.Add($t)
    }
    if ($paragraph.Count) { $out.Add('<p>' + (Convert-Inline ($paragraph -join ' ')) + '</p>') }
    if ($listOpen) { $out.Add('</ul>') }
    return $out -join "`n"
}
$htmlPages = foreach ($page in $pages) {
    $raw = Get-Content -LiteralPath $page.FullName -Raw -Encoding utf8
    '<section class="page">' + (Convert-Markdown $raw) + '</section>'
}
$html = @'
<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><title>OwlConvenial — Trabalho de Conclusão</title>
<style>
@page{size:A4;margin:2.5cm 2cm 2cm 3cm}
*{box-sizing:border-box}body{font-family:Arial,"Liberation Sans",sans-serif;font-size:11pt;line-height:1.5;color:#17251e;margin:0}
.page{min-height:24.2cm;position:relative;overflow:visible;page-break-after:always;break-after:page}
.page:last-child{page-break-after:auto;break-after:auto}
h1{font-size:18pt;line-height:1.2;text-align:center;color:#205b43;margin:0 0 18pt}
h2{font-size:14pt;line-height:1.25;color:#205b43;margin:0 0 12pt}h3{font-size:12pt;color:#286c50;margin:14pt 0 6pt}
p{margin:0 0 9pt;text-align:justify;text-indent:1.25cm}ul{margin:3pt 0 10pt 1cm;padding-left:14pt}li{margin:0 0 5pt;text-align:justify}a{color:#205b43;text-decoration:none}
.center{text-align:center;text-indent:0}.small{font-size:9pt}.cover{display:flex;flex-direction:column;justify-content:space-between;text-align:center;height:100%}.cover p{text-align:center;text-indent:0}
</style></head><body>
'@ + ($htmlPages -join "`n") + '</body></html>'
Set-Content -LiteralPath (Join-Path $root 'tcc.html') -Value $html -Encoding utf8
$chrome = 'C:\Program Files\Google\Chrome\Application\chrome.exe'
if (-not (Test-Path -LiteralPath $chrome)) { throw 'Chrome não encontrado para a exportação do PDF.' }
$pdfPath = Join-Path $root 'OwlConvenial_TCC.pdf'
$fileUrl = ([System.Uri](Join-Path $root 'tcc.html')).AbsoluteUri
$profile = Join-Path $env:TEMP ('owlconvenial-tcc-' + [guid]::NewGuid().ToString('N'))
$null = & $chrome --headless=new --no-sandbox --disable-gpu --disable-dev-shm-usage --no-first-run --disable-extensions --no-default-browser-check "--user-data-dir=$profile" --no-pdf-header-footer "--print-to-pdf=$pdfPath" $fileUrl 2>&1
if (-not (Test-Path -LiteralPath $pdfPath)) { throw 'Chrome não criou o arquivo PDF.' }
$pdfBytes = [System.IO.File]::ReadAllBytes($pdfPath)
$pdfText = [System.Text.Encoding]::ASCII.GetString($pdfBytes)
$pdfPageCount = ([regex]::Matches($pdfText, '/Type\s*/Page(?!s)\b')).Count
if ($pdfPageCount -ne $pages.Count) { throw "O PDF tem $pdfPageCount páginas; eram esperadas $($pages.Count)." }
Write-Output "Markdown: $((Join-Path $root 'tcc.md'))"
Write-Output "PDF: $pdfPath"
Write-Output "Páginas verificadas: $pdfPageCount"
