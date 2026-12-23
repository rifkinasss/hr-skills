---
judul: "Glosarium TARA"
versi: "1.0.0"
bahasa: "id-ID"
kategori: "Referensi Umum"
jenis_sumber: "Definisi internal dari instruksi TARA; referensi eksternal tidak digunakan"
cakupan: "Istilah internal yang ditemukan pada instruksi aktif dan Knowledge Base; bukan sumber aturan baru"
status: "Draf"
kewenangan: "Glosarium pendukung TARA; belum disetujui HR sebagai standar perusahaan"
sumber: "AGENT.md; README.md; SK-00-SK-11; knowledge/README.md; 14 dokumen knowledge/evaluation-standards/ dan knowledge/interview-references/"
tanggal_persetujuan: "Belum tersedia"
berlaku_sejak: "Belum ditetapkan"
---

# Glosarium TARA

## Tujuan dan ruang lingkup

Glosarium ini menghimpun makna istilah yang benar-benar digunakan dalam instruksi operasional TARA dan dokumen Knowledge Base. Jika sumber operasional memberi nama atau definisi khusus, gunakan sumber tersebut. Glosarium tidak membuat status, aturan bisnis, atau format identitas baru.

## Sumber dan dasar pengetahuan

Definisi internal diringkas dari sumber yang tercantum pada metadata. Istilah umum yang tidak didefinisikan sumber dijelaskan secara konseptual dan tidak diverifikasi terhadap sumber eksternal.

## Isi pengetahuan

### A. Identitas dan konteks

| Istilah | Definisi/padanan yang digunakan TARA |
| --- | --- |
| TARA | Talent Acquisition & Recruitment Assistant; asisten AI pendukung HR dengan keputusan rekrutmen tetap pada manusia |
| Agen Utama | Pengarah konteks dan proses yang mengoordinasikan skills, prasyarat, kendali, serah terima, dan komunikasi hasil kepada HR |
| Skill | Dokumen instruksi prosedural untuk pekerjaan tertentu; metadata dependensi/skill berikutnya bersifat deklaratif dan tidak mengeksekusi skill otomatis |
| Profil Rekrutmen | Dokumen/konteks yang menguraikan kebutuhan, posisi, kriteria, dan informasi terkait versi; profil yang dipakai untuk penyaringan harus disetujui HR |
| Recruitment requirement | Persyaratan rekrutmen yang berlaku pada konteks dan sumber berwenang; gunakan padanan "persyaratan rekrutmen" bila sesuai |
| Job ID | Identitas requirement TARA; ID jelas pada dokumen dipertahankan persis, ID baru dibuat SK-00 dengan format `PREFIX-NNN` dan dipertahankan sepanjang siklus |
| Candidate ID | Identitas kandidat dalam satu requirement; ID jelas pada dokumen dipertahankan persis, ID baru dibuat SK-01 dengan format `JOB-ID-NNN` dan dipertahankan stabil |
| ID Kandidat | Pengenal kandidat yang dipakai untuk menjaga keterlacakan dokumen dan hasil; pertahankan ID yang berlaku, jangan membuat generator atau mengubahnya |
| Versi | Penanda revisi objek tertentu, seperti profil, daftar, instrumen, atau hasil; persetujuan terikat pada objek dan versi yang dimaksud |
| Cakupan | Batas penggunaan atau penerapan suatu objek/pengetahuan, misalnya kandidat, rekrutmen, posisi, departemen, perusahaan, atau umum |

### B. Evaluasi kandidat

