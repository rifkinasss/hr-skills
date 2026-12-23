$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$deployment = Join-Path $root 'deployment\copilot-agent-builder'
$sourceRoot = Join-Path $root 'skills'
$packageRoot = Join-Path $deployment 'skill-packages'
$zipRoot = Join-Path $deployment 'packages'
$manifestPath = Join-Path $deployment 'manifest.md'
$masterTemplate = Join-Path $root 'knowledge\template\Recruitment_Workbook_Template_v1.0.xlsx'
$masterRegister = Join-Path $root 'knowledge\template\Recruitment_Register_Template_v1.0.xlsx'
$masterLearningRecord = Join-Path $root 'knowledge\template\Learning_Record_Template_v1.0.docx'
$errors = [System.Collections.Generic.List[string]]::new()

function Add-Finding([string]$Message) { $script:errors.Add($Message) }

function Read-StrictUtf8([string]$Path) {
    $encoding = [System.Text.UTF8Encoding]::new($false, $true)
    return $encoding.GetString([System.IO.File]::ReadAllBytes($Path))
}

function Read-SkillFrontMatter([string]$Path) {
    try { $text = Read-StrictUtf8 $Path }
    catch { Add-Finding "UTF-8 strict tidak valid: $Path ($($_.Exception.Message))"; return @{ Top = @{}; Meta = @{} } }
    $match = [regex]::Match($text, '(?s)\A---\r?\n(.*?)\r?\n---(?:\r?\n|$)')
    if (-not $match.Success) { Add-Finding "Frontmatter tidak ditemukan/tertutup: $Path"; return @{ Top = @{}; Meta = @{} } }
    $top = @{}
    $meta = @{}
    $inMetadata = $false
    foreach ($line in ($match.Groups[1].Value -split '\r?\n')) {
        if ($line -match '^metadata:\s*$') { $inMetadata = $true; continue }
        if ($line -match '^\s*$' -or $line -match '^\s*#') { continue }
        if ($line -match '^(\s*)([A-Za-z0-9_-]+):\s*(.*?)\s*$') {
            $indent = $Matches[1]
            $key = $Matches[2]
            $value = $Matches[3].Trim().Trim('"').Trim("'")
            if ($indent.Length -gt 0 -and $inMetadata) {
                if ($meta.ContainsKey($key)) { Add-Finding "Metadata duplikat '$key': $Path" }
                $meta[$key] = $value
            } elseif ($indent.Length -eq 0) {
                $inMetadata = $false
                if ($top.ContainsKey($key)) { Add-Finding "Atribut frontmatter duplikat '$key': $Path" }
                $top[$key] = $value
            }
        } elseif (-not [char]::IsWhiteSpace($line[0])) { Add-Finding "Baris frontmatter tidak dikenali: $Path :: $line" }
    }
    foreach ($key in @('name', 'description')) { if (-not $top.ContainsKey($key)) { Add-Finding "Frontmatter tidak memiliki '$key': $Path" } }
    foreach ($key in @('id', 'versi', 'bahasa', 'kategori', 'tahapan', 'dependensi', 'skill_berikutnya', 'kendali_manusia')) {
        if (-not $meta.ContainsKey($key)) { Add-Finding "Metadata tidak memiliki '$key': $Path" }
    }
    return @{ Top = $top; Meta = $meta }
}

function Get-CodeValues([string]$Text) { return [regex]::Matches($Text, '`([^`]+)`') | ForEach-Object { $_.Groups[1].Value } }
function Get-Sha256([byte[]]$Bytes) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($sha.ComputeHash($Bytes)) }
    finally { $sha.Dispose() }
}

$sourceDirs = @(Get-ChildItem -LiteralPath $sourceRoot -Directory | Sort-Object Name)
$packageDirs = @(Get-ChildItem -LiteralPath $packageRoot -Directory | Sort-Object Name)
if ($sourceDirs.Count -ne 12) { Add-Finding "Folder Logical Skills: $($sourceDirs.Count), diharapkan 12" }
if ($packageDirs.Count -ne 8) { Add-Finding "Folder Deployment Packages: $($packageDirs.Count), diharapkan 8" }

