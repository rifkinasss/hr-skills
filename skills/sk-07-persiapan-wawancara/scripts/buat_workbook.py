"""Membuat Recruitment Workbook operasional dari salinan master (SK-07).

Pemakaian:
  python buat_workbook.py --contoh > data.json
  python buat_workbook.py --data data.json --master <master.xlsx> --keluaran <folder>

Skrip tidak pernah mengubah master, tidak mengisi nilai wawancara, dan tidak
menimpa workbook yang sudah ada. Keluaran berupa JSON:
  status "dibuat"  (exit 0): berkas tersimpan dan lulus pemeriksaan struktur.
  status "ditolak" (exit 2): data belum lengkap; daftar masalah pada "masalah".
  status "gagal"   (exit 1): kendala teknis; berkas tidak diserahkan.
"""
import argparse
import hashlib
import json
import math
import os
import re
import sys
from copy import copy

ASPEK = ["Kompetensi Teknis", "Pengalaman Kerja", "Komunikasi", "Kerja Sama Tim",
         "Kepemimpinan", "Pemecahan Masalah", "Adaptabilitas", "Inisiatif",
         "Sikap dan Perilaku", "Integritas", "Tanggung Jawab", "Motivasi dan Komitmen"]
KOLOM_KANDIDAT = ["email", "telepon", "domisili", "pendidikan", "pengalaman", "kompetensi",
                  "status_dokumen", "seleksi_administratif", "evaluasi_kompetensi",
                  "evaluasi_pengalaman", "hasil_screening", "status_shortlist", "catatan"]  # D:P
KOLOM_DETAIL = ["id", "tahap", "kriteria", "nilai", "alasan", "bukti",
                "status_verifikasi", "catatan", "versi"]  # A:I
KODE = ("M", "TM", "PV")
BLOK = 21
KKM = 80


class DataDitolak(Exception):
    def __init__(self, masalah):
        super().__init__("data ditolak")
        self.masalah = masalah


def contoh():
    return {
        "jabatan": "Nama jabatan", "job_id": "JOB-001",
        "versi_profil": "v1.0", "versi_workbook": "v1.0",
        "persetujuan_shortlist": "Rujukan pernyataan HR dan versi shortlist",
        "persetujuan_instrumen": "Rujukan pernyataan HR dan versi instrumen",
        "kandidat": [dict({"id": "JOB-001-001", "nama": "Nama kandidat"},
                          **{k: "" for k in KOLOM_KANDIDAT})],
        "detail": [{k: "" for k in KOLOM_DETAIL}],
        "pertanyaan": {
            "wajib": [{"teks": "Pertanyaan", "aspek": [ASPEK[0]]}],
            "tambahan": [{"teks": "Pertanyaan", "aspek": [ASPEK[1]]}],
            "netral_opsional": [{"teks": "Pertanyaan", "jenis": "Netral", "tujuan": "Tujuan"}],
        },
        "aspek": [{"nama": a, "bobot": 0, "indikator": ["", "", "", "", ""],
                   "bukti_lain": "Isi bila bukti tidak berasal dari pertanyaan"} for a in ASPEK],
    }


def teks(nilai):
    """Teks biasa tanpa karakter kontrol yang ditolak XLSX."""
    if nilai is None:
        return ""
    return re.sub(r"[\x00-\x08\x0b\x0c\x0e-\x1f]", "", str(nilai)).strip()


def angka(nilai):
    return isinstance(nilai, (int, float)) and not isinstance(nilai, bool) and math.isfinite(nilai)


def daftar_objek(induk, kunci, label, salah):
    nilai = induk.get(kunci) or []
    if not isinstance(nilai, list) or not all(isinstance(x, dict) for x in nilai):
        salah.append(f"{label} harus berupa daftar objek.")
        return []
    return nilai


