---
name: sk-07-persiapan-wawancara
description: >-
  Gunakan skill ini setelah HR menyetujui daftar kandidat
  wawancara untuk menyiapkan Recruitment Workbook tiga
  sheet dengan profil kandidat, pertanyaan terstruktur,
  dan rubrik wawancara berbobot 1-5 yang dikonfigurasi
  serta disetujui HR untuk digunakan pewawancara dan
  diserahkan ke evaluasi wawancara.
metadata:
  id: "SK-07"
  versi: "1.6.10"
  bahasa: "id-ID"
  kategori: "rekrutmen"
  tahapan: "persiapan-wawancara"
  dependensi: "sk-06-pemeringkatan-kandidat"
  skill_berikutnya: "sk-08-evaluasi-wawancara"
  kendali_manusia: "wajib-menunggu"
---

# SK-07 - Persiapan Wawancara

## Pelaksanaan dan serah terima

Mulai dari profil dan urutan shortlist yang disetujui. Baca master atau resource identik sebelum menyusun instrumen. Gunakan tepat 12 aspek dalam urutan master sejak draf pertama. Susun bobot Direct Weighting dengan alasan spesifik terhadap tugas jabatan, total tepat 100%. Gunakan SAW, skala bilangan bulat 1–5, KKM 80 dan aspek kritis/minimum hanya jika disetujui. Kelompok aspek tidak memiliki rasio tetap.
Untuk setiap aspek siapkan definisi dan lima indikator perilaku yang dapat dibedakan (Sangat Kurang, Kurang, Cukup, Baik, Sangat Baik). Petakan bukti yang akan dikumpulkan ke tiap aspek berbobot, termasuk observasi terstruktur atau pertanyaan utama alternatif ketika pertanyaan opsional dilewati. Nilai per aspek berdasarkan bukti, tanpa penghitungan ganda. Pertahankan kesempatan pengumpulan bukti yang sebanding.
Maksimal 5 Wajib, 5 Tambahan, dan 5 gabungan Netral/Opsional. Satu pertanyaan per slot. Netral tidak dinilai. Opsional sesuai kebutuhan. Sajikan pertanyaan dan tujuan, pemetaan bukti, 12 aspek, alasan bobot, rubrik lengkap 1–5 serta konfigurasi sebagai satu paket persetujuan HR. Setelah disetujui, langsung siapkan salinan operasional dan serahkan tautan file yang diperiksa. Wajib Menunggu wawancara dan nilai HR sebelum SK-08.

## Pembuatan berkas

Setelah HR menyetujui shortlist dan instrumen, buat workbook dengan `scripts/buat_workbook.py`. Skrip berada di paket skill ini dan menerapkan struktur, rumus, dropdown dan format di bawah pada salinan master. Jangan menulis kode pembuat workbook sendiri selama skrip dapat dijalankan.

1. Jalankan `python scripts/buat_workbook.py --contoh` untuk melihat kerangka data. Isi dari versi yang disetujui. Salin pertanyaan, bobot dan kelima indikator setiap aspek kata demi kata; jangan meringkas, menyusun ulang atau membuat indikator baru. Isi `hasil_screening` dengan M, TM atau PV menurut syarat wajib, `status_shortlist` dengan keputusan HR, dan `detail` dengan satu baris per kandidat dan kriteria (`nilai` M/TM/PV, `bukti` memuat nama berkas CV). Cantumkan rujukan persetujuan yang benar-benar diberikan HR. Biarkan data yang tidak tersedia kosong.
2. Jalankan `python scripts/buat_workbook.py --data data.json --master references/Recruitment_Workbook_Template_v1.0.xlsx --keluaran <folder>`.
3. Status "dibuat": bandingkan 60 indikator di sheet Penilaian dengan paket yang disetujui HR dan tindak lanjuti "peringatan". Setelah cocok, serahkan berkas dan sebutkan pemeriksaan pada "diperiksa" serta "belum_diperiksa" apa adanya. HR menyimpan berkas ke folder operasional bila penyimpanan langsung tidak tersedia.
4. Status "ditolak": perbaiki data menurut "masalah". Tanyakan HR hanya untuk keputusan atau data yang memang belum ada. Workbook yang sudah ada dapat berisi nilai HR dan tidak boleh ditimpa.
5. Status "gagal" atau skrip tidak dapat dijalankan: sebutkan kendalanya kepada HR dengan bahasa sederhana, lalu buat salinan mengikuti aturan di bawah dengan rubrik yang sama kata demi kata. Jika itu pun tidak bisa, sajikan isi tiap sheet sebagai tabel siap salin, laporkan Selesai Sebagian beserta kendalanya, dan jangan menyebut berkas telah dibuat.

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