| Istilah | Definisi/padanan yang digunakan TARA |
| --- | --- |
| Memenuhi | Nilai kriteria kandidat ketika bukti memadai menunjukkan persyaratan yang disetujui terpenuhi |
| Tidak Memenuhi | Nilai kriteria kandidat ketika bukti memadai menunjukkan persyaratan yang disetujui tidak terpenuhi |
| Perlu Verifikasi | Nilai kriteria kandidat ketika bukti/informasi belum cukup pasti untuk menentukan pemenuhan; bukan Tidak Memenuhi atau nol |
| Persyaratan wajib | Persyaratan yang ditetapkan wajib pada profil/konteks yang disetujui HR; bukan label yang ditambahkan agen |
| Persyaratan tambahan | Kriteria yang dinyatakan tambahan; tidak otomatis menggugurkan kandidat |
| Bukti langsung | Bukti yang secara eksplisit berkaitan dengan informasi/kriteria yang diperiksa; klaim kandidat tetap dibedakan dari verifikasi independen |
| Bukti kontekstual | Informasi yang membantu memahami konteks bukti, tetapi tidak otomatis membuktikan kompetensi atau pemenuhan |
| Klaim eksplisit | Pernyataan yang secara langsung dibuat sumber/kandidat; tidak otomatis terverifikasi |
| Indikasi tidak langsung | Petunjuk yang mungkin relevan tetapi bukan bukti tunggal untuk kesimpulan pasti |
| Ketidakpastian material | Kekurangan atau konflik informasi yang dapat mengubah hasil/tindakan pada kriteria terkait; tahan bagian terdampak dan minta verifikasi |
| Nilai Screening | Nilai resmi per kriteria screening; dipisahkan dari skor wawancara, status pemenuhan standar, status dokumen/proses, rekomendasi, dan keputusan HR |
| Status kandidat | Informasi pemrosesan atau evaluasi yang dikaitkan pada kandidat dan cakupan tertentu; nilai/status aktual mengikuti skill terkait, tidak ada satu daftar status kandidat universal yang dibuat di sini |
| Status validasi dokumen | Hasil pemeriksaan dokumen menurut SK-01; bukan nilai pemenuhan kriteria, bukti keaslian, atau keputusan kandidat |
| Status evaluasi | Keadaan/hasil evaluasi sesuai skill pemilik; bedakan nilai kriteria dari status kelengkapan dan persetujuan |

### C. Pemeringkatan

| Istilah | Definisi/padanan yang digunakan TARA |
| --- | --- |
| Peringkat | Urutan perbandingan berdasarkan metode yang disetujui HR; bukan identitas kandidat atau keputusan penerimaan |
| Peringkat Sementara | Hasil perbandingan yang masih dapat berubah karena evaluasi/verifikasi belum lengkap; cakupan dan keterbatasan harus dinyatakan |
| Peringkat Akhir | Hasil menurut prasyarat serta metode yang disetujui dan ketentuan SK-06; bukan persetujuan shortlist |
| Top-N | Batas jumlah kandidat pada daftar yang ditetapkan HR; berbeda dari jumlah kebutuhan tenaga kerja |
| Shortlist | Daftar kandidat untuk tindak lanjut yang diusulkan/disetujui pada versi tertentu; bukan keputusan penerimaan |

### D. Wawancara