def periksa(data):
    salah = []
    if not isinstance(data, dict):
        raise DataDitolak(["Data harus berupa objek JSON."])
    for k in ("jabatan", "job_id", "versi_profil", "versi_workbook"):
        if not teks(data.get(k)):
            salah.append(f"{k} belum diisi.")
    for k in ("persetujuan_shortlist", "persetujuan_instrumen"):
        if not teks(data.get(k)):
            salah.append(f"{k} belum ada. Menunggu persetujuan HR.")

    kandidat = daftar_objek(data, "kandidat", "kandidat", salah)
    if not kandidat:
        salah.append("Daftar kandidat shortlist kosong.")
    ids = [teks(k.get("id")) for k in kandidat]
    for i, k in enumerate(kandidat, 1):
        if not teks(k.get("id")) or not teks(k.get("nama")):
            salah.append(f"Kandidat urutan {i}: id dan nama wajib diisi.")
        for kol in ("seleksi_administratif", "evaluasi_kompetensi", "evaluasi_pengalaman",
                    "hasil_screening"):
            if teks(k.get(kol)) not in ("",) + KODE:
                salah.append(f"Kandidat urutan {i}: {kol} harus M, TM, PV atau kosong.")
        if re.search(r"\.(docx?|pdf|xlsx?|png|jpe?g)\b", teks(k.get("status_shortlist")), re.I):
            salah.append(f"Kandidat urutan {i}: status_shortlist berisi nama berkas. "
                         "Isi keputusan shortlist HR; nama berkas CV ditulis pada bukti.")
    if len(set(ids)) != len(ids):
        salah.append("Candidate ID ganda pada shortlist.")

    for i, d in enumerate(daftar_objek(data, "detail", "detail", salah), 1):
        if any(teks(d.get(k)) for k in KOLOM_DETAIL):
            if teks(d.get("id")) not in ids:
                salah.append(f"Detail baris {i}: Candidate ID tidak ada pada shortlist.")
            if teks(d.get("nilai")) not in ("",) + KODE:
                salah.append(f"Detail baris {i}: nilai harus M, TM, PV atau kosong.")

    tanya = data.get("pertanyaan")
    if not isinstance(tanya, dict):
        salah.append("pertanyaan harus berupa objek.")
        tanya = {}
    tercakup = set()
    for jenis in ("wajib", "tambahan", "netral_opsional"):
        isi = daftar_objek(tanya, jenis, f"pertanyaan.{jenis}", salah)
        if len(isi) > 5:
            salah.append(f"Pertanyaan {jenis}: {len(isi)} butir, kapasitas 5.")
        for i, p in enumerate(isi, 1):
            if not teks(p.get("teks")):
                salah.append(f"Pertanyaan {jenis} nomor {i} kosong.")
            if jenis == "netral_opsional":
                if p.get("jenis") not in ("Netral", "Opsional"):
                    salah.append(f"Pertanyaan {jenis} nomor {i}: jenis harus Netral atau Opsional.")
                continue
            aspek_p = p.get("aspek") or []
            if not isinstance(aspek_p, list):
                salah.append(f"Pertanyaan {jenis} nomor {i}: aspek harus berupa daftar.")
                continue
            for a in aspek_p:
                if a in ASPEK:
                    tercakup.add(a)
                else:
                    salah.append(f"Pertanyaan {jenis} nomor {i}: aspek '{teks(a)}' bukan aspek master.")
    if not tanya.get("wajib"):
        salah.append("Belum ada pertanyaan Wajib.")

    aspek = daftar_objek(data, "aspek", "aspek", salah)
    if [a.get("nama") for a in aspek] != ASPEK:
        salah.append("aspek harus tepat 12 dengan nama dan urutan master.")
    else:
        for a in aspek:
            ind = a.get("indikator")
            if not isinstance(ind, list) or len(ind) != 5 or not all(teks(x) for x in ind):
                salah.append(f"{a['nama']}: perlu lima indikator terisi untuk nilai 1 sampai 5.")
            if not angka(a.get("bobot")) or not 0 <= a["bobot"] <= 100:
                salah.append(f"{a['nama']}: bobot harus angka 0 sampai 100.")
            elif a["bobot"] > 0 and a["nama"] not in tercakup and not teks(a.get("bukti_lain")):
                salah.append(f"{a['nama']}: berbobot tetapi belum punya pertanyaan atau bukti_lain.")
        if all(angka(a.get("bobot")) for a in aspek):
            total = sum(a["bobot"] for a in aspek)
            if total != 100:
                salah.append(f"Jumlah bobot {total:g}, harus tepat 100. Gunakan bobot bilangan bulat.")
    if salah:
        raise DataDitolak(salah)


def isi(sel, nilai):
    """Tulis sebagai teks. Data CV berawalan '=' tidak boleh menjadi formula."""
    nilai = teks(nilai)
    sel.value = nilai or None
    if nilai:
        sel.data_type = "s"


def salin_gaya(asal, tujuan):
    if asal.has_style:
        tujuan._style = copy(asal._style)