$sourceById = @{}
$sourceNames = @{}
foreach ($directory in $sourceDirs) {
    $path = Join-Path $directory.FullName 'SKILL.md'
    $fm = Read-SkillFrontMatter $path
    $id = $fm.Meta['id']
    $name = $fm.Top['name']
    if ($sourceById.ContainsKey($id)) { Add-Finding "Duplicate Logical Skill ID: $id" }
    $sourceById[$id] = @{ Path = $path; Top = $fm.Top; Meta = $fm.Meta }
    if ($sourceNames.ContainsKey($name)) { Add-Finding "Duplicate source metadata name: $name" }
    $sourceNames[$name] = $id
    if ($name -ne $directory.Name) { Add-Finding "Source name/folder mismatch: $($directory.Name) != $name" }
    if ($id -notmatch '^SK-\d{2}$') { Add-Finding "Logical ID tidak valid: $id" }
}

$packageById = @{}
$platformNames = @{}
foreach ($directory in $packageDirs) {
    $path = Join-Path $directory.FullName 'SKILL.md'
    $fm = Read-SkillFrontMatter $path
    $id = $fm.Meta['id']
    $name = $fm.Top['name']
    if ($packageById.ContainsKey($id)) { Add-Finding "Duplicate Deployment ID: $id" }
    $packageById[$id] = @{ Path = $path; Top = $fm.Top; Meta = $fm.Meta; Directory = $directory }
    if ($platformNames.ContainsKey($name)) { Add-Finding "Duplicate platform metadata name: $name" }
    $platformNames[$name] = $id
    if ($name -ne $directory.Name) { Add-Finding "Package name/folder mismatch: $($directory.Name) != $name" }
    if ($id -notmatch '^DS-\d{2}$') { Add-Finding "Deployment ID tidak valid: $id" }
}

$registryRows = @{}
$inRegistry = $false
$manifestText = Read-StrictUtf8 $manifestPath
foreach ($line in ($manifestText -split '\r?\n')) {
    if ($line.Trim() -eq '## Canonical Skill Registry') { $inRegistry = $true; continue }
    if ($inRegistry -and $line -match '^## ') { break }
    if ($inRegistry -and $line -match '^\| SK-') {
        $cells = @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        if ($cells.Count -ne 6 -or $cells[0] -notmatch '^(SK-\d{2})\s*-') { Add-Finding "Baris registry harus memiliki enam kolom: $line"; continue }
        $id = $Matches[1]
        if ($registryRows.ContainsKey($id)) { Add-Finding "Duplicate ID dalam registry: $id" }
        $registryRows[$id] = $cells
    }
}
if (-not $inRegistry) { Add-Finding 'Section Canonical Skill Registry tidak ditemukan' }
if ($registryRows.Count -ne 12) { Add-Finding "Registry memuat $($registryRows.Count) skill; diharapkan 12" }

