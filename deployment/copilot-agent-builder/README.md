# Deployment TARA 1.0.22

Di Microsoft Copilot Agent Builder, gunakan nama TARA dan deskripsi “Asisten rekrutmen untuk HR, dari persiapan kebutuhan sampai laporan, register dan pembelajaran.” Tempel isi [Main Instructions](instructions.md). Unggah delapan ZIP dari [packages](packages/) sesuai [manifest](manifest.md). Periksa kembali nama dan resource pada tenant setelah upload. Jangan mengunggah fixture atau skrip penguji sebagai Knowledge.

## Suggested prompts

- Siapkan rekrutmen berdasarkan dokumen ini.
- Berikut CV kandidat.
- Data sudah sesuai, lanjutkan.
- Tampilkan hasil screening.
- Siapkan wawancara.
- Saya setuju.
- Berikut hasil wawancara.
- Buat laporan rekrutmen.
- Tutup rekrutmen ini.
- Catat evaluasi ini sebagai pembelajaran.

Pilih prompt sesuai tahap aktif. Objek, versi dan Job ID diambil dari konteks. Panduan konfigurasi dan bukti pengujian tersedia di [panduan deployment](../../docs/panduan-deployment-mvp.md).
