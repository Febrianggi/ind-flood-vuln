# Catatan Perubahan

[English](CHANGELOG.md) · **Bahasa Indonesia**

Riwayat perubahan per commit beserta daftar berkas yang berubah di repositori ini (terbaru di atas).

Keterangan status: `A` Ditambahkan · `M` Diubah · `D` Dihapus · `R` Diganti nama

## 2026-12-06 — Menambahkan kredit kontributor proyek dan melengkapi kode commit catatan perubahan

- **Ringkasan:** Menambahkan trailer co-author untuk mencantumkan kontributor proyek pada GitHub serta melengkapi kode commit `c6c08b7` pada kedua catatan perubahan.
- **Berkas berubah (2):**
  - `M` `CHANGELOG.id.md`
  - `M` `CHANGELOG.md`

## `c6c08b7` · 2026-12-06 — Pembaruan latar hero dasbor, tombol tema beranimasi, dan overlay landmark interaktif di atas peta

- **Ringkasan:** Menambahkan latar hero lanskap sungai monsun yang dicerahkan dengan pudar opasitas dan gradien bertingkat sebelum konten (`dashboard/img/flood-hero-*.webp`), tipografi Archivo/Public Sans yang tegas, kapsul tombol tema bulan/matahari beranimasi, kartu sorotan landmark untuk ke-38 provinsi langsung di atas peta (`dashboard/img/landmarks/*.webp`) berdampingan dengan poligon provinsi yang tetap dapat digeser dan diklik, animasi zoom halus, reset peta saat pencarian dihapus, atribusi lisensi foto Wikimedia Commons (`data/DATA_LICENSE*.md`), serta pembaruan README dan catatan perubahan dwibahasa.
<details>
<summary>Berkas berubah (48)</summary>

- `M` `CHANGELOG.id.md`
- `M` `CHANGELOG.md`
- `M` `README.id.md`
- `M` `README.md`
- `A` `dashboard/img/flood-hero-1280.webp`
- `A` `dashboard/img/flood-hero-1920.webp`
- `A` `dashboard/img/flood-hero-768.webp`
- `A` `dashboard/img/landmarks/aceh.webp`
- `A` `dashboard/img/landmarks/bali.webp`
- `A` `dashboard/img/landmarks/bangka-belitung.webp`
- `A` `dashboard/img/landmarks/banten.webp`
- `A` `dashboard/img/landmarks/bengkulu.webp`
- `A` `dashboard/img/landmarks/di-yogyakarta.webp`
- `A` `dashboard/img/landmarks/dki-jakarta.webp`
- `A` `dashboard/img/landmarks/gorontalo.webp`
- `A` `dashboard/img/landmarks/jambi.webp`
- `A` `dashboard/img/landmarks/jawa-barat.webp`
- `A` `dashboard/img/landmarks/jawa-tengah.webp`
- `A` `dashboard/img/landmarks/jawa-timur.webp`
- `A` `dashboard/img/landmarks/kalimantan-barat.webp`
- `A` `dashboard/img/landmarks/kalimantan-selatan.webp`
- `A` `dashboard/img/landmarks/kalimantan-tengah.webp`
- `A` `dashboard/img/landmarks/kalimantan-timur.webp`
- `A` `dashboard/img/landmarks/kalimantan-utara.webp`
- `A` `dashboard/img/landmarks/kepulauan-riau.webp`
- `A` `dashboard/img/landmarks/lampung.webp`
- `A` `dashboard/img/landmarks/maluku-utara.webp`
- `A` `dashboard/img/landmarks/maluku.webp`
- `A` `dashboard/img/landmarks/nusa-tenggara-barat.webp`
- `A` `dashboard/img/landmarks/nusa-tenggara-timur.webp`
- `A` `dashboard/img/landmarks/papua-barat-daya.webp`
- `A` `dashboard/img/landmarks/papua-barat.webp`
- `A` `dashboard/img/landmarks/papua-pegunungan.webp`
- `A` `dashboard/img/landmarks/papua-selatan.webp`
- `A` `dashboard/img/landmarks/papua-tengah.webp`
- `A` `dashboard/img/landmarks/papua.webp`
- `A` `dashboard/img/landmarks/riau.webp`
- `A` `dashboard/img/landmarks/sulawesi-barat.webp`
- `A` `dashboard/img/landmarks/sulawesi-selatan.webp`
- `A` `dashboard/img/landmarks/sulawesi-tengah.webp`
- `A` `dashboard/img/landmarks/sulawesi-tenggara.webp`
- `A` `dashboard/img/landmarks/sulawesi-utara.webp`
- `A` `dashboard/img/landmarks/sumatera-barat.webp`
- `A` `dashboard/img/landmarks/sumatera-selatan.webp`
- `A` `dashboard/img/landmarks/sumatera-utara.webp`
- `M` `dashboard/index.html`
- `M` `data/DATA_LICENSE.id.md`
- `M` `data/DATA_LICENSE.md`

</details>

## `809983e` · 2026-12-06 — Mengganti catatan perubahan menjadi riwayat per commit beserta daftar berkas

- **Ringkasan:** Mengganti ringkasan catatan perubahan menjadi riwayat perubahan per commit beserta daftar berkas lengkap dalam bahasa Inggris dan Indonesia, serta memperbarui tautan catatan perubahan di kedua README.
- **Berkas berubah (4):**
  - `M` `CHANGELOG.id.md`
  - `M` `CHANGELOG.md`
  - `M` `README.id.md`
  - `M` `README.md`

## `0aad5fe` · 2026-12-06 — Menambahkan analisis kerawanan banjir, peta statis, dan dasbor interaktif

- **Ringkasan:** Menambahkan skrip analisis R dan R Markdown dwibahasa (`analysis/flood_vulnerability_2025.*`, `analysis/kerawanan_banjir_2025.*`), GeoJSON 38 provinsi, dataset, data dasbor (`data/dashboard_2025.json`), peta statis K-Means dan Ward.D2 (`maps/`), dasbor interaktif dwibahasa (`dashboard/index.html`, pengalihan `index.html`), uji konsistensi (`tests/check_data.py`), catatan lisensi (`data/DATA_LICENSE*.md`), `.gitignore`, serta README dan catatan perubahan dwibahasa.
<details>
<summary>Berkas berubah (21)</summary>

- `A` `.gitignore`
- `A` `CHANGELOG.id.md`
- `A` `CHANGELOG.md`
- `A` `README.id.md`
- `M` `README.md`
- `A` `analysis/flood_vulnerability_2025.R`
- `A` `analysis/flood_vulnerability_2025.Rmd`
- `A` `analysis/kerawanan_banjir_2025.R`
- `A` `analysis/kerawanan_banjir_2025.Rmd`
- `A` `dashboard/index.html`
- `A` `data/DATA_LICENSE.id.md`
- `A` `data/DATA_LICENSE.md`
- `A` `data/dashboard_2025.json`
- `A` `data/dataset_kerawanan_banjir_indonesia_2025.csv`
- `A` `data/indonesia-38-provinces.geojson`
- `A` `index.html`
- `A` `maps/map_kmeans_k2.png`
- `A` `maps/map_ward_k2.png`
- `A` `maps/peta_kmeans_k2.png`
- `A` `maps/peta_ward_k2.png`
- `A` `tests/check_data.py`

</details>

## `00c43aa` · 2026-12-06 — Commit awal

- **Ringkasan:** Membuat repositori dengan berkas awal `README.md`.
- **Berkas berubah (1):**
  - `A` `README.md`