$expectedMap = @{
    'SK-00'='DS-01'; 'SK-01'='DS-02'; 'SK-02'='DS-02'; 'SK-03'='DS-03'; 'SK-04'='DS-03'; 'SK-05'='DS-03'
    'SK-06'='DS-04'; 'SK-07'='DS-05'; 'SK-08'='DS-06'; 'SK-09'='DS-07'; 'SK-10'='DS-08'; 'SK-11'='DS-08'
}
$registryPlatformNames = @{}
foreach ($id in $registryRows.Keys) {
    $cells = $registryRows[$id]
    if (-not $sourceById.ContainsKey($id)) { Add-Finding "Registry menunjuk Logical Skill tidak ada: $id"; continue }
    $source = $sourceById[$id]
    $sourceText = Read-StrictUtf8 $source.Path
    $sourceHeading = [regex]::Match($sourceText, '(?m)^# SK-\d{2} - (.+)$').Groups[1].Value.Trim()
    $registryBusinessName = [regex]::Replace($cells[0], '^SK-\d{2}\s*-\s*', '')
    if (-not $sourceHeading -or $registryBusinessName -ne $sourceHeading) { Add-Finding "Nama bisnis kanonis berbeda dari judul source: $id" }
    $sourceTokens = @(Get-CodeValues $cells[1])
    if ($sourceTokens.Count -lt 3) { Add-Finding "Source registry tidak lengkap: $id"; continue }
    if ($sourceTokens[0] -ne (Split-Path $source.Path -Parent | Split-Path -Leaf) -or $sourceTokens[1] -ne $source.Top['name'] -or $sourceTokens[2] -ne $source.Meta['versi']) {
        Add-Finding "Drift source registry/frontmatter: $id"
    }
    $deploymentId = [regex]::Match($cells[2], 'DS-\d{2}').Value
    $packageTokens = @(Get-CodeValues $cells[2])
    if (-not $deploymentId -or $packageTokens.Count -lt 2) { Add-Finding "Deployment registry tidak lengkap: $id"; continue }
    $platformName = $packageTokens[0]
    $registryPlatformNames[$platformName] = $true
    if ($deploymentId -ne $expectedMap[$id]) { Add-Finding "Mapping deployment salah: $id -> $deploymentId" }
    if (-not $packageById.ContainsKey($deploymentId)) { Add-Finding "Deployment ID tidak ditemukan: $id -> $deploymentId"; continue }
    $package = $packageById[$deploymentId]
    if ($platformName -ne $package.Top['name'] -or $packageTokens[1] -ne $package.Meta['versi']) { Add-Finding "Drift platform name/versi registry: $id -> $deploymentId" }
    if ($package.Directory.Name -ne $platformName) { Add-Finding "Nama platform tidak sama dengan folder: $deploymentId" }
    $sourceLocation = "$($source.Path.Substring($root.Length + 1).Replace('\','/'))"
    if ($cells[5] -notmatch [regex]::Escape($sourceLocation)) { Add-Finding "Lokasi source salah/tidak ada di registry: $id" }
}
if ($packageById.Count -ne 8 -or $registryPlatformNames.Count -ne 8) { Add-Finding 'Registry harus memetakan tepat delapan paket/nama platform unik' }
$referenceCounts = @{}
foreach ($directory in $packageDirs) {
    $referenceDir = Join-Path $directory.FullName 'references'
    if (-not (Test-Path -LiteralPath $referenceDir -PathType Container)) { continue }
    foreach ($reference in Get-ChildItem -LiteralPath $referenceDir -Filter 'SK-*.md' -File) {
        $fm = Read-SkillFrontMatter $reference.FullName
        $id = $fm.Meta['id']
        if (-not $sourceById.ContainsKey($id)) { Add-Finding "Referensi logical yatim: $($reference.FullName) -> $id"; continue }
        if ($referenceCounts.ContainsKey($id)) { Add-Finding "Referensi logical duplikat dalam paket: $id" }
        $referenceCounts[$id] = $true
        if ((Get-FileHash -Algorithm SHA256 -LiteralPath $reference.FullName).Hash -ne (Get-FileHash -Algorithm SHA256 -LiteralPath $sourceById[$id].Path).Hash) {
            Add-Finding "Salinan logical skill berbeda dari sumber: $id ($($directory.Name))"
        }
    }
}
if (-not (Test-Path -LiteralPath $masterTemplate -PathType Leaf)) {
    Add-Finding "Master Template resmi tidak ditemukan: $masterTemplate"
} else {
    $masterHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $masterTemplate).Hash
    foreach ($packageName in @('05-persiapan-wawancara', '06-evaluasi-wawancara')) {
        $resource = Join-Path (Join-Path (Join-Path $packageRoot $packageName) 'references') 'Recruitment_Workbook_Template_v1.0.xlsx'
        if (-not (Test-Path -LiteralPath $resource -PathType Leaf)) {
            Add-Finding "Resource Master Template tidak ditemukan: $packageName/references/Recruitment_Workbook_Template_v1.0.xlsx"
        } elseif ((Get-FileHash -Algorithm SHA256 -LiteralPath $resource).Hash -ne $masterHash) {
            Add-Finding "SHA-256 resource workbook tidak sama dengan Master Template: $packageName"
        }
    }
}
foreach ($check in @(
    @{ Master = $masterRegister; Packages = @('01-persiapan-rekrutmen', '08-pengelolaan-dan-pembelajaran-rekrutmen'); Name = 'Recruitment_Register_Template_v1.0.xlsx' },
    @{ Master = $masterLearningRecord; Packages = @('08-pengelolaan-dan-pembelajaran-rekrutmen'); Name = 'Learning_Record_Template_v1.0.docx' }
)) {
    if (-not (Test-Path -LiteralPath $check.Master -PathType Leaf)) {
        Add-Finding "Master template tidak ditemukan: $($check.Master)"
        continue
    }
    $masterHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $check.Master).Hash
    foreach ($packageName in $check.Packages) {
        $resource = Join-Path (Join-Path (Join-Path $packageRoot $packageName) 'references') $check.Name
        if (-not (Test-Path -LiteralPath $resource -PathType Leaf)) {
            Add-Finding "Resource template tidak ditemukan: $packageName/references/$($check.Name)"
        } elseif ((Get-FileHash -Algorithm SHA256 -LiteralPath $resource).Hash -ne $masterHash) {
            Add-Finding "SHA-256 resource tidak sama dengan master $($check.Name): $packageName"
        }
    }
}
$generator = Join-Path $sourceRoot 'sk-07-persiapan-wawancara\scripts\buat_workbook.py'
$generatorCopy = Join-Path $packageRoot '05-persiapan-wawancara\scripts\buat_workbook.py'
if (-not (Test-Path -LiteralPath $generator -PathType Leaf) -or -not (Test-Path -LiteralPath $generatorCopy -PathType Leaf)) {
    Add-Finding 'Skrip buat_workbook.py tidak ditemukan pada SK-07 atau DS-05'
} elseif ((Get-FileHash -Algorithm SHA256 -LiteralPath $generator).Hash -ne (Get-FileHash -Algorithm SHA256 -LiteralPath $generatorCopy).Hash) {
    Add-Finding 'Skrip buat_workbook.py pada DS-05 berbeda dari sumber SK-07'
}
if ($referenceCounts.Count -ne 12) { Add-Finding "Referensi skill dalam paket: $($referenceCounts.Count)/12" }
$knowledge = @(Get-ChildItem -LiteralPath (Join-Path $root 'knowledge') -Recurse -File)
foreach ($directory in $packageDirs) {
    $entryText = Read-StrictUtf8 (Join-Path $directory.FullName 'SKILL.md')
    if ($entryText.Length -ge 8000) { Add-Finding "Instruksi paket terlalu panjang: $($directory.Name)" }
    foreach ($link in [regex]::Matches($entryText, '\]\((references/[^)]+)\)')) {
        if (-not (Test-Path -LiteralPath (Join-Path $directory.FullName $link.Groups[1].Value) -PathType Leaf)) {
            Add-Finding "Tautan referensi tidak ditemukan: $($directory.Name)/$($link.Groups[1].Value)"
        }
    }
    foreach ($file in Get-ChildItem (Join-Path $directory.FullName 'references') -File) {
        if ($file.Name -like 'SK-*.md') { continue }
        $source = @($knowledge | Where-Object Name -eq $file.Name)
        if ($source.Count -ne 1 -or (Get-FileHash -LiteralPath $source[0].FullName).Hash -ne (Get-FileHash -LiteralPath $file.FullName).Hash) {
            Add-Finding "Resource Knowledge berbeda atau tidak terpetakan: $($directory.Name)/$($file.Name)"
        }
    }
}
if (@(Get-ChildItem -LiteralPath $zipRoot -File -Filter '*.zip').Count -ne 8) { Add-Finding 'Distribusi harus berisi delapan ZIP' }
foreach ($id in @($sourceById.Keys)) {
    $meta = $sourceById[$id].Meta
    foreach ($slug in [regex]::Matches($meta['dependensi'], 'sk-\d{2}-[a-z0-9-]+') | ForEach-Object Value) {
        if (-not $sourceNames.ContainsKey($slug)) { Add-Finding "Dependensi yatim: $id -> $slug" }
    }
    foreach ($slug in [regex]::Matches($meta['skill_berikutnya'], 'sk-\d{2}-[a-z0-9-]+') | ForEach-Object Value) {
        if (-not $sourceNames.ContainsKey($slug)) { Add-Finding "Skill berikutnya yatim: $id -> $slug" }
    }
}

