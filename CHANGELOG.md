# Changelog

**English** · [Bahasa Indonesia](CHANGELOG.id.md)

Commit-by-commit change history and modified files in this repository (newest first).

Status legend: `A` Added · `M` Modified · `D` Deleted · `R` Renamed

## 2026-12-06 — Credit project contributors and backfill changelog commit hash

- **Summary:** Added repository co-author trailers to credit project contributors on GitHub and backfilled commit `c6c08b7` into both changelogs.
- **Changed files (2):**
  - `M` `CHANGELOG.id.md`
  - `M` `CHANGELOG.md`

## `c6c08b7` · 2026-12-06 — Upgrade dashboard hero, animated theme toggle, and interactive landmark map overlay

- **Summary:** Added a brightened, reframed monsoon river-basin hero backdrop with smooth bottom opacity fade and multi-stop transition gradient (`dashboard/img/flood-hero-*.webp`), strong Archivo/Public Sans typography, a frosted animated moon/sun theme toggle pill, an on-map province landmark spotlight overlay for all 38 provinces (`dashboard/img/landmarks/*.webp`) paired with a pannable/clickable zoomed province polygon, smooth zoom animation, search-clear map reset, Wikimedia Commons license attributions (`data/DATA_LICENSE*.md`), and updated bilingual README and changelogs.
<details>
<summary>Changed files (48)</summary>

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

## `809983e` · 2026-12-06 — Replace changelogs with per-commit history and file lists

- **Summary:** Replaced summary changelogs with per-commit change history and full changed-file lists in both English and Indonesian, and updated changelog links in both READMEs.
- **Changed files (4):**
  - `M` `CHANGELOG.id.md`
  - `M` `CHANGELOG.md`
  - `M` `README.id.md`
  - `M` `README.md`

## `0aad5fe` · 2026-12-06 — Add flood vulnerability analysis, maps, and interactive dashboard

- **Summary:** Added bilingual R and R Markdown analysis scripts (`analysis/flood_vulnerability_2025.*`, `analysis/kerawanan_banjir_2025.*`), 38-province GeoJSON, dataset, generated `data/dashboard_2025.json`, K-Means and Ward.D2 static maps (`maps/`), interactive bilingual dashboard (`dashboard/index.html`, root redirect `index.html`), validation script (`tests/check_data.py`), license notes (`data/DATA_LICENSE*.md`), `.gitignore`, and bilingual README/changelog.
<details>
<summary>Changed files (21)</summary>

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

## `00c43aa` · 2026-12-06 — Initial commit

- **Summary:** Created the repository with an initial placeholder `README.md`.
- **Changed files (1):**
  - `A` `README.md`
