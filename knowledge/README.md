# Knowledge Base TARA

## Kedudukan dan penggunaan

`knowledge/` adalah sumber tunggal pengetahuan dan referensi TARA. Instruksi pelaksanaan berada di Logical Skills; Knowledge menyediakan sumber rujukan, bukan pengganti prosedur, bukti kandidat, persetujuan HR, atau keputusan rekrutmen. Gunakan hanya materi yang relevan, dapat ditelusuri, dan sesuai status serta cakupannya.

Jangan memasukkan log mentah, riwayat percakapan, backup, dataset kandidat, expected results evaluator, atau output rekrutmen individual sebagai pengetahuan global. Materi hasil proses hanya dapat dipertimbangkan oleh SK-11 setelah pemisahan fakta dan interpretasi, validasi sumber, persetujuan yang sesuai, minimisasi data, serta penetapan cakupan penggunaan ulang.

## Struktur yang dipertahankan

| Folder | Fungsi |
| --- | --- |
| `evaluation-standards/` | Standar bukti, evaluasi, kriteria dan pemeringkatan yang berstatus Draf sampai divalidasi sesuai tata kelola. |
| `general-references/` | Glosarium dan referensi istilah, pendidikan, hubungan kerja, jabatan, serta kualifikasi. |
| `interview-references/` | Bank pertanyaan, indikator dan referensi wawancara. Pertanyaan operasional tetap memerlukan persetujuan HR. |
| `job-references/` | Kerangka dan referensi jabatan; bukan requirement rekrutmen otomatis. |
| `lessons-learned/` | Tata kelola pembelajaran yang divalidasi. Belum ada pembelajaran operasional tervalidasi yang disimpan. |
| `policies/` | Panduan klasifikasi kebijakan. Belum ada kebijakan perusahaan resmi yang tersedia. |
| `template/` | Tiga master template final dan read-only: Recruitment Workbook, Recruitment Register, Learning Record, serta panduan workbook. |

Struktur dan nama folder di atas dipertahankan. Ketiga master di `template/` merupakan sumber resmi final yang disediakan developer. Master Register menggunakan sheet dan kolom aktualnya sesuai SK-10; satu salinan menjadi Register operasional berkelanjutan. Learning Record mengikuti atribut dokumen aktual SK-11. Master tidak boleh dimodifikasi. Template profil, laporan, dan kebijakan resmi perusahaan belum tersedia. Jangan membuat pengganti.

## Status dan validasi

Referensi Knowledge yang telah ada berstatus Draf sesuai metadata masing-masing; panduan kategori `policies/` dan `lessons-learned/` tidak mengubah status itu. Master Template `template/Recruitment_Workbook_Template_v1.0.xlsx` adalah read-only dan harus diduplikasi sebelum digunakan, satu workbook per requirement. Formula K9:K20, K21, dan I23 mencakup seluruh 12 aspek dan lulus tujuh skenario kalkulasi Excel pada salinan sementara. Tidak ada validasi data di sheet Penilaian. Pemetaan Nilai/Bobot/Total adalah I/J/K. Gunakan Direct Weighting dengan bobot angka 0-100 total 100, SAW skala 1-5, dan KKM 80 setelah persetujuan HR sebelum wawancara. KKM bukan keputusan akhir penerimaan. Lihat `template/panduan-recruitment-workbook.md` untuk temuan teknis dan batas pengujian.

Pembaruan Knowledge memerlukan sumber, versi, pemilik kewenangan, cakupan, bukti validasi dan persetujuan yang dapat ditelusuri. Konflik material ditahan untuk verifikasi; versi terbaru tidak otomatis menjadi versi yang berlaku.

## Panduan salinan operasional

Gunakan [panduan workbook](template/panduan-recruitment-workbook.md), [panduan register SK-10](../skills/sk-10-pengelolaan-rekrutmen/SKILL.md) dan [panduan Learning Record SK-11](../skills/sk-11-pembelajaran-berkelanjutan/SKILL.md). Verifikasi file kerja dan lokasi aktual secara terpisah dari persetujuan substansi. Selama file berada di Documents/Copilot/Created/, berikan tautannya dan instruksi pemindahan manual ke tujuan yang berlaku.