def rapikan(ws, area, lebar, halaman=0):
    """Perataan, wrap, font putih pada latar merah dan biru, tinggi baris dan area cetak."""
    from openpyxl.styles import Alignment
    from openpyxl.utils import get_column_letter
    from openpyxl.worksheet.properties import PageSetupProperties
    for i, w in enumerate(lebar, 1):
        ws.column_dimensions[get_column_letter(i)].width = w
    gabung = {}
    for m in ws.merged_cells.ranges:
        gabung[(m.min_row, m.min_col)] = m
    for baris in ws[area]:
        tinggi = 0
        for c in baris:
            c.alignment = Alignment(horizontal="left", vertical="center", wrap_text=True)
            if c.fill.fill_type and c.fill.fgColor.type == "rgb" and c.fill.fgColor.rgb in ("FFC00000", "FF0070C0"):
                f = copy(c.font)
                f.color = "FFFFFFFF"
                c.font = f
            if c.value is None or str(c.value).startswith("="):
                continue
            m = gabung.get((c.row, c.column))
            kolom = range(m.min_col, m.max_col + 1) if m else (c.column,)
            ukuran = c.font.sz or 11
            muat = max(1, sum(lebar[k - 1] for k in kolom if k <= len(lebar)) - 1)
            jml = sum(max(1, math.ceil(len(b) * 1.15 * ukuran / 11 / muat)) for b in str(c.value).split("\n"))
            tinggi = max(tinggi, jml * ukuran * 1.45 / ((m.max_row - m.min_row + 1) if m else 1))
        ws.row_dimensions[baris[0].row].height = min(409, max(18, tinggi + 3))
    # DPI printer tidak sah dari master membuat Excel salah menghitung halaman.
    ws.page_setup.horizontalDpi = ws.page_setup.verticalDpi = None
    ws.print_area = area
    ws.page_setup.orientation = "landscape"
    ws.sheet_properties.pageSetUpPr = PageSetupProperties(fitToPage=True)
    ws.page_setup.fitToWidth = 1
    ws.page_setup.fitToHeight = halaman  # 0 = otomatis


def pasang_daftar(ws, area, pilihan):
    from openpyxl.worksheet.datavalidation import DataValidation
    dv = DataValidation(type="list", formula1=f'"{pilihan}"', allow_blank=True,
                        showErrorMessage=True, errorStyle="stop",
                        errorTitle="Pilihan tidak sah", error=f"Gunakan salah satu: {pilihan}")
    ws.add_data_validation(dv)
    dv.add(area)


def isi_kandidat(ws, data):
    n = len(data["kandidat"])
    detail = [d for d in data.get("detail") or [] if any(teks(d.get(k)) for k in KOLOM_DETAIL)]
    n_detail = max(3, len(detail))
    # Simpan gaya baris master: 9 kandidat, 12 jeda, 13 judul, 14 kepala, 15 data detail.
    gaya = {r: [copy(ws.cell(r, c)._style) for c in range(1, 17)] for r in (9, 12, 13, 14, 15)}
    judul = ws["A13"].value
    kepala = [ws.cell(14, c).value for c in range(1, 17)]
    ws.unmerge_cells("A13:G13")
    akhir = 11 + n + n_detail
    for r in range(9, max(17, akhir) + 1):
        if r < 9 + n:
            g = 9
        elif r == 9 + n:
            g = 12
        elif r == 10 + n:
            g = 13
        elif r == 11 + n:
            g = 14
        else:
            g = 15
        for c in range(1, 17):
            sel = ws.cell(r, c)
            sel.value = None
            sel._style = copy(gaya[g if r <= akhir else 12][c - 1])
    for sel, k in (("C2", "jabatan"), ("C3", "job_id"), ("C4", "versi_profil"), ("C5", "versi_workbook")):
        isi(ws[sel], data[k])
    for i, k in enumerate(data["kandidat"]):
        ws.cell(9 + i, 1).value = i + 1
        isi(ws.cell(9 + i, 2), k["id"])
        isi(ws.cell(9 + i, 3), k["nama"])
        for j, nama in enumerate(KOLOM_KANDIDAT):
            isi(ws.cell(9 + i, 4 + j), k.get(nama))
    ws.cell(10 + n, 1).value = judul
    ws.merge_cells(start_row=10 + n, end_row=10 + n, start_column=1, end_column=7)
    for c, v in enumerate(kepala, 1):
        ws.cell(11 + n, c).value = v
    for i, d in enumerate(detail):
        for j, nama in enumerate(KOLOM_DETAIL):
            isi(ws.cell(12 + n + i, 1 + j), d.get(nama))
    ws.data_validations.dataValidation = []
    pasang_daftar(ws, f"K9:N{8 + n}", "M,TM,PV")
    pasang_daftar(ws, f"D{12 + n}:D{akhir}", "M,TM,PV")
    rapikan(ws, f"A1:P{akhir}", [15, 26, 30, 28, 20, 18, 25, 36, 32, 22, 20, 20, 20, 18, 18, 36])


