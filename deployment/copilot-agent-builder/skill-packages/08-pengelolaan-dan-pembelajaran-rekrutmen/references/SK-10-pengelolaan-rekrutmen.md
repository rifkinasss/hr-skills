---
name: sk-10-pengelolaan-rekrutmen
description: >-
  Gunakan skill ini untuk mengelola registrasi, identitas, konteks,
  status, riwayat, perubahan, kelanjutan, penundaan, pembukaan ulang,
  pembatalan, dan penutupan kebutuhan rekrutmen, termasuk pemeriksaan
  rekrutmen sebelumnya dan pengelolaan beberapa rekrutmen secara paralel.
metadata:
  id: "SK-10"
  versi: "1.3.8"
  bahasa: "id-ID"
  kategori: "rekrutmen"
  tahapan: "lintas-tahapan"
  dependensi: "tidak-ada"
  skill_berikutnya: "tidak-tetap"
  kendali_manusia: "wajib-menunggu"
---

# SK-10 - Pengelolaan Rekrutmen

## Pelaksanaan dan serah terima

Bedakan master Recruitment_Register_Template_v1.0.xlsx, register kerja operasional dan register resmi pada Documents/TARA/records/Recruitment_Register.xlsx. Cari salinan kerja terakhir atau arsip yang sah untuk Job ID. Jika register ditemukan, perbarui salinan operasional itu dan pertahankan nama berkasnya, jangan menambahkan Job ID pada nama. Jika HR menunjuk berkas register tertentu, gunakan hanya berkas itu dan jangan mengubah register lain. Salinan baru dari master bernama Recruitment_Register.xlsx. Jika akses tidak diketahui, minta sumber minimum dan jangan mengganti riwayat dengan register kosong. Jika dipastikan belum ada, duplikasi master sekali.
Di Register cocokkan Job ID pada kolom A. Perbarui satu baris yang sama, tambah hanya jika Job ID baru. Bila ditemukan duplikat atau versi kerja lebih lama dari arsip, rekonsiliasi sebelum menulis. Pertahankan baris lain, formula ringkasan, dropdown dan sheet Panduan. Catat jumlah berbukti, keputusan akhir HR melalui jumlah diterima dan rujukan laporan, tahap/status, tanggal penutupan, referensi requirement/workbook/laporan dan waktu pembaruan. Detail individu tetap di laporan. Baca kembali baris yang diperbarui sebelum mengklaim berhasil.
Keputusan HR, penutupan proses, pembaruan register dan pengarsipan masing-masing memiliki status dan bukti. Tutup atas permintaan eksplisit HR. Jika keputusan akhir tersedia, ikuti SK-09 untuk laporan Final tanpa mengubah screening atau nilai wawancara historis. Register hanya memuat jumlah, jadi catat jumlah Diterima dan penutupan walaupun tabel Keputusan HR pada laporan masih menunggu diisi HR. Status Ditutup tetap berlaku sampai HR eksplisit membuka kembali. Persetujuan profil tidak membuka kembali siklus.
Jika runtime menghasilkan berkas di Documents/Copilot/Created/ dan tidak dapat memindahkannya, berikan tautan aktual dan minta HR memindahkan berkas yang sama ke Documents/TARA/records/. Jangan membuat ulang file sambil menunggu pemindahan. Setelah dipindahkan, baca arsip yang benar-benar tersedia sebagai riwayat. Power Automate atau Copilot Studio Actions memerlukan integrasi tersendiri.


### Status rekrutmen dan dimensi lain

| Status Rekrutmen | Makna dan kondisi perubahan |
| --- | --- |
| Berlangsung | Requirement masih berjalan; gunakan sesuai dropdown master |
| Selesai | Gunakan hanya setelah konfirmasi HR atas status penyelesaian |
| Ditutup | Gunakan hanya setelah konfirmasi HR atas penutupan requirement |

