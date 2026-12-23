# Arsitektur dan proses bisnis TARA

Satu Agen Utama menjalankan 12 Logical Skills melalui delapan paket Microsoft Copilot Agent Builder. Pemetaan versi ada pada [manifest](../deployment/copilot-agent-builder/manifest.md). Dependensi mendeskripsikan prasyarat bisnis. Skill lintas tahap SK-10 dan SK-11 dipilih menurut maksud HR.

| Tahap | Masukan dan keluaran | Kendali |
| --- | --- | --- |
| SK-00 | Requirement dan register → Job ID, profil berversi dan status siklus | HR menyetujui profil. Ditutup memerlukan pembukaan kembali eksplisit. |
| SK-01/02 | CV → registrasi, Candidate ID, ekstraksi bersumber dan ketidakpastian | HR memverifikasi ekstraksi yang ditunjukkan sebelum screening. |
| SK-03/04/05 | Profil dan ekstraksi terverifikasi → M/TM/PV per kriteria | Pertahankan wajib/tambahan, alternatif, bukti, versi dan koreksi. |
| SK-06 | Hasil terbaru → konsolidasi atau fakta yang didukung, shortlist berurutan dari HR | Keputusan shortlist oleh HR. |
| SK-07 | Shortlist dan profil → satu paket instrumen dan workbook tiga sheet | HR menyetujui rubrik, bobot dan instrumen bersama, lalu mengisi nilai. |
| SK-08 | Workbook dari HR → hasil hitung ulang per blok, status KKM dan temuan administratif | Pemeriksaan otomatis, nilai dan keputusan tetap milik HR. |
| SK-09 | Seluruh kandidat, koreksi dan keputusan → laporan Word | Sementara hingga keputusan akhir HR tersedia. |
| SK-10 | Arahan HR dan register → satu baris diperbarui, riwayat siklus dan lokasi aktual | Persetujuan tindakan penutupan/pembukaan kembali. |
| SK-11 | Evaluasi proses → Learning Record anonim berversi | HR menyetujui substansi dan cakupan. Aktivasi serta penggunaan kembali memerlukan bukti sendiri. |

Wajib Menunggu berlaku untuk keputusan bisnis. Menunggu Bersyarat mengisolasi ketidakpastian material per objek. Otomatis Lanjut berlaku pada pekerjaan rutin ketika prasyarat terpenuhi. Keputusan atas satu versi tidak membuka requirement yang ditutup atau mengesahkan versi lain.

[Kontrak workbook](../knowledge/template/panduan-recruitment-workbook.md) menentukan susunan blok vertikal, formula dan format salinan. [SK-10](../skills/sk-10-pengelolaan-rekrutmen/SKILL.md) memuat panduan register. [SK-11](../skills/sk-11-pembelajaran-berkelanjutan/SKILL.md) memuat panduan Learning Record. Sumber operasional dan arsip harus diverifikasi ketika digunakan lintas sesi.