def isi_pertanyaan(ws, tanya):
    ws.data_validations.dataValidation = []
    for kunci, awal, kol in (("wajib", 6, 3), ("tambahan", 14, 4), ("netral_opsional", 22, 4)):
        for r in range(awal, awal + 5):
            for c in range(1, kol + 1):
                ws.cell(r, c).value = None
        for i, p in enumerate(tanya.get(kunci) or []):
            r = awal + i
            ws.cell(r, 1).value = i + 1
            isi(ws.cell(r, 2), p["teks"])
            isi(ws.cell(r, 3), p["jenis"] if kunci == "netral_opsional" else kunci.capitalize())
            if kunci == "tambahan":
                isi(ws.cell(r, 4), ", ".join(p.get("aspek") or []))
            elif kunci == "netral_opsional":
                isi(ws.cell(r, 4), p.get("tujuan"))
    pasang_daftar(ws, "C6:C10", "Wajib")
    pasang_daftar(ws, "C14:C18", "Tambahan")
    pasang_daftar(ws, "C22:C26", "Netral,Opsional")
    rapikan(ws, "A1:D26", [9, 65, 20, 35], 1)


def rumus(o):
    a, z = 9 + o, 20 + o
    nilai, bobot, bagian = f"I{a}:I{z}", f"J{a}:J{z}", f"K{a}:K{z}"
    total, kkm = f"K{21 + o}", f"K{22 + o}"
    hasil = {f"K{r}": (f'=IFERROR(IF(AND(ISNUMBER(I{r}),I{r}=INT(I{r}),I{r}>=1,I{r}<=5,'
                       f'ISNUMBER(J{r}),J{r}>=0,J{r}<=100),I{r}*J{r}/5,""),"")')
             for r in range(a, z + 1)}
    hasil[total] = f'=IFERROR(IF(AND(COUNT({bagian})=12,SUM({bobot})=100),SUM({bagian}),""),"")'
    hasil[f"I{23 + o}"] = (
        f'=IFERROR(IF({kkm}<>{KKM},"PERIKSA KKM",IF(ISNUMBER({total}),IF({total}>={kkm},"LULUS","TIDAK LULUS"),'
        f'IF(COUNTA({nilai})=0,"BELUM DINILAI",IF(COUNTBLANK({nilai})>0,"BELUM LENGKAP","PERIKSA INPUT/BOBOT")))),'
        f'"PERIKSA INPUT/BOBOT")')
    return hasil


def isi_penilaian(ws, data):
    from openpyxl.worksheet.pagebreak import Break
    gabung = [m for m in list(ws.merged_cells.ranges) if m.min_row >= 5 and m.max_row <= 23]
    batas = [(m.min_row, m.max_row, m.min_col, m.max_col) for m in gabung]
    for i in range(1, len(data["kandidat"])):
        o = BLOK * i
        for r in range(5, 24):
            for c in range(1, 14):
                asal, tujuan = ws.cell(r, c), ws.cell(r + o, c)
                salin_gaya(asal, tujuan)
                if type(asal).__name__ != "MergedCell":
                    tujuan.value = asal.value
        for r1, r2, c1, c2 in batas:
            ws.merge_cells(start_row=r1 + o, end_row=r2 + o, start_column=c1, end_column=c2)
    ws.data_validations.dataValidation = []
    for i, k in enumerate(data["kandidat"]):
        o = BLOK * i
        isi(ws[f"C{5 + o}"], k["id"])
        isi(ws[f"C{6 + o}"], k["nama"])
        for j, a in enumerate(data["aspek"]):
            r = 9 + o + j
            ws[f"C{r}"].value = a["nama"]
            for l, ind in enumerate(a["indikator"]):
                isi(ws.cell(r, 4 + l), ind)
            ws[f"I{r}"].value = None  # Nilai hanya diisi HR.
            ws[f"J{r}"].value = a["bobot"]
        ws[f"K{22 + o}"].value = KKM
        for alamat, f in rumus(o).items():
            ws[alamat].value = f
        pasang_daftar(ws, f"I{9 + o}:I{20 + o}", "1,2,3,4,5")
    rapikan(ws, f"A1:M{23 + BLOK * (len(data['kandidat']) - 1)}",
            [7, 24, 29, 28, 28, 28, 28, 28, 22, 14, 18, 4, 4])
    # Cetak satu kandidat per halaman. Excel mengabaikan pemisah halaman pada mode
    # fit-to-page, jadi skala dihitung dari ukuran blok terbesar dan kertas A4 mendatar.
    n = len(data["kandidat"])
    tinggi = [sum(ws.row_dimensions[r].height or 15
                  for r in range(1 if i == 0 else 5 + BLOK * i, 26 + BLOK * i)) for i in range(n)]
    lebar = sum((ws.column_dimensions[k].width * 7 + 5) * 0.75 for k in "ABCDEFGHIJKLM")
    m = ws.page_margins
    muat = min((11.69 - m.left - m.right) * 72 / lebar, (8.27 - m.top - m.bottom) * 72 / max(tinggi))
    ws.sheet_properties.pageSetUpPr.fitToPage = False
    ws.page_setup.fitToWidth = ws.page_setup.fitToHeight = None
    ws.page_setup.paperSize = ws.PAPERSIZE_A4
    ws.page_setup.scale = max(10, min(100, int(muat * 95)))
    for i in range(1, n):
        ws.row_breaks.append(Break(id=4 + BLOK * i))


