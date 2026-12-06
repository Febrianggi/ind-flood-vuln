# Catatan Perubahan

[English](CHANGELOG.md) · **Bahasa Indonesia**

Riwayat perubahan per commit beserta daftar berkas yang berubah di repositori ini (terbaru di atas).

Keterangan status: `A` Ditambahkan · `M` Diubah · `D` Dihapus · `R` Diganti nama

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