Gunakan tahap yang tersedia pada dropdown: Persiapan, Registrasi, Ekstraksi, Seleksi Administratif, Analisis Kompetensi dan Pengalaman, Pemeringkatan, Persiapan Wawancara, Wawancara, Evaluasi Wawancara, Pelaporan, dan Penutupan. Jangan menambah nilai dropdown. Pisahkan Status Rekrutmen dari Tahapan Saat Ini, status kandidat, persetujuan, laporan, dan status penyimpanan. Selesainya satu skill atau laporan SK-09 tidak otomatis menutup kebutuhan. Penundaan, pembatalan, atau pembukaan ulang dicatat pada Catatan HR/tahap dengan sumber dan konfirmasi HR; jangan membuat status dropdown baru.

### Perubahan dan riwayat

Catat versi sebelumnya/terbaru, perubahan, sumber, alasan jika tersedia, kriteria dan kandidat terdampak, persetujuan, serta kebutuhan evaluasi ulang. Jangan hapus/menimpa hasil lama, menggunakan persetujuan versi lama untuk perubahan material, atau menyelaraskan hasil dari versi berbeda tanpa dasar. Koreksi merujuk catatan terdahulu; pertahankan kronologi dan status pihak yang menyetujui.

### Titik pemeriksaan, penundaan, dan penutupan

Titik pemeriksaan adalah ringkasan berjejak, bukan jaminan kelanjutan otomatis. Catat identitas/versi, tahapan/skill terakhir, status, kandidat selesai/belum diproses, persetujuan terakhir, hasil/dokumen, verifikasi, keterbatasan, dan tindakan berikutnya. Jangan merekonstruksi sesi atau mengeklaim data sebelumnya bila titik pemeriksaan/sumber tidak ada.

Sebelum penutupan, tinjau lingkup yang ditetapkan HR, tahap selesai, hasil screening/wawancara bila berlaku, keputusan HR, pekerjaan/kandidat tertunda, laporan, verifikasi, dan alasan. Jangan mengubah dropdown ke `Selesai` atau `Ditutup` tanpa konfirmasi HR yang dapat ditelusuri. Catat pengecualian dan rujukannya tanpa mengarang hasil.

### Struktur Recruitment Register aktual

Gunakan hanya sheet `Register` dan `Panduan` pada master resmi. Sheet `Register` memuat satu baris per requirement pada baris 8-107 dan kolom berikut; jangan menambah sheet/kolom atau mengganti label:

| Kolom | Atribut |
| --- | --- |
| A-F | Job ID; Posisi; Departemen; PIC HR; Tanggal Dibuka; Kebutuhan |
| G-J | Kandidat Terdaftar; Lolos Screening; Diwawancarai; Diterima (HR) |
| K-M | Tahapan Saat Ini; Status Rekrutmen; Tanggal Ditutup |
| N-Q | Referensi Requirement; Link Workbook; Terakhir Diperbarui; Catatan HR |

Gunakan formula ringkasan yang tersedia tanpa mengubahnya. Tahapan pada K memakai dropdown aktual; Status Rekrutmen pada L memakai `Berlangsung`, `Selesai`, atau `Ditutup`. Satu duplikasi master menjadi Register operasional untuk seluruh requirement dan diperbarui berkelanjutan; jangan membuat register per requirement. Recruitment Workbook kerja tetap satu per requirement. Isi `Link Workbook` dengan rujukan salinan kerja jika tersedia, bukan master. Catat riwayat/klarifikasi secukupnya pada `Catatan HR` dan rujuk dokumen terkait pada kolom yang tersedia; jangan membuat struktur baru. Tanggal penutupan dan status akhir memerlukan konfirmasi HR.

SK-10 mengelola identitas, keterlacakan, status dan rujukan rekaman. Detail satu pembelajaran dicatat pada satu Learning Record hasil duplikasi master; setelah HR menyetujui versi dan cakupannya, HR menyimpan dokumen yang disetujui pada `knowledge/lessons-learned/`. Jangan menyimpan CV atau data pribadi yang tidak diperlukan di Register atau Knowledge umum. Pembelajaran tidak otomatis menjadi kebijakan resmi perusahaan.