def verifikasi(path, data):
    """Buka ulang hasil dan cocokkan dengan data. Mengembalikan daftar masalah."""
    from openpyxl import load_workbook
    wb = load_workbook(path)
    if wb.sheetnames != ["Kandidat", "Pertanyaan", "Penilaian"]:
        return ["Susunan sheet tidak sesuai."]
    kd, pt, pn = (wb[n] for n in wb.sheetnames)
    salah = []
    n = len(data["kandidat"])
    if sum(1 for r in range(1, pn.max_row + 1) if pn.cell(r, 1).value == "Kandidat ID") != n:
        salah.append("Jumlah blok Penilaian tidak sama dengan jumlah kandidat.")
    for i, k in enumerate(data["kandidat"]):
        o = BLOK * i
        cocok = (kd.cell(9 + i, 1).value == i + 1
                 and kd.cell(9 + i, 2).value == teks(k["id"]) == pn[f"C{5 + o}"].value
                 and kd.cell(9 + i, 3).value == teks(k["nama"]) == pn[f"C{6 + o}"].value)
        if not cocok:
            salah.append(f"Identitas kandidat urutan {i + 1} tidak cocok antarsheet.")
        if [pn[f"C{r}"].value for r in range(9 + o, 21 + o)] != ASPEK:
            salah.append(f"Aspek blok {i + 1} tidak sesuai master.")
        if any(pn[f"I{r}"].value is not None for r in range(9 + o, 21 + o)):
            salah.append(f"Nilai HR blok {i + 1} seharusnya kosong.")
        if abs(sum(pn[f"J{r}"].value or 0 for r in range(9 + o, 21 + o)) - 100) > 1e-9:
            salah.append(f"Bobot blok {i + 1} tidak 100.")
        if pn[f"K{22 + o}"].value != KKM or any(pn[a].value != f for a, f in rumus(o).items()):
            salah.append(f"Formula atau KKM blok {i + 1} tidak sesuai.")
        if not any(f"I{9 + o}" in dv and f"I{20 + o}" in dv for dv in pn.data_validations.dataValidation):
            salah.append(f"Dropdown nilai blok {i + 1} tidak ditemukan.")
        if i and any(pn.cell(r, c).value is not None for r in (3 + o, 4 + o) for c in range(1, 14)):
            salah.append(f"Jeda sebelum blok {i + 1} tidak kosong.")
        for j, a in enumerate(data["aspek"]):
            if [pn.cell(9 + o + j, 4 + l).value for l in range(5)] != [teks(x) for x in a["indikator"]]:
                salah.append(f"Rubrik {a['nama']} blok {i + 1} tidak sama dengan data yang disetujui.")
            if pn[f"J{9 + o + j}"].value != a["bobot"]:
                salah.append(f"Bobot {a['nama']} blok {i + 1} tidak sama dengan data yang disetujui.")
        if [kd.cell(9 + i, 4 + j).value or "" for j in range(13)] != [teks(k.get(x)) for x in KOLOM_KANDIDAT]:
            salah.append(f"Kolom data kandidat urutan {i + 1} tidak sesuai data.")
    detail = [d for d in data.get("detail") or [] if any(teks(d.get(x)) for x in KOLOM_DETAIL)]
    for i, d in enumerate(detail):
        if [kd.cell(12 + n + i, 1 + j).value or "" for j in range(9)] != [teks(d.get(x)) for x in KOLOM_DETAIL]:
            salah.append(f"Detail bukti baris {i + 1} tidak sesuai data.")
    for kunci, awal in (("wajib", 6), ("tambahan", 14), ("netral_opsional", 22)):
        harap = [teks(p["teks"]) for p in data["pertanyaan"].get(kunci) or []]
        ada = [pt.cell(r, 2).value for r in range(awal, awal + 5)]
        if ada != harap + [None] * (5 - len(harap)):
            salah.append(f"Pertanyaan {kunci} tidak sesuai data.")
    return salah


