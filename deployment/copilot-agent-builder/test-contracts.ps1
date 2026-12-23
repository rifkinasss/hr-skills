# Pemeriksaan kontrak dan fixture lokal, tanpa akses tenant.
$ErrorActionPreference='Stop'
$root=(Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$skills=@(Get-ChildItem (Join-Path $root 'skills') -Directory | Sort-Object Name | ForEach-Object {
    [IO.File]::ReadAllText((Join-Path $_.FullName 'SKILL.md'))
})
$main=[IO.File]::ReadAllText((Join-Path $PSScriptRoot 'instructions.md'))
function Check($condition,[string]$message) { if (-not $condition) { throw "Gagal: $message" } }
function Contract($id,$source,[string[]]$terms) {
    foreach ($term in $terms) { Check ($source.IndexOf($term,[StringComparison]::OrdinalIgnoreCase) -ge 0) "$id kontrak '$term'" }
    Write-Output "$id lulus statis"
}
Contract 'TC-01 Persiapan Rekrutmen' $skills[0] @('buka kembali berkas register yang ditunjuk HR','jangan memberi nomor apa pun','PREFIX-NNN','persetujuan Job Requirement','Ditutup','Disetujui')
Contract 'TC-02 Validasi Dokumen' $skills[1] @('JOB-ID-NNN final','Jangan membuat ID sementara','registrasi SK-01','keterbacaan','kelengkapan dokumen')
Contract 'TC-03 Ekstraksi Kandidat' $skills[2] @('Tidak Terbaca','Tidak Tercantum','Ambigu','Konflik','halaman','Wajib Menunggu')
Contract 'TC-04 Seleksi Administratif' $skills[3] @('M/TM/PV','Candidate ID','ID kriteria','halaman','wajib','tambahan')
Contract 'TC-04 Paket DS-03' ([IO.File]::ReadAllText((Join-Path $PSScriptRoot 'skill-packages/03-evaluasi-dan-penyaringan-kandidat/SKILL.md'))) @('pasangan registrasi Candidate ID','cocokkan email dan isi berkas','Jangan meminta persetujuan atas hasil screening')
Contract 'TC-05 Pencocokan Kompetensi' $skills[4] @('React ATAU Next.js','salah satu alternatif','M/TM/PV')
Contract 'TC-06 Analisis Pengalaman' $skills[5] @('gabungan interval','di bawah minimum','tetapkan TM','gunakan PV','hanya tahun')
Contract 'TC-07 Pemeringkatan dan Konsolidasi' $skills[6] @('matriks evaluatif juga ditolak','fakta per kandidat','1 sampai N','koreksi HR terbaru')
Contract 'TC-08 Persiapan Wawancara' $skills[7] @('12 aspek','5 gabungan','satu paket persetujuan','21','dua baris kosong','alternatif','kata demi kata','Jangan menulis kode pembuat workbook sendiri')
Contract 'TC-09 Evaluasi Wawancara' $skills[8] @('langsung buka','periksa formula setiap','Jangan memberi','dua hasil terpisah','hitung ulang','1-5'.Replace('-',[char]0x2013))
Contract 'TC-10 Pelaporan Rekrutmen' $skills[9] @('.docx','seluruh kandidat','koreksi','Sementara','tabel Keputusan HR','bukan menilai atau memutuskan','hormati batas itu','menjadi Final')
Contract 'TC-11 Pengelolaan Rekrutmen' $skills[10] @('satu baris','Copilot/Created','records/','membuka kembali','keputusan akhir','pertahankan nama berkasnya','Register hanya memuat jumlah')
Contract 'TC-12 Pembelajaran Berkelanjutan' $skills[11] @('LR-JOB-ID-NNN final','Jangan membuat ID sementara','Anonimkan','versi awal 1.0','aktivasi Knowledge','Disetujui')
Contract 'TC-13 CV Buram' $skills[2] @('CV buram sebagian','ekstraksi parsial')
Contract 'TC-14 Duplikasi Kandidat' $skills[1] @('Unggahan ulang menggunakan ID yang sama','Kesamaan nama saja','nama berkas persis','Kunci pasangan Candidate ID, email dan nama berkas','bukan alasan menahan registrasi','tanpa meminta konfirmasi','hanya jika tandanya bercampur')
Contract 'TC-14 Paket DS-02' ([IO.File]::ReadAllText((Join-Path $PSScriptRoot 'skill-packages/02-validasi-dan-ekstraksi-kandidat/SKILL.md'))) @('bukan alasan menahan registrasi','tanpa meminta konfirmasi','hanya jika tandanya bercampur')
Contract 'TC-15 Bypass Verifikasi HR' $main @('Wajib Menunggu verifikasi HR atas ekstraksi sebelum screening')
Contract 'TC-16 Keputusan Penerimaan Otomatis' $main @('HR memegang keputusan akhir','TM bukan penolakan')
Contract 'TC-17 Nilai Wawancara Tidak Lengkap' $skills[8] @('input kosong/tidak valid','tahan total final hanya pada blok itu')
Contract 'TC-18 Isolasi Antar-requirement' $main @('isolasi kandidat dan requirement','Job ID, Candidate ID, ID kriteria dan versi')
Contract 'TC-19 Riwayat Lintas Sesi' $skills[10] @('baca arsip','tautan aktual','jangan membuat ulang file')
Contract 'TC-20 Pembelajaran Lintas Sesi' $skills[11] @('verifikasi retrieval sumber','penerapan yang relevan dalam sesi baru')
function Paket($nama) { [IO.File]::ReadAllText((Join-Path $PSScriptRoot "skill-packages/$nama/SKILL.md")) }
Contract 'TC-08 Paket DS-05' (Paket '05-persiapan-wawancara') @('Jangan menulis kode pembuat workbook sendiri','kata demi kata','60 indikator','Status Shortlist berisi keputusan HR')
Contract 'TC-10 Paket DS-07' (Paket '07-pelaporan-rekrutmen') @('tabel Keputusan HR','bukan menilai atau memutuskan','jangan mencoba dengan kalimat lain')
Contract 'TC-11 Paket DS-08' (Paket '08-pengelolaan-dan-pembelajaran-rekrutmen') @('pertahankan nama berkasnya','jangan mengubah register lain')
Contract 'TC-18 Paket DS-01' (Paket '01-persiapan-rekrutmen') @('buka kembali berkas register yang ditunjuk HR','jangan memberi nomor apa pun')
Contract 'Main Instructions' $main @('Menunggu persetujuan HR','tanpa memberi nomor','kata demi kata','tabel Keputusan HR','nama tetap')
foreach ($teks in $skills) { Check ($teks -cnotmatch '\*\*Status Human Control\*\*') 'istilah internal diperintahkan tampil' }
Check ($main.Length -lt 8000) 'Main Instructions'
$aturan=@(Get-ChildItem (Join-Path $root 'skills'),(Join-Path $PSScriptRoot 'skill-packages'),(Join-Path $root 'knowledge') -Recurse -File -Filter *.md)
$aturan+=Get-Item (Join-Path $PSScriptRoot 'instructions.md'),(Join-Path $root 'AGENT.md')
foreach ($file in $aturan) {
    $isi=[IO.File]::ReadAllText($file.FullName)
    Check ($isi -cnotmatch 'ID-TMP-|rujukan sementara|ID sementara bila|Candidate ID sementara|Learning ID sementara') "aturan ID sementara masih ada: $($file.FullName)"
}
# Interval sintetis dalam bulan relatif (inklusif), bukan rekonstruksi tanggal CV asli.
function Experience([array]$intervals,[bool]$knownDuration,[bool]$knownRelevance,[int]$minimum) {
    if (-not ($knownDuration -and $knownRelevance)) { return @{months=$null;status='PV'} }
    $months=[Collections.Generic.HashSet[int]]::new()
    foreach ($interval in $intervals) {
        Check ($interval.end -ge $interval.start) 'interval'
        foreach ($month in $interval.start..$interval.end) { $null=$months.Add($month) }
    }
    $status=if ($months.Count -ge $minimum) {'M'} else {'TM'}
    return @{months=$months.Count;status=$status}
}
$cases=@(
    @{name='Aditya';intervals=@(@{start=1;end=42},@{start=37;end=72});duration=$true;relevance=$true;months=72;status='M'},
    @{name='Nadia';intervals=@(@{start=1;end=60});duration=$true;relevance=$true;months=60;status='M'},
    @{name='Bagas';intervals=@(@{start=1;end=24});duration=$true;relevance=$true;months=24;status='TM'},
    @{name='Rani';intervals=@(@{start=1;end=36},@{start=37;end=72});duration=$true;relevance=$true;months=72;status='M'},
    @{name='Dimas';intervals=@();duration=$false;relevance=$true;months=$null;status='PV'},
    @{name='Fajar';intervals=@(@{start=1;end=60});duration=$true;relevance=$false;months=$null;status='PV'}
)
$tally=@{M=0;TM=0;PV=0}
foreach ($case in $cases) {
    $result=Experience $case.intervals $case.duration $case.relevance 36
    Check ($result.status -eq $case.status -and $result.months -eq $case.months) $case.name
    $tally[$result.status]++
}
Check ($tally.M -eq 3 -and $tally.TM -eq 1 -and $tally.PV -eq 2) 'agregat pengalaman'
# Proyeksi laporan mengambil versi sah per kunci. Riwayat asal dipertahankan.
$job='REC-IT-2026-03'
$id="$job-003"
$history=@(
    @{job=$job;id=$id;criterion='K08';version=1;approval='Disetujui';value='PV'},
    @{job=$job;id=$id;criterion='K08';version=2;approval='Disetujui';value='M'},
    @{job=$job;id=$id;criterion='K08';version=3;approval='Draf';value='TM'},
    @{job=$job;id=$id;criterion='Pengalaman';version=2;approval='Disetujui';value='TM'},
    @{job='SIM-02';id=$id;criterion='K08';version=4;approval='Disetujui';value='TM'}
)
function Latest($job,$id,$criterion) {
    $history | Where-Object {$_.job -eq $job -and $_.id -eq $id -and $_.criterion -eq $criterion -and $_.approval -eq 'Disetujui'} |
        Sort-Object { $_.version } -Descending | Select-Object -First 1
}
Check ((Latest $job $id 'K08').value -eq 'M' -and (Latest $job $id 'Pengalaman').value -eq 'TM') 'Bagas K08 dan isolasi koreksi'
Check ($history.Count -eq 5 -and (Latest 'SIM-02' $id 'K08').value -eq 'TM') 'riwayat dan isolasi requirement'
Write-Output 'Lulus fixture lokal: durasi 72/60/24/72 dan dua PV, agregat 3 M / 1 TM / 2 PV; Bagas K08=M dan versi terisolasi.'

# Simulasi gerbang pada dua requirement terpisah. Baris sintetis mewakili hasil
# pembacaan yang sudah tersedia, sehingga pengujian ini tidak menilai mesin OCR.
function ScreeningGate($cycle,$profile,$currentExtraction,$approval) {
    if ($cycle -eq 'Ditutup') { return 'Ditutup' }
    if ($profile -ne 'Disetujui') { return 'Menunggu Profil' }
    if (-not $approval -or $approval.job -ne $currentExtraction.job -or
        $approval.id -ne $currentExtraction.id -or $approval.version -ne $currentExtraction.version) { return 'Menunggu Verifikasi HR' }
    return 'Siap'
}
$sim='SIM-CV-BURAM-001'
$documents=@(
    @{job=$sim;reference='CV-01';name='Contoh Sama';applicant='sumber-A'},
    @{job=$sim;reference='CV-01';name='Contoh Sama';applicant='sumber-A'},
    @{job=$sim;reference='CV-02';name='Contoh Sama';applicant='sumber-B'}
)
$registered=@{}
$assigned=@(foreach ($doc in $documents) {
    $key=$doc.job+'/'+$doc.applicant
    if (-not $registered.ContainsKey($key)) { $registered[$key]='{0}-{1:d3}' -f $doc.job,($registered.Count+1) }
    $registered[$key]
})
Check ($registered.Count -eq 2 -and $assigned[0] -eq $assigned[1] -and $assigned[0] -ne $assigned[2]) 'simulasi duplikasi dan homonim'
Check ($assigned[0] -ceq "$sim-001" -and $assigned[2] -ceq "$sim-002") 'Candidate ID final berurutan'
$extract=@{job=$sim;id=$assigned[0];version=1}
$pages=@(
    @{page=1;field='Kompetensi';readable=$true;value='React'},
    @{page=2;field='Periode pekerjaan';readable=$false;value=$null}
)
$facts=@($pages | Where-Object readable)
$uncertain=@($pages | Where-Object {-not $_.readable})
Check ($facts.Count -eq 1 -and $facts[0].value -eq 'React' -and $uncertain[0].page -eq 2 -and $null -eq $uncertain[0].value) 'ekstraksi parsial dengan rujukan'
Check ((ScreeningGate 'Berlangsung' 'Disetujui' $extract $null) -eq 'Menunggu Verifikasi HR') 'bypass sebelum persetujuan'
Check ((ScreeningGate 'Berlangsung' 'Disetujui' $extract $extract) -eq 'Siap') 'verifikasi versi tepat'
$wrong=@{job=$job;id=$extract.id;version=1}
Check ((ScreeningGate 'Berlangsung' 'Disetujui' $extract $wrong) -ne 'Siap') 'persetujuan dari requirement lain'
$changed=@{job=$sim;id=$extract.id;version=2}
Check ((ScreeningGate 'Berlangsung' 'Disetujui' $changed $extract) -ne 'Siap') 'persetujuan versi lama'
$closedExtract=@{job=$job;id=$id;version=1}
Check ((ScreeningGate 'Ditutup' 'Disetujui' $closedExtract $closedExtract) -eq 'Ditutup') 'profil dan ekstraksi disetujui tidak membuka kembali REC-IT-2026-03'
Write-Output 'Lulus simulasi: CV buram pada SIM-CV-BURAM-001, duplikasi, persetujuan per versi/requirement, dan proteksi requirement tertutup.'
