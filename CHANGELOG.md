# Changelog

**English** · [Bahasa Indonesia](CHANGELOG.id.md)

Commit-by-commit change history and modified files in this repository (newest first).

Status legend: `A` Added · `M` Modified · `D` Deleted · `R` Renamed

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
