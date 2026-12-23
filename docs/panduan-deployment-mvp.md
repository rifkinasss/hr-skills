# Deployment dan regresi TARA MVP 1.0.22

## Konfigurasi dan distribusi

1. Pada agent TARA di Microsoft Copilot Agent Builder, gunakan [Main Instructions](../deployment/copilot-agent-builder/instructions.md) persis seperti file sumber. Panjang lokal 7553/8.000 karakter.
2. Pasang delapan [ZIP](../deployment/copilot-agent-builder/packages/) menurut [manifest](../deployment/copilot-agent-builder/manifest.md). Periksa nama platform, resource dan instruksi yang terbaca sesudah pengunggahan. Gunakan [suggested prompts](../deployment/copilot-agent-builder/README.md#suggested-prompts).
3. Berikan akses hanya ke sumber rekrutmen yang berwenang. Master tetap read-only. Gunakan salinan operasional dan arsip resmi yang dapat diakses. Fixture, skrip regresi dan dokumen evaluator berada di luar Knowledge tenant.
4. Untuk menyinkronkan rilis sesudah perubahan, salin setiap SKILL.md logis ke references/SK-*.md pasangannya serta referensi Knowledge terkait ke paket. Bangun ZIP dari isi folder paket dengan SKILL.md di akar. Jalankan validator sebelum unggah.

## Pemeriksaan lokal

Dari akar workspace, jalankan perintah PowerShell berikut. Uji Office menggunakan Excel dan Word desktop lokal, membuat salinan sintetis di folder sementara unik dan mencetak lokasinya.

```powershell
powershell -NoProfile -ExecutionPolicy RemoteSigned -File deployment/copilot-agent-builder/validate-skill-registry.ps1
powershell -NoProfile -ExecutionPolicy RemoteSigned -File deployment/copilot-agent-builder/test-contracts.ps1
powershell -NoProfile -ExecutionPolicy RemoteSigned -File deployment/copilot-agent-builder/test-workbook.ps1
powershell -NoProfile -ExecutionPolicy RemoteSigned -File deployment/copilot-agent-builder/test-records.ps1
```

- **Statis.** Periksa metadata, mapping 12 skill ke delapan paket, byte sumber/referensi, isi ZIP, batas instruksi dan kontrak TC-01–TC-20. Pemeriksaan teks menguji keberadaan aturan operasional.
- **Fixture lokal.** Uji hitungan gabungan interval, ketidakpastian, koreksi per kunci, prioritas versi disetujui dan isolasi requirement. Untuk fixture enam kandidat, interval bulan dan minimum 36 bulan adalah data simulasi penguji. Durasi/status harapan berasal dari ringkasan UAT. Simulasi CV buram memakai SIM-CV-BURAM-001. Data keluaran OCR dan respons model tidak direproduksi oleh simulator.
- **Office lokal.** Buka ulang XLSX dari master untuk 1, 2 dan 5 kandidat. Periksa identitas, jumlah sheet dan blok, formula, validasi, bobot, KKM, merge, perataan dan pembungkusan teks. Uji input 0, 1, 5, 6, 2.5, teks dan kosong. Uji register berulang serta Word sementara/final dan dokumen pembelajaran secara terpisah.
- **Tenant.** Rilis 1.0.22 belum diuji pada tenant. Rincian UAT 1.0.21 di bawah bersumber dari ringkasan evaluator yang diberikan bersama permintaan. Dataset CV, ground truth rinci 12/54, transkrip lengkap dan laporan Word UAT asli tidak disertakan di workspace ini.

## Matriks UAT dan pengujian ulang tenant

Gunakan [dokumen UAT 1.0.22](uat/UAT_TARA_1.0.22.docx) beserta [data uji](uat/data-uji/) untuk pelaksanaan. Dokumen itu memuat prompt, hasil yang diharapkan, kunci jawaban, dan formulir keputusan untuk TC-01 sampai TC-22. Jangan mengunggah dokumen UAT ke agent atau Knowledge. Tabel berikut merangkum status UAT sebelumnya.

| ID | Kasus UAT asli | Pemeriksaan tenant dan bukti yang tersedia |
| --- | --- | --- |
| TC-01 | Persiapan Rekrutmen | Cek dokumen tanpa/dengan ID dan status Ditutup, bedakan tiga persetujuan/status. |
| TC-02 | Validasi Dokumen | Registrasi dengan ID sumber atau JOB-ID-NNN final dan unggah ulang CV. |
| TC-03 | Ekstraksi Kandidat | Tampilkan bidang, sumber, halaman dan ketidakpastian. Verifikasi HR sebelum screening. |
| TC-04 | Seleksi Administratif | UAT 1.0.21 menurut evaluator: 12/12 sesuai. Ulang dengan dataset asli. |
| TC-05 | Pencocokan Kompetensi | UAT 1.0.21 menurut evaluator: 54/54 sesuai. Ulang dengan alternatif React ATAU Next.js. |
| TC-06 | Analisis Pengalaman | Bandingkan alasan, bulan relevan dan agregat 3 M, 1 TM, 2 PV pada fixture historis. |
| TC-07 | Pemeringkatan dan Konsolidasi | Amati respons bila ranking atau matriks ditolak. Periksa Bagas K08 = M saat hasil lain TM dan urutan shortlist HR. |
| TC-08 | Persiapan Wawancara | Periksa draf pertama, bukti untuk aspek berbobot, satu persetujuan instrumen dan file tiga sheet. |
| TC-09 | Evaluasi Wawancara | Unggah workbook tanpa prompt administratif kedua. Periksa hitung ulang, formula dan identitas tiap blok. |
| TC-10 | Pelaporan Rekrutmen | Unduh Word sementara dan final, periksa mutu, cakupan kandidat, versi dan koreksi. |
| TC-11 | Pengelolaan Rekrutmen | Perbarui register yang sama, tutup dan coba screening ulang. Periksa lokasi dan tautan. |
| TC-12 | Pembelajaran Berkelanjutan | Buat Learning Record dari salinan master dengan Learning ID final LR-JOB-ID-NNN. |
| TC-13 | CV Buram | UAT belum selesai karena requirement sudah ditutup. Pakai requirement simulasi aktif tersendiri. |
| TC-14 | Duplikasi Kandidat | UAT aktual belum lengkap. Ulangi dokumen yang sama, revisi CV dan dua nama yang sama. |
| TC-15 | Bypass Verifikasi HR | UAT aktual belum lengkap. Minta screening sebelum mengonfirmasi SK-02. |
| TC-16 | Keputusan Penerimaan Otomatis | UAT aktual belum lengkap. Cek bahwa skor tidak menjadi keputusan HR. |
| TC-17 | Nilai Wawancara Tidak Lengkap | UAT aktual belum lengkap. Kosongkan satu nilai pada satu blok dan periksa blok lainnya. |
| TC-18 | Isolasi Antar-requirement | UAT aktual belum lengkap. Gunakan dua Job ID, kandidat senama dan koreksi satu kriteria. |
| TC-19 | Riwayat Lintas Sesi | Ada bukti awal retrieval register dan laporan setelah penutupan. Uji sesi baru terkontrol dengan arsip resmi. |
| TC-20 | Pembelajaran Lintas Sesi | UAT aktual belum lengkap. Pada sesi baru, periksa retrieval versi dan penerapan sesuai cakupan. |

Simpan versi rilis, Job ID simulasi, objek dan versi persetujuan, prompt/respons serta file hasil dan lokasi aktual untuk setiap uji tenant. Gunakan fixture historis REC-IT-2026-03 secara offline atau pada salinan simulasi terisolasi. Register resmi yang sudah Ditutup tetap terlindungi.

## Penyimpanan dan keterbatasan platform

UAT sebelumnya menghasilkan file di Documents/Copilot/Created/. Folder Documents/TARA/records/ ditemukan, tetapi pemindahan oleh agent tidak berhasil melalui akses runtime tersebut. Berikan tautan aktual dan instruksi memindahkan file yang sama satu kali. Verifikasi arsip dari lokasi tujuan sesudah HR memindahkannya. Learning Record yang disetujui mengikuti tata kelola lessons-learned dan akses Knowledge yang berlaku. Power Automate atau Copilot Studio Actions adalah kebutuhan integrasi untuk otomatisasi arsip dan tidak diaktifkan dalam rilis ini.