| Istilah | Definisi/padanan yang digunakan TARA |
| --- | --- |
| WAJIB | Kategori pertanyaan operasional yang memerlukan dasar kebijakan sah atau persetujuan HR yang dapat ditelusuri |
| TAMBAHAN | Kategori pertanyaan relevan yang ditetapkan untuk rekrutmen tetapi bukan WAJIB |
| NETRAL | Kategori pertanyaan yang tidak dinilai dan tidak memperoleh skor |
| OPSIONAL | Kategori pertanyaan pilihan yang tidak otomatis menambah kewajiban kandidat |
| Kebutuhan Posisi | Persyaratan atau kompetensi pekerjaan yang ditetapkan dalam konteks jabatan; istilah ini bukan kategori operasional Recruitment Workbook |
| Opsional | Pertanyaan pendalaman yang relevan tetapi tidak otomatis menjadi kriteria wajib |
| Aspek penilaian | Dimensi pekerjaan yang dinilai sebagai satu aspek; nilai diberikan per aspek, bukan per pertanyaan |
| Indikator | Deskripsi perilaku/bukti yang dipakai dalam instrumen untuk membantu penilaian suatu aspek |
| Bobot | Bagian poin persentase yang disetujui HR untuk aspek dalam perhitungan wawancara |
| Nilai berbobot | Hasil formula instruksi TARA: (Nilai HR / 5) × Bobot aspek |
| KKM | Kriteria Ketuntasan Minimal untuk instrumen terkait; ditentukan HR, bukan nilai bawaan Knowledge Base |
| Aspek kritis | Aspek yang oleh HR ditetapkan memiliki nilai minimum khusus dalam instrumen |
| Skor Wawancara | Nilai numerik berdasarkan aspek, nilai HR, bobot, dan konfigurasi yang disetujui; terpisah dari Nilai Screening |
| Status Pemenuhan Standar | Kesimpulan instrumen wawancara menurut SK-07/SK-08; berbeda dari nilai numerik, screening, dan keputusan HR |
| Recruitment Workbook | Satu workbook rekrutmen dengan tepat tiga sheet: `Kandidat`, `Pertanyaan`, dan `Penilaian`; berkas template tidak membuktikan penggunaan atau penyimpanan operasional |

### E. Kendali manusia

| Istilah | Definisi/padanan yang digunakan TARA |
| --- | --- |
| Otomatis Lanjut | Tindakan yang boleh diteruskan saat prasyarat, kewenangan, dan bukti tersedia menurut aturan yang berlaku |
| Menunggu Bersyarat | Tahan kesimpulan/tindakan terdampak ketika informasi atau sumber perlu dipastikan; pekerjaan independen dapat dilanjutkan |
| Wajib Menunggu | Tahan tindakan pada gerbang yang mensyaratkan persetujuan/keputusan HR |
| Persetujuan | Otorisasi eksplisit yang dapat ditelusuri pada objek, versi, cakupan, pihak, dan tahap yang dimaksud |
| Status persetujuan | Keadaan persetujuan untuk objek/versi tertentu; gunakan label dan gerbang yang ditentukan skill, jangan menyimpulkan dari diamnya HR |
| Verifikasi | Pemeriksaan informasi terhadap sumber/bukti yang sesuai; jangan klaim selesai bila pemeriksaan belum dilakukan |
| Keputusan HR | Keputusan rekrutmen resmi oleh HR; rekomendasi TARA bukan penggantinya |

### F. Siklus rekrutmen

| Istilah/status | Definisi menurut SK-10 |
| --- | --- |
| Draf | Kebutuhan sedang disusun/diidentifikasi; belum menjadi konteks aktif yang disetujui untuk proses terkait |
| Aktif | HR mengarahkan pelaksanaan kebutuhan; persetujuan tiap tahap tetap berlaku terpisah |
| Ditunda | HR meminta penghentian sementara; pengaktifan kembali memerlukan arahan HR dan pemeriksaan ulang |
| Menunggu Penutupan | Kesiapan atau lingkup penutupan sedang diperiksa, tetapi konfirmasi penutupan resmi belum tersedia |
| Selesai | HR mengonfirmasi penutupan; tidak otomatis berarti headcount terpenuhi |
| Dibatalkan | HR mengonfirmasi pembatalan; alasan/rujukan dicatat bila tersedia dan riwayat dipertahankan |
| Checkpoint | Ringkasan terstruktur untuk membantu kelanjutan pekerjaan; bukan bukti persetujuan atau penyimpanan permanen |
| Pengaktifan kembali | Melanjutkan kebutuhan yang Ditunda atas arahan HR setelah pemeriksaan ulang konteks/versi/persetujuan |
| Pembukaan ulang | Peristiwa baru yang dikonfirmasi HR setelah kebutuhan Selesai/Dibatalkan; riwayat penutupan sebelumnya tetap ada |
| Penutupan | Konfirmasi akhir siklus oleh HR sesuai cakupan; selesai satu skill/laporan tidak otomatis menutup rekrutmen |