foreach ($doc in @((Join-Path $root 'AGENT.md'), (Join-Path $deployment 'instructions.md'))) {
    $text = Read-StrictUtf8 $doc
    foreach ($id in [regex]::Matches($text, '\bSK-\d{2}\b') | ForEach-Object Value | Sort-Object -Unique) {
        if (-not $sourceById.ContainsKey($id)) { Add-Finding "Referensi Logical ID yatim di $doc : $id" }
    }
    foreach ($id in [regex]::Matches($text, '\bDS-\d{2}\b') | ForEach-Object Value | Sort-Object -Unique) {
        if (-not $packageById.ContainsKey($id)) { Add-Finding "Referensi Deployment ID yatim di $doc : $id" }
    }
    foreach ($name in $platformNames.Keys) { if (-not $text.Contains($name)) { Add-Finding "Nama platform tidak ada di $doc : $name" } }
    foreach ($id in $registryRows.Keys) {
        $cells = $registryRows[$id]
        $deploymentId = [regex]::Match($cells[2], 'DS-\d{2}').Value
        $platformName = @(Get-CodeValues $cells[2])[0]
        if ($deploymentId -and $platformName) {
            $mappingPattern = [regex]::Escape($deploymentId) + '.{0,140}' + [regex]::Escape($platformName)
            if ($text -notmatch $mappingPattern) { Add-Finding "Pasangan ID/nama platform tidak konsisten di $doc : $deploymentId / $platformName" }
        }
    }
}
$instructionLength = (Read-StrictUtf8 (Join-Path $deployment 'instructions.md')).Length
if ($instructionLength -ge 8000) { Add-Finding "Main Instructions $instructionLength karakter; harus di bawah 8000" }

