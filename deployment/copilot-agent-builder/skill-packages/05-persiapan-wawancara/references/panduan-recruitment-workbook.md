# Panduan Recruitment Workbook operasional

Duplikasi Recruitment_Workbook_Template_v1.0.xlsx untuk satu Job ID. Gunakan nama Recruitment_Workbook_JOB-ID.xlsx. Bekerja pada salinan, pertahankan master dan desainnya. Jika duplikasi gagal, laporkan hambatan. Tautkan hanya berkas yang benar-benar tersedia.

## Kandidat dan Pertanyaan

Pertahankan tepat tiga sheet berurutan: Kandidat, Pertanyaan, Penilaian. Pada Kandidat isi jabatan, Job ID, versi profil dan workbook pada C2:C5. Mulai baris 9 isi tepat N kandidat menurut shortlist HR: A = Peringkat 1 sampai N, B = Candidate ID, C = nama. Tambah atau hapus baris contoh 9–11 pada salinan agar tabel detail di bawahnya bergeser utuh. Pertahankan bagian bukti, sumber, versi dan koreksi per ID kriteria. Isi D:P hanya dari data yang tersedia. Bersihkan validasi lama yang salah sasaran (termasuk kolom alasan dan sel header). Pasang daftar M,TM,PV hanya pada sel hasil screening yang sesuai, termasuk kolom D pada baris data detail.
Pada Pertanyaan gunakan baris 6–10 untuk Wajib, 14–18 untuk Tambahan dan 22–26 untuk Netral/Opsional bersama. Kosongkan contoh dan slot yang tidak dipakai. Satu pertanyaan per sel, kategori di C dan pemetaan sesuai kolom template. Terapkan dropdown kategori hanya pada slot masing-masing. Netral tidak dinilai. Petakan alternatif bukti yang pasti dikumpulkan untuk aspek berbobot yang disentuh pertanyaan Opsional.

## Penilaian

Pertahankan header utama baris 1–3 satu kali. Untuk kandidat ke-i (mulai 1), geser seluruh blok master 5–23 sebesar 21 × (i − 1) baris pada sheet yang sama, termasuk format dan merge. Awal blok adalah 5, 26, 47 dan seterusnya. Sisakan dua baris kosong antartabel. Referensi berikut untuk blok pertama, geser semuanya dengan offset yang sama:

| Sel | Isi |
| --- | --- |
| C5, C6 | Candidate ID dan nama sesuai baris shortlist |
| C9:C20 | Kompetensi Teknis, Pengalaman Kerja, Komunikasi, Kerja Sama Tim, Kepemimpinan, Pemecahan Masalah, Adaptabilitas, Inisiatif, Sikap dan Perilaku, Integritas, Tanggung Jawab, Motivasi dan Komitmen |
| D9:H20 | Lima indikator lengkap per aspek sesuai rubrik yang disetujui |
| I9:I20 | Input kosong sebelum wawancara, dropdown 1,2,3,4,5 dengan pesan Stop, kosong diizinkan |
| J9:J20 | Dua belas bobot numerik 0 sampai 100, jumlah tepat 100 |
| K9:K20 | (Nilai / 5) × Bobot per baris, kosong bila input tidak sah |
| K21 | Total SAW hanya bila kedua belas nilai dan bobot valid |
| K22, I23 | KKM 80, status matematis mandiri untuk blok ini |

Saat membentuk daftar lewat Excel, gunakan pemisah regional aplikasi. Uji bahwa 1 dan 5 benar-benar dapat dipilih sebagai dua angka berbeda setelah file dibuka kembali.

Cek tipe angka pada setiap input, batas 1–5 dan kesamaan nilai dengan bagian bulatnya. Cek tipe dan batas bobot serta total tepat 100. Rumus harus tahan terhadap teks, angka pecahan, kosong dan input lewat tempel yang melewati dropdown. Agregasikan hanya jika seluruh dua belas komponen berbobot berupa angka; gunakan presisi asli. Jika input belum lengkap atau invalid, tampilkan status yang sesuai dan tahan total. Status mencapai KKM hanya jika total numerik sah dan mencapai 80. Jangan memakai referensi ke blok lain, atau sekadar mengandalkan angka cache.

### Rumus acuan pada salinan

Gunakan rumus berikut pada blok pertama dengan sintaks XLSX. Saat menduplikasi blok, geser semua referensi baris relatif. K9 disalin sampai K20. Periksa K22 berisi angka 80 pada setiap blok.

```excel
K9  =IFERROR(IF(AND(ISNUMBER(I9),I9=INT(I9),I9>=1,I9<=5,ISNUMBER(J9),J9>=0,J9<=100),I9*J9/5,""),"")
K21 =IFERROR(IF(AND(COUNT(K9:K20)=12,SUM(J9:J20)=100),SUM(K9:K20),""),"")
I23 =IFERROR(IF(K22<>80,"PERIKSA KKM",IF(ISNUMBER(K21),IF(K21>=K22,"LULUS","TIDAK LULUS"),IF(COUNTA(I9:I20)=0,"BELUM DINILAI",IF(COUNTBLANK(I9:I20)>0,"BELUM LENGKAP","PERIKSA INPUT/BOBOT")))),"PERIKSA INPUT/BOBOT")
```

## Format dan pemeriksaan akhir

Pada seluruh tabel terapkan rata kiri horizontal, tengah vertikal dan Wrap Text. Pertahankan merge, warna dan garis dasar master. Pada latar merah, gunakan font putih. Atur lebar proporsional menurut isi, tinggi baris menurut teks terpanjang termasuk sel gabungan. Periksa keterbacaan kalimat/rubrik pada tampilan aktual bila tersedia. Sesuaikan area cetak ke tabel terakhir. Simpan dan buka kembali hasil. Cocokkan sheet, identitas, urutan, jumlah baris/blok, jeda kosong, kategori, rubrik, status, validation yang tepat sasaran, formula dan referensinya untuk setiap kandidat. Bedakan pemeriksaan struktur, perhitungan dan tampilan visual yang benar-benar dilakukan.
