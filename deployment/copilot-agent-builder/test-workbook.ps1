# Regresi lokal Excel untuk salinan master. File uji tidak dimasukkan ke paket tenant.
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$templateDir = Join-Path $root 'knowledge/template'
$master = Join-Path $templateDir 'Recruitment_Workbook_Template_v1.0.xlsx'
$testDir = Join-Path ([IO.Path]::GetTempPath()) ('TARA-regresi-' + [guid]::NewGuid())
$null = New-Item -ItemType Directory -Path $testDir
$before = Get-FileHash -LiteralPath (Get-ChildItem $templateDir -File | Where-Object Extension -in '.xlsx','.docx').FullName
function Check($condition, [string]$message) {
    if (-not $condition) { throw "Regresi gagal: $message" }
}
function Set-Dropdown($range, [string]$values) {
    $range.Validation.Delete()
    $localList = $values.Replace(',', [string]$excel.International(5))
    $range.Validation.Add(3, 1, 1, $localList)
    $range.Validation.IgnoreBlank = $true
    $range.Validation.InCellDropdown = $true
    $range.Validation.ShowError = $true
}
function Format-Table($sheet, [string]$address, [double[]]$widths) {
    $range = $sheet.Range($address)
    $range.HorizontalAlignment = -4131
    $range.VerticalAlignment = -4108
    $range.WrapText = $true
    for ($i=0; $i -lt $widths.Count; $i++) {
        $sheet.Columns.Item($i+1).ColumnWidth = $widths[$i]
    }
    $null = $range.Rows.AutoFit()
    $sheet.PageSetup.PrintArea = $address
    $sheet.PageSetup.Orientation = 2
    $sheet.PageSetup.Zoom = $false
    $sheet.PageSetup.FitToPagesWide = 1
    $sheet.PageSetup.FitToPagesTall = $false
}
function Set-FormulaBlock($sheet, [int]$offset) {
    $first = 9+$offset
    $last = 20+$offset
    $score = "I${first}:I${last}"
    $weight = "J${first}:J${last}"
    $parts = "K${first}:K${last}"
    $total = 'K'+(21+$offset)
    $threshold = 'K'+(22+$offset)
    $sheet.Range($parts).FormulaR1C1 = '=IFERROR(IF(AND(ISNUMBER(RC[-2]),RC[-2]=INT(RC[-2]),RC[-2]>=1,RC[-2]<=5,ISNUMBER(RC[-1]),RC[-1]>=0,RC[-1]<=100),RC[-2]*RC[-1]/5,""),"")'
    $sheet.Range($total).Formula = ('=IFERROR(IF(AND(COUNT({0})=12,SUM({1})=100),SUM({0}),""),"")' -f $parts,$weight)
    $sheet.Range('I'+(23+$offset)).Formula = ('=IFERROR(IF({1}<>80,"PERIKSA KKM",IF(ISNUMBER({0}),IF({0}>={1},"LULUS","TIDAK LULUS"),IF(COUNTA({2})=0,"BELUM DINILAI",IF(COUNTBLANK({2})>0,"BELUM LENGKAP","PERIKSA INPUT/BOBOT")))),"PERIKSA INPUT/BOBOT")' -f $total,$threshold,$score)
    Set-Dropdown $sheet.Range($score) '1,2,3,4,5'
}
$aspects = @('Kompetensi Teknis','Pengalaman Kerja','Komunikasi','Kerja Sama Tim','Kepemimpinan','Pemecahan Masalah','Adaptabilitas','Inisiatif','Sikap dan Perilaku','Integritas','Tanggung Jawab','Motivasi dan Komitmen')
$activities = @('menguji perubahan perangkat lunak','menjelaskan kontribusi proyek','menyampaikan risiko','membagi tugas','memandu rekan kerja','menelusuri penyebab gangguan','menyesuaikan prioritas','mengusulkan perbaikan','menanggapi umpan balik','menyampaikan kesalahan','menuntaskan tindak lanjut','menjelaskan tujuan pengembangan')
$weights = @(15,15,10,10,5,10,5,5,5,5,10,5)
$job = 'SIM-REGRESI-001'
function Build-Example($book, [int]$count) {
    $candidate=$book.Worksheets.Item('Kandidat')
    $questions=$book.Worksheets.Item('Pertanyaan')
    $assessment=$book.Worksheets.Item('Penilaian')
    $candidate.UsedRange.Validation.Delete()
    $questions.UsedRange.Validation.Delete()
    if ($count -lt 3) { $null=$candidate.Rows.Item(9+$count).Resize(3-$count).Delete() }
    if ($count -gt 3) { $null=$candidate.Rows.Item(11).Resize($count-3).Insert() }
    $candidate.Range('C2').Value2='Pengembang aplikasi (simulasi)'
    $candidate.Range('C3').Value2=$job
    $candidate.Range('C4').Value2='v1.0'
    $candidate.Range('C5').Value2='v1.0'
    $detail = 12+$count
    Set-Dropdown $candidate.Range(('K9:N{0}' -f (8+$count))) 'M,TM,PV'
    Set-Dropdown $candidate.Range(('D{0}:D{1}' -f $detail,($detail+2))) 'M,TM,PV'
    $candidate.Range("A$detail").Value2="$job-001"
    $candidate.Range("C$detail").Value2='K08'
    $candidate.Range("D$detail").Value2='M'
    $candidate.Range("E$detail").Value2='Sumber simulasi kompetensi, versi 2 disetujui HR'
    $candidate.Range('N9').Value2='TM'
    foreach ($address in 'A6:C10','A14:D18','A22:D26') {
        $questions.Range($address).ClearContents()
    }
    $questions.Range('A6').Formula='1'
    $questions.Range('B6').Value2='Ceritakan kontribusi Anda pada satu proyek dan jelaskan hasil yang dapat diperiksa oleh tim.'
    $questions.Range('C6').Value2='Wajib'
    $questions.Range('A14').Formula='1'
    $questions.Range('B14').Value2='Bagaimana Anda menemukan penyebab kesalahan pada aplikasi?'
    $questions.Range('C14').Value2='Tambahan'
    $questions.Range('D14').Value2='Pemecahan Masalah'
    $questions.Range('A22').Formula='1'
    $questions.Range('B22').Value2='Apa yang ingin Anda tanyakan mengenai posisi ini?'
    $questions.Range('C22').Value2='Netral'
    Set-Dropdown $questions.Range('C6:C10') 'Wajib'
    Set-Dropdown $questions.Range('C14:C18') 'Tambahan'
    Set-Dropdown $questions.Range('C22:C26') 'Netral,Opsional'
    $questions.Range('A4:C5').Font.Color=16777215
    for ($i=0;$i -lt $count;$i++) {
        $offset=21*$i
        if ($i -gt 0) {
            $null=$assessment.Range('A5:K23').Copy($assessment.Range('A'+(5+$offset)))
        }
        $id='{0}-{1:d3}' -f $job,($i+1)
        $name='Kandidat Simulasi '+($i+1)
        $candidate.Range('A'+(9+$i)).Formula=[string]($i+1)
        $candidate.Range('B'+(9+$i)).Value2=$id
        $candidate.Range('C'+(9+$i)).Value2=$name
        $assessment.Range('C'+(5+$offset)).Value2=$id
        $assessment.Range('C'+(6+$offset)).Value2=$name
        foreach ($a in 0..11) {
            $row=9+$offset+$a
            $activity=$activities[$a]
            $assessment.Range("J$row").Formula=[string]$weights[$a]
            $labels=@("Belum memberi contoh untuk $activity.","Contoh untuk $activity belum menjelaskan tindakan sendiri.","Menjelaskan tindakan sendiri untuk $activity.","Menjelaskan cara dan hasil saat $activity.","Menjelaskan cara, hasil terukur dan perbaikan saat $activity.")
            for ($l=0;$l -lt 5;$l++) {
                $assessment.Cells.Item($row,4+$l)=$labels[$l]
            }
        }
        $assessment.Range(('A{0}:K{1}' -f (5+$offset),(6+$offset))).Font.Color=16777215
        $assessment.Range(('A{0}:J{0}' -f (21+$offset))).Font.Color=16777215
        Set-FormulaBlock $assessment $offset
    }
    Format-Table $candidate ('A1:P'+($detail+2)) @(15,26,30,28,20,18,25,36,32,22,20,20,20,18,18,36)
    Format-Table $questions 'A1:D26' @(9,65,20,35)
    Format-Table $assessment ('A1:M'+(23+21*($count-1))) @(7,24,29,28,28,28,28,28,22,14,18,4,4)
    # Excel AutoFit mengabaikan sel gabungan. Teks fixture pendek pada header dan identitas.
    $candidate.Rows.Item($detail-2).RowHeight=34
    $questions.Rows.Item(4).RowHeight=27
    for ($i=0;$i -lt $count;$i++) {
        $offset=21*$i
        foreach ($r in 5,6,7,8,21,22,23) { $assessment.Rows.Item($r+$offset).RowHeight=31 }
    }
    $assessment.ResetAllPageBreaks()
    $assessment.PageSetup.FitToPagesTall=$count
    $book.Save()
}
function Verify-Example($book, [int]$count) {
    $candidate=$book.Worksheets.Item(1)
    $questions=$book.Worksheets.Item(2)
    $sheet=$book.Worksheets.Item(3)
    Check ($book.Worksheets.Count -eq 3 -and $candidate.Name -eq 'Kandidat' -and $questions.Name -eq 'Pertanyaan' -and $sheet.Name -eq 'Penilaian') 'tiga sheet'
    Check ($excel.WorksheetFunction.CountIf($sheet.Columns.Item(1),'PENILAIAN KANDIDAT') -eq 1) 'satu header utama'
    Check ($excel.WorksheetFunction.CountIf($sheet.Columns.Item(1),'Kandidat ID') -eq $count) 'jumlah blok'
    Check ($candidate.Range('A'+(10+$count)).Text -like 'Detail bukti*' -and $candidate.Range('A'+(9+$count)).Text -eq '') 'akhir daftar kandidat'
    Check ($candidate.Range('D'+(12+$count)).Text -eq 'M' -and $candidate.Range('N9').Text -eq 'TM') 'K08 independen dari agregat'
    foreach ($tab in $candidate,$questions,$sheet) {
        $range=$tab.Range($tab.PageSetup.PrintArea)
        Check ($range.HorizontalAlignment -eq -4131 -and $range.VerticalAlignment -eq -4108 -and $range.WrapText) 'perataan dan wrap seluruh tabel'
    }
    Check ($questions.Range('B6').RowHeight -gt 15 -and $questions.Range('B6').ColumnWidth -ge 60) 'tinggi dan lebar teks pertanyaan'
    $separator = [string]$excel.International(5)
    Check ($questions.Range('A4').Font.Color -eq 16777215 -and $questions.Range('C26').Validation.Formula1.Replace($separator,',') -eq 'Netral,Opsional') 'format merah dan dropdown pertanyaan'
    $detail=12+$count
    # SpecialCells memastikan semua validasi lama yang salah sasaran telah dibuang.
    $validCells=$candidate.Cells.SpecialCells(-4174)
    Check ($validCells.Count -eq 4*$count+3 -and $candidate.Range("D$detail").Validation.Formula1.Replace($separator,',') -eq 'M,TM,PV') 'validasi daftar dan detail'
    Check ($questions.Cells.SpecialCells(-4174).Count -eq 15 -and $sheet.Cells.SpecialCells(-4174).Count -eq 12*$count) 'rentang validasi'
    for ($i=0;$i -lt $count;$i++) {
        $offset=21*$i
        $id='{0}-{1:d3}' -f $job,($i+1)
        $name='Kandidat Simulasi '+($i+1)
        $start=9+$offset
        $end=20+$offset
        $scores=$sheet.Range("I${start}:I${end}")
        $total=$sheet.Range('K'+(21+$offset))
        $status=$sheet.Range('I'+(23+$offset))
        Check ($candidate.Range('A'+(9+$i)).Value2 -eq $i+1 -and $candidate.Range('B'+(9+$i)).Text -eq $id -and $sheet.Range('C'+(5+$offset)).Text -eq $id) 'urutan dan Candidate ID'
        Check ($sheet.Range('C'+(6+$offset)).Text -eq $name -and $candidate.Range('C'+(9+$i)).Text -eq $name) 'nama konsisten'
        Check ($sheet.Range('K'+(22+$offset)).Value2 -eq 80 -and $excel.WorksheetFunction.Sum($sheet.Range("J${start}:J${end}")) -eq 100) 'KKM dan bobot'
        Check ($scores.Validation.Formula1.Replace($separator,',') -eq '1,2,3,4,5' -and $scores.Validation.InCellDropdown -and $scores.Validation.ShowError) 'dropdown bilangan bulat'
        Check ($status.Text -eq 'BELUM DINILAI' -and $total.Text -eq '') 'blok kosong'
        Check ($sheet.Range('C'+(5+$offset)).MergeCells -and $sheet.Range('C'+(5+$offset)).Font.Color -eq 16777215) 'merge dan font putih'
        if ($i -gt 0) {
            Check ($excel.WorksheetFunction.CountA($sheet.Range(('A{0}:M{1}' -f (3+$offset),(4+$offset)))) -eq 0) 'dua baris kosong'
        }
        for ($a=0;$a -lt 12;$a++) {
            $r=$start+$a
            Check ($sheet.Range("C$r").Text -eq $aspects[$a] -and $sheet.Range("H$r").Text -ne '') 'aspek dan indikator'
            $formula=$sheet.Range("K$r").Formula
            Check ($formula.Contains("I$r") -and $formula.Contains("J$r") -and $formula -notmatch '!') "referensi aspek $r"
        }
        Check ($total.Formula.Contains("K${start}:K${end}") -and $total.Formula.Contains("J${start}:J${end}")) 'referensi total'
        Check ($status.Formula.Contains($total.Address(0,0)) -and $status.Formula.Contains('K'+(22+$offset))) 'referensi status'
        $scores.Formula='4'
        Check ($total.Value2 -eq 80 -and $status.Text -eq 'LULUS') 'batas KKM'
        foreach ($value in @(0,1,5,6,2.5,'teks',$null)) {
            $cell=$sheet.Range("I$start")
            if ($null -eq $value) { $cell.ClearContents() }
            elseif ($value -is [string]) { $cell.Value2=$value }
            else {
                $cell.Formula=([double]$value).ToString([Globalization.CultureInfo]::InvariantCulture)
                Check ($cell.Value2 -is [double] -and $cell.Value2 -eq $value) "tipe input numerik $value"
            }
            $valid=$value -in @(1,5)
            if ($valid) {
                $expected=80+($value-4)*$weights[0]/5
                Check ([Math]::Abs($total.Value2-$expected) -lt 0.000001) "SAW input $value, terbaca $($total.Value2), diharapkan $expected"
                Check ($cell.Validation.Value) "dropdown menerima $value dengan pemisah $separator"
                Check (($status.Text -eq 'LULUS') -eq ($expected -ge 80)) 'status independen'
            } else {
                Check ($total.Text -eq '' -and $status.Text -ne 'LULUS') "total untuk input [$value]"
                if ($null -ne $value) {Check (-not $cell.Validation.Value) "validasi menolak [$value]"}
            }
        }
        $scores.Formula='5'
        $sheet.Range("J$start").Formula='14'
        Check ($total.Text -eq '' -and $status.Text -ne 'LULUS') 'jumlah bobot invalid'
        $sheet.Range("J$start").Formula='15'
        Check ($total.Value2 -eq 100) 'seluruh nilai 5'
        $cutoff=$sheet.Range('K'+(22+$offset))
        $cutoff.Formula='79'
        Check ($status.Text -eq 'PERIKSA KKM') 'KKM yang diubah'
        $cutoff.Formula='80'
        $scores.Formula='1'
        Check ($total.Value2 -eq 20 -and $status.Text -eq 'TIDAK LULUS') 'seluruh nilai 1'
        if ($i -gt 0) { Check ($sheet.Range('K21').Value2 -eq 20) 'isolasi hasil kandidat pertama' }
        $scores.ClearContents()
        if ($i -eq 0) { $scores.Formula='1' }
    }
}
$excel=$null
$book=$null
try {
    $excel=New-Object -ComObject Excel.Application
    $excel.Visible=$false
    $excel.DisplayAlerts=$false
    $excel.EnableEvents=$false
    foreach ($count in 1,2,5) {
        $path=Join-Path $testDir "Workbook-$count.xlsx"
        Copy-Item -LiteralPath $master -Destination $path
        $book=$excel.Workbooks.Open($path,0,$false)
        Build-Example $book $count
        $book.Close($false)
        $book=$excel.Workbooks.Open($path,0,$true)
        if ($count -eq 1) {
            $book.ExportAsFixedFormat(0, (Join-Path $testDir 'Tampilan-1.pdf'))
        }
        Verify-Example $book $count
        $book.Close($false)
        $book=$null
        Write-Output "LULUS Excel: $count kandidat, buka ulang, identitas, blok, formula, input, validasi dan format."
    }
} finally {
    if ($book) { $book.Close($false) }
    if ($excel) { $excel.Quit() }
    foreach ($item in $before) {
        Check ((Get-FileHash -LiteralPath $item.Path).Hash -eq $item.Hash) "integritas master $($item.Path)"
    }
}
Write-Output "Salinan uji: $testDir"
