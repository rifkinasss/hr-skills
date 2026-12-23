# Round-trip Office lokal dengan data simulasi, terpisah dari arsip operasional HR.
$ErrorActionPreference='Stop'
$root=(Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$template=Join-Path $root 'knowledge/template'
$dir=Join-Path ([IO.Path]::GetTempPath()) ('TARA-records-'+[guid]::NewGuid())
$null=New-Item -ItemType Directory -Path $dir
function Check($ok,[string]$message){ if (-not $ok) { throw "Gagal: $message" } }
$job='SIM-ARSIP-001'
$closed='REC-IT-2026-03'
$learningId="LR-$job-001"
$register=Join-Path $dir 'Recruitment_Register.xlsx'
$learning=Join-Path $dir ($learningId+'_v1.0.docx')
$report=Join-Path $dir "Recruitment_Report_$job.docx"
Copy-Item -LiteralPath (Join-Path $template 'Recruitment_Register_Template_v1.0.xlsx') -Destination $register
Copy-Item -LiteralPath (Join-Path $template 'Learning_Record_Template_v1.0.docx') -Destination $learning

function Write-RegisterRow($sheet,[string]$jobId,[string]$status,[string]$reference) {
    $ids=$sheet.Range('A8:A107').Value2
    $rows=@(for ($i=1;$i -le $ids.Length;$i++) {if ($ids[$i,1] -eq $jobId) {$i+7}})
    Check ($rows.Count -le 1) 'duplikasi Job ID'
    if ($rows.Count) { $row=$rows[0] } else {
        $row=8
        while ($row -le 107 -and $ids[($row-7),1]) {$row++}
        Check ($row -le 107) 'kapasitas register uji'
    }
    $sheet.Range("A$row").Value2=$jobId
    $sheet.Range("L$row").Value2=$status
    $sheet.Range("Q$row").Value2=$reference
    if ($status -eq 'Ditutup') {
        $sheet.Range("K$row").Value2='Penutupan'
        $sheet.Range("M$row").Formula='=DATE(2026,12,23)'
    }
}
$excel=$null
$word=$null
$book=$null
$doc=$null
try {
    $excel=New-Object -ComObject Excel.Application
    $excel.Visible=$false
    $excel.DisplayAlerts=$false
    $book=$excel.Workbooks.Open($register)
    $sheet=$book.Worksheets.Item('Register')
    Write-RegisterRow $sheet $closed 'Ditutup' 'Riwayat sintetis terpisah'
    Write-RegisterRow $sheet $job 'Berlangsung' 'Simulasi requirement baru'
    $book.Save()
    $book.Close($false)
    $book=$excel.Workbooks.Open($register)
    $sheet=$book.Worksheets.Item('Register')
    Write-RegisterRow $sheet $job 'Ditutup' ('Keputusan HR simulasi. Rujukan '+[IO.Path]::GetFileName($report))
    $sheet.Range('J9').Formula='1'
    $book.Save()
    $book.Close($false)
    $book=$excel.Workbooks.Open($register,0,$true)
    $sheet=$book.Worksheets.Item('Register')
    Check ($sheet.Range('A8').Text -eq $closed -and $sheet.Range('Q8').Text -eq 'Riwayat sintetis terpisah') 'riwayat requirement lain'
    Check ($excel.WorksheetFunction.CountIf($sheet.Range('A8:A107'),$job) -eq 1) 'pembaruan satu baris'
    Check ($sheet.Range('L9').Text -eq 'Ditutup' -and $sheet.Range('M9').Value2 -gt 0 -and $sheet.Range('J9').Value2 -eq 1) 'penutupan dan keputusan'
    $book.Close($false)
    $book=$null
    $word=New-Object -ComObject Word.Application
    $word.Visible=$false
    $word.DisplayAlerts=0
    $doc=$word.Documents.Open($learning)
    $fields=@(
        @($learningId,$job,'Verifikasi bagian CV buram','23/12/2026','SK-02','Evaluasi proses','1.0'),
        @('Catatan HR simulasi','Satu bagian sumber tidak terbaca.','Verifikasi perlu fokus pada bagian tersebut.','Belum diketahui.','Ekstraksi bagian lain dapat diteruskan.'),
        @('Tandai bagian buram secara spesifik.','Rujuk halaman saat meminta verifikasi.','Ekstraksi CV pada requirement simulasi'),
        @('Disetujui','HR Simulasi','23/12/2026',"$learningId v1.0",'Ekstraksi parsial','Substansi disetujui. Learning ID final. Arsip dan aktivasi belum terverifikasi.')
    )
    for ($t=1;$t -le $fields.Count;$t++) {
        $table=$doc.Tables.Item($t)
        Check ($table.Rows.Count -eq $fields[$t-1].Count) 'struktur master Learning Record'
        for ($r=1;$r -le $table.Rows.Count;$r++) {
            $table.Cell($r,2).Range.Text=[string]$fields[$t-1][$r-1]
        }
    }
    $doc.Save()
    $doc.Close(0)
    $doc=$word.Documents.Open($learning,$false,$true)
    Check ($doc.Tables.Item(1).Cell(1,2).Range.Text.Contains($learningId)) 'Learning ID final Word'
    Check ($doc.Tables.Item(4).Cell(1,2).Range.Text.Contains('Disetujui')) 'persetujuan substansi'
    Check (-not $doc.Content.Text.Replace($learningId,'').Contains("$job-001")) 'anonimisasi contoh'
    $doc.Close(0)
    $doc=$word.Documents.Add()
    $doc.Content.Text="Laporan Rekrutmen - Sementara`r$job`rProfil v1.0 disetujui. Data simulasi.`rScreening: dua kandidat terdaftar, satu masuk shortlist HR dan diwawancarai. Bukti simulasi CV halaman 1; koreksi K08 versi 2 dari HR.`r"
    $end=$doc.Content.End-1
    $table=$doc.Tables.Add($doc.Range($end,$end),3,6)
    $rows=@(
        @('Candidate ID','Nama','K08','Pengalaman','Urutan HR','Wawancara / KKM'),
        @("$job-001",'Kandidat Simulasi A','M','TM','1','80 / 80'),
        @("$job-002",'Kandidat Simulasi B','PV','PV','Di luar shortlist','Belum diwawancarai')
    )
    for ($r=0;$r -lt $rows.Count;$r++) {for ($col=0;$col -lt 6;$col++) {
        $table.Cell($r+1,$col+1).Range.Text=$rows[$r][$col]
    }}
    $table.Rows.Item(1).Range.Bold=$true
    $doc.SaveAs2([string]$report,16)
    $doc.Close(0)
    $doc=$word.Documents.Open($report)
    Check ($doc.Content.Text.Contains('Sementara')) 'laporan sementara dapat dibaca'
    $doc.Paragraphs.Item(1).Range.Text="Laporan Rekrutmen - Final`r"
    $doc.Content.InsertAfter("`rKeputusan akhir HR simulasi: A diterima, B tidak dilanjutkan. Keterbatasan: bukti B belum terverifikasi.`r")
    $doc.Save()
    $doc.Close(0)
    $doc=$word.Documents.Open($report,$false,$true)
    Check ($doc.Content.Text.Contains('Final') -and $doc.Content.Text.Contains('Keputusan akhir HR') -and $doc.Content.Text.Contains('koreksi K08')) 'laporan final'
    Check ($doc.Tables.Item(1).Rows.Count -eq 3 -and $doc.Content.Text.Contains("$job-001") -and $doc.Content.Text.Contains("$job-002")) 'seluruh kandidat'
    $doc.Close(0)
    $doc=$null
    Write-Output "LULUS lokal: register digunakan kembali; laporan Word sementara/final; Learning Record salinan master dengan substansi Disetujui dan Learning ID final. Salinan uji: $dir"
} finally {
    if ($doc) { $doc.Close(0) }
    if ($word) { $word.Quit() }
    if ($book) { $book.Close($false) }
    if ($excel) { $excel.Quit() }
}