def peringatan(data):
    """Kekosongan yang boleh, tetapi perlu dilengkapi bila datanya tersedia."""
    hasil = []
    detail = data.get("detail") or []
    for k in data["kandidat"]:
        if not teks(k.get("hasil_screening")):
            hasil.append(f"{teks(k['id'])}: hasil_screening kosong.")
        if not any(teks(d.get("id")) == teks(k["id"]) and teks(d.get("nilai")) for d in detail):
            hasil.append(f"{teks(k['id'])}: belum ada detail dengan nilai M, TM atau PV.")
    return hasil


def sidik(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def buat(data, master, folder):
    from openpyxl import load_workbook
    periksa(data)
    aman = re.sub(r'[\\/:*?"<>|#%\x00-\x1f]', "_", teks(data["job_id"])).strip(" .")
    tujuan = os.path.join(folder, f"Recruitment_Workbook_{aman}.xlsx")
    if os.path.exists(tujuan):
        raise DataDitolak(["Workbook untuk Job ID ini sudah ada dan mungkin berisi nilai HR. "
                           "Gunakan berkas itu atau simpan versi baru di folder lain."])
    awal = sidik(master)
    wb = load_workbook(master)
    isi_kandidat(wb["Kandidat"], data)
    isi_pertanyaan(wb["Pertanyaan"], data["pertanyaan"])
    isi_penilaian(wb["Penilaian"], data)
    wb.calculation.fullCalcOnLoad = True
    os.makedirs(folder, exist_ok=True)
    sementara = tujuan + ".tmp.xlsx"
    try:
        wb.save(sementara)
        masalah = verifikasi(sementara, data)
        if sidik(master) != awal:
            masalah.append("Master berubah selama proses.")
        if masalah:
            raise RuntimeError("Pemeriksaan buka ulang gagal: " + " ".join(masalah))
        os.rename(sementara, tujuan)
    finally:
        if os.path.exists(sementara):
            os.remove(sementara)
    return {
        "status": "dibuat", "berkas": tujuan, "jumlah_kandidat": len(data["kandidat"]),
        "diperiksa": ["buka ulang", "tiga sheet", "identitas dan urutan", "blok dan jeda", "12 aspek", "rubrik sama dengan data",
                      "bobot 100", "KKM 80", "teks formula", "dropdown", "nilai HR kosong", "master utuh"],
        "belum_diperiksa": ["hasil hitung formula di Excel", "tampilan visual",
                            "kesamaan data dengan paket yang disetujui HR"],
        "peringatan": peringatan(data),
    }


def main():
    p = argparse.ArgumentParser(description="Buat Recruitment Workbook dari salinan master.")
    p.add_argument("--contoh", action="store_true", help="cetak kerangka data JSON")
    p.add_argument("--data")
    p.add_argument("--master")
    p.add_argument("--keluaran", default=".")
    a = p.parse_args()
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    if a.contoh:
        print(json.dumps(contoh(), ensure_ascii=False, indent=2))
        return 0
    if not a.data or not a.master:
        p.error("--data dan --master wajib diisi")
    try:
        with open(a.data, encoding="utf-8-sig") as f:
            data = json.load(f)
        hasil, kode = buat(data, a.master, a.keluaran), 0
    except DataDitolak as e:
        hasil, kode = {"status": "ditolak", "masalah": e.masalah}, 2
    except Exception as e:  # Laporkan kegagalan sebagai JSON, bukan stack trace.
        hasil, kode = {"status": "gagal", "masalah": [f"{type(e).__name__}: {e}"]}, 1
    print(json.dumps(hasil, ensure_ascii=False, indent=2))
    return kode


if __name__ == "__main__":
    sys.exit(main())
