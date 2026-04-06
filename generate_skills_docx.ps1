$ErrorActionPreference = 'Stop'

$outDir = 'C:\Users\innov\Desktop\Soaltee\output\doc'
$tmpDir = 'C:\Users\innov\Desktop\Soaltee\tmp\docs\skills_docx'
$outFile = Join-Path $outDir 'codex_skills_list.docx'

$skills = @(
  @{ Name = 'doc'; Path = 'C:\Users\innov\.codex\skills\doc\SKILL.md' },
  @{ Name = 'imagegen'; Path = 'C:\Users\innov\.codex\skills\imagegen\SKILL.md' },
  @{ Name = 'openai-docs'; Path = 'C:\Users\innov\.codex\skills\openai-docs\SKILL.md' },
  @{ Name = 'pdf'; Path = 'C:\Users\innov\.codex\skills\pdf\SKILL.md' },
  @{ Name = 'playwright'; Path = 'C:\Users\innov\.codex\skills\playwright\SKILL.md' },
  @{ Name = 'playwright-interactive'; Path = 'C:\Users\innov\.codex\skills\playwright-interactive\SKILL.md' },
  @{ Name = 'screenshot'; Path = 'C:\Users\innov\.codex\skills\screenshot\SKILL.md' },
  @{ Name = 'security-best-practices'; Path = 'C:\Users\innov\.codex\skills\security-best-practices\SKILL.md' },
  @{ Name = 'security-threat-model'; Path = 'C:\Users\innov\.codex\skills\security-threat-model\SKILL.md' },
  @{ Name = 'spreadsheet'; Path = 'C:\Users\innov\.codex\skills\spreadsheet\SKILL.md' },
  @{ Name = 'imagegen (system)'; Path = 'C:\Users\innov\.codex\skills\.system\imagegen\SKILL.md' },
  @{ Name = 'openai-docs (system)'; Path = 'C:\Users\innov\.codex\skills\.system\openai-docs\SKILL.md' },
  @{ Name = 'plugin-creator'; Path = 'C:\Users\innov\.codex\skills\.system\plugin-creator\SKILL.md' },
  @{ Name = 'skill-creator'; Path = 'C:\Users\innov\.codex\skills\.system\skill-creator\SKILL.md' },
  @{ Name = 'skill-installer'; Path = 'C:\Users\innov\.codex\skills\.system\skill-installer\SKILL.md' }
)

function Escape-Xml([string]$text) {
  return [System.Security.SecurityElement]::Escape($text)
}

function Paragraph([string]$text, [switch]$Bold) {
  $escaped = Escape-Xml $text
  if ($Bold) {
    return "<w:p><w:r><w:rPr><w:b/></w:rPr><w:t xml:space=`"preserve`">$escaped</w:t></w:r></w:p>"
  }
  return "<w:p><w:r><w:t xml:space=`"preserve`">$escaped</w:t></w:r></w:p>"
}

function Spacer() {
  return "<w:p/>"
}

New-Item -ItemType Directory -Force -Path $outDir | Out-Null
if (Test-Path $tmpDir) {
  Remove-Item -LiteralPath $tmpDir -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $tmpDir '_rels') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $tmpDir 'word') | Out-Null

$contentTypes = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml" ContentType="application/xml"/>
  <Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>
</Types>
'@
Set-Content -LiteralPath (Join-Path $tmpDir '[Content_Types].xml') -Value $contentTypes -Encoding UTF8

$rels = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>
</Relationships>
'@
Set-Content -LiteralPath (Join-Path $tmpDir '_rels\.rels') -Value $rels -Encoding UTF8

$body = @()
$body += Spacer

$document = @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:document xmlns:wpc="http://schemas.microsoft.com/office/word/2010/wordprocessingCanvas"
  xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
  xmlns:o="urn:schemas-microsoft-com:office:office"
  xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"
  xmlns:m="http://schemas.openxmlformats.org/officeDocument/2006/math"
  xmlns:v="urn:schemas-microsoft-com:vml"
  xmlns:wp14="http://schemas.microsoft.com/office/word/2010/wordprocessingDrawing"
  xmlns:wp="http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing"
  xmlns:w10="urn:schemas-microsoft-com:office:word"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  xmlns:w14="http://schemas.microsoft.com/office/word/2010/wordml"
  xmlns:wpg="http://schemas.microsoft.com/office/word/2010/wordprocessingGroup"
  xmlns:wpi="http://schemas.microsoft.com/office/word/2010/wordprocessingInk"
  xmlns:wne="http://schemas.microsoft.com/office/word/2006/wordml"
  xmlns:wps="http://schemas.microsoft.com/office/word/2010/wordprocessingShape"
  mc:Ignorable="w14 wp14">
  <w:body>
    $($body -join "`r`n    ")
    <w:sectPr>
      <w:pgSz w:w="12240" w:h="15840"/>
      <w:pgMar w:top="1440" w:right="1440" w:bottom="1440" w:left="1440" w:header="708" w:footer="708" w:gutter="0"/>
      <w:cols w:space="708"/>
      <w:docGrid w:linePitch="360"/>
    </w:sectPr>
  </w:body>
</w:document>
"@
Set-Content -LiteralPath (Join-Path $tmpDir 'word\document.xml') -Value $document -Encoding UTF8

if (Test-Path $outFile) {
  Remove-Item -LiteralPath $outFile -Force
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($tmpDir, $outFile)

Write-Output $outFile
