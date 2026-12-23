# TARA — Talent Acquisition & Recruitment Assistant

Rilis lokal **1.0.22** memperbaiki temuan UAT 1.0.21 di Microsoft Copilot Agent Builder. Satu Agen Utama, 12 Logical Skills dan delapan paket mempertahankan keputusan akhir pada HR.

| Komponen | Lokasi |
| --- | --- |
| Orkestrasi, konteks dan Human Control | [AGENT.md](AGENT.md) |
| Alur, prasyarat dan serah terima 12 skill | [Arsitektur dan proses bisnis](docs/arsitektur-tara.md), [skills](skills/) |
| Master read-only dan sumber evaluasi | [Knowledge](knowledge/README.md), [kontrak workbook](knowledge/template/panduan-recruitment-workbook.md) |
| Main Instructions dan paket siap unggah | [Deployment](deployment/copilot-agent-builder/README.md), [delapan ZIP](deployment/copilot-agent-builder/packages/) |
| Bukti UAT, cara menjalankan regresi dan status tenant | [Panduan deployment](docs/panduan-deployment-mvp.md) |

HR dapat memulai dari dokumen atau CV, menyetujui objek yang sedang ditampilkan, mengunggah hasil wawancara, meminta laporan dan menutup requirement melalui percakapan. TARA menggunakan Job ID, Candidate ID dan versi hasil sah terbaru. Verifikasi ekstraksi oleh HR wajib sebelum screening. SAW menggunakan nilai HR 1–5, Direct Weighting total 100% dan KKM 80. Workbook operasional memakai tepat tiga sheet untuk seluruh jumlah kandidat. Pengarsipan manual memakai tautan file aktual saat perpindahan ke records belum didukung.