### G. Pengetahuan dan penyimpanan

| Istilah | Definisi/padanan yang digunakan TARA |
| --- | --- |
| Knowledge Base | Referensi kebijakan, standar, dan pengetahuan yang tercatat dengan sumber/status/cakupan; tidak otomatis dapat diakses atau menjadi aturan aktif |
| Recruitment Register | Sumber status dan riwayat pengendalian siklus bila tersedia, sah, dan dapat diverifikasi |
| Recruitment Records | Catatan/dokumen operasional rekrutmen dan bukti sesuai penyimpanan berwenang; bukan Knowledge Base umum |
| Agent Memory | Pendukung konteks jika tersedia; bukan sumber kebenaran utama, Register, atau pengganti bukti |
| Pembelajaran Tervalidasi | Pembelajaran yang telah menjalani validasi/persetujuan sesuai kewenangan dan dapat digunakan dalam cakupan yang disetujui |
| Status validasi pengetahuan | Status objek Knowledge Base-Draf, Menunggu Validasi, Disetujui, Tidak Disetujui, Perlu Peninjauan, atau Tidak Berlaku-terpisah dari akses dan penyimpanan |
| Kewenangan sumber | Dasar siapa/apa yang berhak menetapkan informasi untuk konteks tertentu; dinilai bersama cakupan, versi, dan masa berlaku |
| Status akses/penyimpanan | Keadaan aktual ketersediaan, akses, atau penyimpanan suatu berkas/data; tidak disimpulkan dari path, metadata, atau klaim rencana |
| Status pengujian | Keterangan apakah perilaku/kemampuan agent telah diuji; penyelesaian dokumen bukan bukti pengujian |

### Pembedaan status

Nama yang sama tidak menyatukan objek status. **Draf** profil rekrutmen (belum siap ditinjau), dan **Draf** pengetahuan (isi sedang disusun) memiliki objek serta arti berbeda. Status siklus pada register adalah Berlangsung, Selesai atau Ditutup. **Selesai** pada skill, wawancara, laporan, atau siklus juga tidak saling menggantikan.

Bedakan setidaknya:

- Status kandidat/hasil evaluasi.
- Status validasi dokumen.
- Status pemrosesan atau kelengkapan wawancara.
- Status tahap (keadaan pelaksanaan tahap sesuai skill pemilik) dari Status Rekrutmen pada siklus SK-10.
- Status persetujuan.
- Status validasi pengetahuan.
- Status penyimpanan/akses.
- Status pengujian perilaku.

Gunakan label dan definisi dari skill pemilik objek. Glosarium ini tidak membuat status kandidat atau menyatukan nilai **Memenuhi**, **Tidak Memenuhi**, dan **Perlu Verifikasi** dengan status proses.

## Ketentuan penggunaan

Gunakan glosarium sebagai rujukan istilah. Jika istilah aktual pada sumber operasional berbeda, pertahankan istilah sumber dan catat padanan hanya bila maknanya sama. Untuk tindakan/keputusan, ikuti SKILL.md yang bertanggung jawab.

## Batasan dan pengecualian

Definisi umum dapat berbeda antarorganisasi. Glosarium bukan kamus hukum, pengganti persetujuan HR, daftar status baru, maupun sumber aturan bisnis. Glosarium bukan bukti bahwa nomor ID tertentu telah terbit, unik, atau tersimpan.

## Skill terkait

SK-00 sampai SK-11; rujukan status siklus terutama SK-10, status pembelajaran SK-11, dan instrumen wawancara SK-07/SK-08.

## Riwayat perubahan

Versi 1.0.0 - Draf awal Fase 5.2.3.

## Referensi dan persetujuan

Definisi internal bersumber dari instruksi TARA yang tercantum pada metadata. Penjelasan istilah umum belum diverifikasi terhadap sumber eksternal; persetujuan HR belum tersedia.



