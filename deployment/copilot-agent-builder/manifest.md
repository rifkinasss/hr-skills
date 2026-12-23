# Manifest deployment TARA 1.0.22

Platform MVP adalah Microsoft Copilot Agent Builder. Distribusi lokal berisi delapan ZIP dengan SKILL.md di akar dan salinan sumber pada references/. Main Instructions berjumlah 7553 karakter dari batas 8.000. Pemeriksaan paket dan pengunggahan tenant dicatat terpisah.

## Canonical Skill Registry

| Logical ID dan nama | Folder / nama / versi sumber | ID deployment / nama / versi platform | Prosedur | Resource | Lokasi sumber |
| --- | --- | --- | --- | --- | --- |
| SK-00 - Persiapan Rekrutmen | `sk-00-persiapan-rekrutmen` / `sk-00-persiapan-rekrutmen` / `1.1.7` | DS-01 / Persiapan Rekrutmen / `01-persiapan-rekrutmen` / `1.1.9` | Siapkan kebutuhan, profil dan pemeriksaan status register. | Register operasional bernama `Recruitment_Register.xlsx`; tidak ada template Profil Rekrutmen resmi. | `skills/sk-00-persiapan-rekrutmen/SKILL.md`; statis |
| SK-01 - Validasi Dokumen Kandidat | `sk-01-validasi-dokumen` / `sk-01-validasi-dokumen` / `1.2.8` | DS-02 / Validasi dan Ekstraksi Kandidat / `02-validasi-dan-ekstraksi-kandidat` / `1.1.9` | Registrasikan sebelum ekstraksi, kemudian tunggu verifikasi HR. | Tidak ada template khusus | `skills/sk-01-validasi-dokumen/SKILL.md`; statis |
| SK-02 - Ekstraksi Data Kandidat | `sk-02-ekstraksi-kandidat` / `sk-02-ekstraksi-kandidat` / `1.2.5` | DS-02 / Validasi dan Ekstraksi Kandidat / `02-validasi-dan-ekstraksi-kandidat` / `1.1.9` | Registrasikan sebelum ekstraksi, kemudian tunggu verifikasi HR. | Tidak ada template khusus | `skills/sk-02-ekstraksi-kandidat/SKILL.md`; statis |
| SK-03 - Seleksi Administratif | `sk-03-seleksi-administratif` / `sk-03-seleksi-administratif` / `1.2.5` | DS-03 / Evaluasi dan Penyaringan Kandidat / `03-evaluasi-dan-penyaringan-kandidat` / `1.1.5` | Gunakan metode screening berbasis bukti per kriteria. | Tidak ada template khusus | `skills/sk-03-seleksi-administratif/SKILL.md`; statis |
| SK-04 - Pencocokan Kompetensi | `sk-04-pencocokan-kompetensi` / `sk-04-pencocokan-kompetensi` / `1.2.3` | DS-03 / Evaluasi dan Penyaringan Kandidat / `03-evaluasi-dan-penyaringan-kandidat` / `1.1.5` | Gunakan metode screening berbasis bukti per kriteria. | Tidak ada template khusus | `skills/sk-04-pencocokan-kompetensi/SKILL.md`; statis |
| SK-05 - Analisis Pengalaman | `sk-05-analisis-pengalaman` / `sk-05-analisis-pengalaman` / `1.2.3` | DS-03 / Evaluasi dan Penyaringan Kandidat / `03-evaluasi-dan-penyaringan-kandidat` / `1.1.5` | Gunakan metode screening berbasis bukti per kriteria. | Tidak ada template khusus | `skills/sk-05-analisis-pengalaman/SKILL.md`; statis |
| SK-06 - Pemeringkatan Kandidat | `sk-06-pemeringkatan-kandidat` / `sk-06-pemeringkatan-kandidat` / `1.2.2` | DS-04 / Pemeringkatan Kandidat / `04-pemeringkatan-kandidat` / `1.1.2` | Pisahkan fakta, evaluasi HR dan urutan shortlist. | Tidak ada template khusus | `skills/sk-06-pemeringkatan-kandidat/SKILL.md`; statis |
| SK-07 - Persiapan Wawancara | `sk-07-persiapan-wawancara` / `sk-07-persiapan-wawancara` / `1.6.10` | DS-05 / Persiapan Wawancara / `05-persiapan-wawancara` / `1.3.14` | Siapkan satu paket instrumen dalam kapasitas master. | `Recruitment_Workbook_Template_v1.0.xlsx` salinan identik Master Template; workbook kerja `outputs/JOB-ID/Recruitment_Workbook_JOB-ID.xlsx` | `skills/sk-07-persiapan-wawancara/SKILL.md`; statis |
| SK-08 - Evaluasi Wawancara | `sk-08-evaluasi-wawancara` / `sk-08-evaluasi-wawancara` / `1.5.7` | DS-06 / Evaluasi Wawancara / `06-evaluasi-wawancara` / `1.3.9` | Periksa blok workbook dan hitung ulang nilai HR. | `Recruitment_Workbook_Template_v1.0.xlsx` salinan identik Master Template; nama kerja mengikuti standar Job ID | `skills/sk-08-evaluasi-wawancara/SKILL.md`; statis |
| SK-09 - Pelaporan Rekrutmen | `sk-09-pelaporan-rekrutmen` / `sk-09-pelaporan-rekrutmen` / `1.5.6` | DS-07 / Pelaporan Rekrutmen / `07-pelaporan-rekrutmen` / `1.3.7` | Buat laporan Word sementara atau final. | Tidak ada template laporan resmi; nama berkas memakai `Recruitment_Report_JOB-ID` dan ekstensi yang didukung. | `skills/sk-09-pelaporan-rekrutmen/SKILL.md`; statis |
| SK-10 - Pengelolaan Rekrutmen | `sk-10-pengelolaan-rekrutmen` / `sk-10-pengelolaan-rekrutmen` / `1.3.8` | DS-08 / Pengelolaan dan Pembelajaran Rekrutmen / `08-pengelolaan-dan-pembelajaran-rekrutmen` / `1.3.11` | Kelola register operasional dan Learning Record. | Master Register final/read-only; salinan operasional `records/Recruitment_Register.xlsx`, satu baris per requirement. | `skills/sk-10-pengelolaan-rekrutmen/SKILL.md`; statis |
| SK-11 - Pembelajaran Berkelanjutan | `sk-11-pembelajaran-berkelanjutan` / `sk-11-pembelajaran-berkelanjutan` / `1.4.6` | DS-08 / Pengelolaan dan Pembelajaran Rekrutmen / `08-pengelolaan-dan-pembelajaran-rekrutmen` / `1.3.11` | Kelola register operasional dan Learning Record. | Master Learning Record final/read-only; ID `LR-JOB-ID-NNN`, versi awal 1.0, revisi ID tetap, persetujuan HR versi/cakupan. | `skills/sk-11-pembelajaran-berkelanjutan/SKILL.md`; statis |