$packageCount = 0
$fileCount = 0
foreach ($directory in $packageDirs) {
    $zipPath = Join-Path $zipRoot ($directory.Name + '.zip')
    if (-not (Test-Path -LiteralPath $zipPath -PathType Leaf)) { Add-Finding "ZIP tidak ditemukan: $zipPath"; continue }
    $files = @{}
    foreach ($file in Get-ChildItem -LiteralPath $directory.FullName -File -Recurse) {
        $relative = $file.FullName.Substring($directory.FullName.Length + 1).Replace('\','/')
        $files[$relative] = $file
    }
    $zip = $null
    try { $zip = [System.IO.Compression.ZipFile]::OpenRead($zipPath) }
    catch { Add-Finding "ZIP tidak dapat dibuka: $zipPath ($($_.Exception.Message))"; continue }
    try {
        $entries = @{}
        foreach ($entry in $zip.Entries) {
            if ($entry.FullName.EndsWith('/')) { continue }
            if ($entry.FullName.Contains('\')) { Add-Finding "Entry ZIP memakai backslash, wajib '/': $($directory.Name) -> $($entry.FullName)" }
            $relative = $entry.FullName.Replace('\','/')
            if ($entries.ContainsKey($relative)) { Add-Finding "Entry ZIP duplikat: $($directory.Name)/$relative" }
            $entries[$relative] = $entry
        }
        if (-not $entries.ContainsKey('SKILL.md')) { Add-Finding "SKILL.md tidak berada di akar ZIP: $zipPath" }
        foreach ($relative in $files.Keys) {
            if (-not $entries.ContainsKey($relative)) { Add-Finding "File folder tidak ada di ZIP: $($directory.Name)/$relative"; continue }
            $stream = $entries[$relative].Open()
            $memory = [System.IO.MemoryStream]::new()
            try { $stream.CopyTo($memory); if ((Get-Sha256 ([System.IO.File]::ReadAllBytes($files[$relative].FullName))) -ne (Get-Sha256 $memory.ToArray())) { Add-Finding "Hash folder/ZIP berbeda: $($directory.Name)/$relative" } }
            finally { $stream.Dispose(); $memory.Dispose() }
            $fileCount++
        }
        foreach ($relative in $entries.Keys) { if (-not $files.ContainsKey($relative)) { Add-Finding "Entry ZIP tidak ada di folder: $($directory.Name)/$relative" } }
        $packageCount++
    } finally { $zip.Dispose() }
}

if ($errors.Count -gt 0) {
    Write-Output "GAGAL: $($errors.Count) finding"
    foreach ($errorMessage in $errors) { Write-Output "- $errorMessage" }
    exit 1
}
Write-Output 'LULUS - Canonical Skill Registry dan konsistensi paket statis'
Write-Output "Logical Skills: $($sourceById.Count)/12; Deployment Packages: $($packageById.Count)/8"
Write-Output "Registry: $($registryRows.Count) entri; Main Instructions: $instructionLength/8000 karakter"
Write-Output "ZIP: $packageCount/8; file paket dibandingkan byte/hash: $fileCount"
Write-Output 'Tidak memverifikasi konfigurasi tenant, routing, akses resource platform, atau perilaku runtime.'