## Distribution package

- DS-01 — [ZIP](packages/01-persiapan-rekrutmen.zip), 2647 karakter pada SKILL.md utama.
- DS-02 — [ZIP](packages/02-validasi-dan-ekstraksi-kandidat.zip), 4167 karakter pada SKILL.md utama.
- DS-03 — [ZIP](packages/03-evaluasi-dan-penyaringan-kandidat.zip), 2829 karakter pada SKILL.md utama.
- DS-04 — [ZIP](packages/04-pemeringkatan-kandidat.zip), 2403 karakter pada SKILL.md utama.
- DS-05 — [ZIP](packages/05-persiapan-wawancara.zip), 3094 karakter pada SKILL.md utama.
- DS-06 — [ZIP](packages/06-evaluasi-wawancara.zip), 2771 karakter pada SKILL.md utama.
- DS-07 — [ZIP](packages/07-pelaporan-rekrutmen.zip), 2973 karakter pada SKILL.md utama.
- DS-08 — [ZIP](packages/08-pengelolaan-dan-pembelajaran-rekrutmen.zip), 4748 karakter pada SKILL.md utama.

DS-01 dan DS-08 menyertakan master Register. DS-05 dan DS-06 menyertakan master Workbook, panduan dan referensi wawancara. DS-05 juga menyertakan `scripts/buat_workbook.py` untuk membuat workbook dari salinan master. DS-08 juga menyertakan master Learning Record. Ketiga master wajib identik byte dengan sumber. DS-07 menghasilkan Word tanpa master laporan. Skrip validate-skill-registry.ps1 membandingkan entri ZIP, hash dan registry. Hasil pengujian lokal dan cakupan tenant dirinci dalam panduan deployment.
