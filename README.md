# Flood Vulnerability Clustering of Indonesia's 38 Provinces, 2025

**English** · [Bahasa Indonesia](docs/README.id.md)

A multivariate analysis in R that groups Indonesia's 38 provinces by their 2025 flood vulnerability pattern. Five variables are reduced with Principal Component Analysis (PCA), then clustered with K-Means and hierarchical Ward.D2 clustering. The repository holds the R and R Markdown code (English and Indonesian versions), the data, two cluster maps, and an interactive dashboard.

- **Interactive dashboard:** https://febrianggi.github.io/ind-flood-vuln/dashboard/ (served from [`dashboard/index.html`](dashboard/index.html))
- **Maps:** [`maps/`](maps)

## Key findings

- **The provinces that flood most often are not the ones with the most damage.** West Java (229 events) and East Java (184) lead in flood events, while Aceh (197,638 damaged houses, 2,610,635 people affected) and North Sumatra lead in damage.
- **Area does not belong in the PCA.** Its measure of sampling adequacy is **0.406** (below 0.50), so it was dropped. The other five variables pass every check: KMO **0.662**, Bartlett's chi-square **70.58** (`p` = 3.42 × 10^-11), determinant **0.1293**.
- **Two components explain 75.23% of the variance.** PC1 (54.48%) measures the intensity of flood events and impacts; PC2 (20.74%) contrasts dense provinces with wet ones.
- **Two clusters (`k = 2`).** Silhouette, Davies-Bouldin, and Calinski-Harabasz across both methods give the most votes (3 of 6) to `k = 2`. The gap statistic prefers `k = 1`, so cluster structure is modest and stability was checked with the bootstrap. K-Means and Ward respectively select 2/2 by silhouette, 6/2 by Davies–Bouldin and 7/8 by Calinski–Harabasz.
- **K-Means is the main result.** Ward.D2 scores better on silhouette (0.490 against 0.424) and DBI (0.526 against 0.874), but its 4-province cluster falls below the stability threshold of 0.75 (bootstrap Jaccard **0.612**). Both K-Means clusters are stable (Jaccard **0.878** and **0.942**) and no province has a negative silhouette.
  - **High (27 provinces):** nearly all of Sumatra, all of Java, Bali, Nusa Tenggara, most of Kalimantan and Sulawesi, and North Maluku. Median 58 flood events, 222 damaged houses, 201,696 people affected.
  - **Low (11 provinces):** all six Papua provinces, Maluku, Riau Islands, Bengkulu, North Kalimantan, and West Sulawesi. Median 8 flood events, 4 damaged houses, 9,925 people affected, despite higher rainfall (median 3,867 against 3,366 mm per year). Population density is the difference (median 24 against 124 people per km²).

The labels are relative to the 38 provinces in 2025. "Low" does not mean free of flood hazard.

## Maps (`k = 2`)

| K-Means | Ward.D2 |
|---|---|
| ![K-Means clusters, k = 2](maps/map_kmeans_k2.png) | ![Ward.D2 clusters, k = 2](maps/map_ward_k2.png) |

The two methods agree on 31 of 38 provinces (Adjusted Rand Index 0.318). Ward.D2 separates only the four most extreme Papua provinces (West Papua, Southwest Papua, South Papua, Central Papua); K-Means also places Papua, Highland Papua, Maluku, Riau Islands, Bengkulu, North Kalimantan, and West Sulawesi in the Low cluster. Indonesian versions of the maps: [`maps/peta_kmeans_k2.png`](maps/peta_kmeans_k2.png) and [`maps/peta_ward_k2.png`](maps/peta_ward_k2.png).

## How to read the dashboard

Use the glass pill in the top right (**ID / EN** and the animated circular moon/sun toggle) to switch language and theme. The four tabs (**Map**, **PCA space**, **Choosing k**, **Data table**) sit in the sticky top bar between the title and the pill; below 1024 pixels they take a second row of the same bar. The dashboard is frosted glass: the valley photo stays fixed behind every view at full strength (only dimmed evenly in dark mode), the title sits in its own glass card, one large glass window holds the controls, cards and table as lighter panes, and the map, charts and cluster colours stay solid. The three controls at the top of that window apply to every tab:

- **Clustering method:** `K-Means` or `Ward.D2`.
- **Number of clusters (k):** `2` to `8`. `k = 2` is the main result; higher `k` values show how the groups split further. Labels always run from the lowest to the highest mean flood impact score.
- **Find a province:** type a name to select it and smoothly zoom the map onto that province. Clearing the box (or pressing `×` / `Esc`) deselects the province and smoothly restores the full Indonesia view.

The four tabs:

1. **Map:** selecting a province smoothly zooms and frames it on the right side of the map while docking its **Province Spotlight** card directly over the map on the left (showing the **landmark photograph and province context** next to the live, interactive province polygon), alongside its quantitative profile (both cluster labels, silhouette, impact score scale, six values with ranks, and z-score profile). You can still drag/pan the zoomed map and click any other province directly to switch landmarks live. **Colour the map by** switches between the cluster, K-Means vs Ward.D2 agreement, and any single variable (coloured by quintile). Double-click or use `+` and `−` to zoom, and press `×`, `↺`, `Esc`, or clear the search box to reset.
2. **PCA space:** every province on the PC1 and PC2 plane with the cluster outlines. **Show variable directions** draws the loading arrows. The table on the right lists the loadings.
3. **Choosing k:** silhouette, Davies-Bouldin, Calinski-Harabasz, and WSS for `k = 2` to `8` with both methods. Click a point to change `k`. The cross-table compares the K-Means and Ward.D2 labels at the selected `k` with its Adjusted Rand Index, and the stability table lists the bootstrap Jaccard index of each `k = 2` cluster.
4. **Data table:** click a column heading to sort, type in **Filter province names**, click a row to open that province on the map, and press **Download this view as CSV** to save the current table.

The URL keeps the selected language, method, `k`, tab, and province, so a copied link opens the same view.

## Data

Unit: province, 38 rows, year 2025. File: [`data/dataset_kerawanan_banjir_indonesia_2025.csv`](data/dataset_kerawanan_banjir_indonesia_2025.csv).

| Variable (column) | Unit | Source | Used in PCA |
|---|---|---|---|
| Rainfall (`Curah_Hujan_Rata2_mm`) | mm/year | CHIRPS v3.0, Climate Hazards Center, UC Santa Barbara. January to December 2025 accumulation, averaged over valid pixels and weighted by each pixel's share inside the province | Yes |
| Population density (`Kepadatan_Penduduk_jiwa_km2`) | people/km² | BPS (Statistics Indonesia) | Yes |
| Area (`Luas_Wilayah_km2`) | km² | BPS (Statistics Indonesia) | No (MSA 0.406) |
| Flood events (`Kejadian_Banjir`) | count | BNPB 2025 disaster compilation | Yes |
| Damaged houses (`Rumah_Rusak_Akibat_Banjir`) | units | BNPB 2025 disaster compilation | Yes |
| People affected (`Korban_Terdampak_Banjir`) | people | BNPB 2025 disaster compilation | Yes |

Province boundaries: [`data/indonesia-38-provinces.geojson`](data/indonesia-38-provinces.geojson), from *Indonesia GeoJSON & TopoJSON Maps (38 Provinces)* by Deny Herianto, CC BY 4.0 ([`docs/DATA_LICENSE.md`](docs/DATA_LICENSE.md)). These are open boundaries for visualisation, not the official boundaries of Indonesia's Geospatial Information Agency (BIG).

## Method

1. **Quality checks:** 38 provinces, no missing values, duplicates, constant variables, or negative values.
2. **Transformation:** variables with a moment skewness `|g1| > 1` are transformed with `ln(1 + x)` (five of six; rainfall is not), then standardised to z-scores.
3. **Adequacy:** correlation matrix, KMO, MSA, Bartlett's test, and determinant. Variables with MSA < 0.50 are dropped one at a time, lowest first.
4. **PCA:** components kept by the Kaiser criterion, the scree plot, and at least 70% cumulative variance.
5. **Number of clusters:** silhouette, Davies-Bouldin, and Calinski-Harabasz for `k = 2` to `8` with both methods (most votes, smaller k on ties, no single-province cluster allowed), with the elbow and the gap statistic (B = 100) for comparison. Bootstrap Jaccard scores follow cluster membership by maximum overlap, independently of the numeric label. Ward uses the original PCA scores without rescaling in the bootstrap.
6. **Clustering:** K-Means (100 random starts, seed 123) and Ward.D2 on Euclidean distances between PCA scores; Ward.D2 was chosen over single, complete, and average linkage by cophenetic correlation, silhouette, and smallest cluster size.
7. **Evaluation:** silhouette, DBI, CH, bootstrap Jaccard stability (B = 200), and the Adjusted Rand Index. If both methods win on the same number of criteria, the method whose clusters are all stable (Jaccard ≥ 0.75) is chosen.
8. **Labels:** clusters are ordered by the mean flood impact score `S = (z_events + z_houses + z_affected) / 3`.

## How to run locally

### 1. Dashboard

The dashboard reads its data with `fetch`, so serve the repository root over HTTP rather than opening the file directly:

```bash
python -m http.server 8000
```

Open http://localhost:8000/dashboard/ (http://localhost:8000 redirects there). Stop the server with `Ctrl+C`.

### 2. Data check

```bash
python tests/check_data.py
```

The last line reads `OK: data and dashboard checks passed`.

### 3. Reproduce the analysis in R

Install R (4.3 or later) and the packages:

```r
install.packages(c("tidyverse", "psych", "factoextra", "cluster", "mclust", "fpc", "sf", "jsonlite", "rmarkdown"))
```

Run from the repository root, in English or Indonesian:

```bash
Rscript analysis/flood_vulnerability_2025.R
Rscript analysis/kerawanan_banjir_2025.R
```

Or knit the R Markdown version (paths are resolved from the repository root):

```bash
Rscript -e 'rmarkdown::render("analysis/flood_vulnerability_2025.Rmd")'
```

Each run writes tables and figures to `output/` (not tracked), the two maps to `maps/`, and the dashboard data to `data/dashboard_2025.json`. Both language versions produce the same numbers and the same dashboard file.

## Repository structure

| Path | Contents |
|---|---|
| [`dashboard/index.html`](dashboard/index.html) | Interactive dashboard (no build step) |
| `dashboard/img/` | Atmospheric hero WebP variants and 38 province landmark WebP images |
| [`index.html`](index.html) | Redirects to the dashboard |
| [`analysis/flood_vulnerability_2025.R`](analysis/flood_vulnerability_2025.R), [`.Rmd`](analysis/flood_vulnerability_2025.Rmd) | Analysis, English labels |
| [`analysis/kerawanan_banjir_2025.R`](analysis/kerawanan_banjir_2025.R), [`.Rmd`](analysis/kerawanan_banjir_2025.Rmd) | Analysis, Indonesian labels |
| [`data/`](data) | Input data, province boundaries, and the generated dashboard data |
| [`maps/`](maps) | K-Means and Ward.D2 maps for `k = 2` (English `map_*`, Indonesian `peta_*`) |
| [`tests/check_data.py`](tests/check_data.py) | Consistency check for the data and the dashboard |
| [`tests/check_site.py`](tests/check_site.py) | Opens every page and tab in Chrome; runs before each deploy |
| [`docs/CHANGELOG.md`](docs/CHANGELOG.md) ([Bahasa Indonesia](docs/CHANGELOG.id.md)) | Commit-by-commit change history |
| [`LICENSE`](LICENSE) | MIT License for the code |

## Limitations

- One year (2025) at province level, so differences between districts inside a province are not visible.
- Only six indicators. Regional capacity (disaster budgets, preparedness) and physical indicators (land cover, slope, river basins) are not included.
- Impact data are recorded data: provinces with less complete reporting can look safer than they are.
- The gap statistic favours `k = 1`, so the two-cluster structure is modest; it is used together with the bootstrap stability check.
- Labels are relative to the 38 provinces in 2025, not an absolute measure of risk.

## Data sources

- Badan Nasional Penanggulangan Bencana. (2025). *Kompilasi data kejadian dan dampak bencana 2025* [Dataset]. https://data.bnpb.go.id/dataset/kompilasi-data-kejadian-dan-dampak-bencana-2025
- Badan Pusat Statistik. (2025). Population density and area by province [Statistical tables]. https://www.bps.go.id
- Climate Hazards Center. (2025). *Climate Hazards Center Infrared Precipitation with Stations version 3 (CHIRPS v3.0)* [Dataset]. University of California, Santa Barbara. https://doi.org/10.15780/G2JQ0P
- Herianto, D. (2025). *Indonesia GeoJSON & TopoJSON maps (38 provinces)* (Version 1.0.0) [Dataset, CC BY 4.0]. https://github.com/denyherianto/indonesia-geojson-topojson-maps-with-38-provinces

## License

The code in this repository is released under the [MIT License](LICENSE). Data, images, and libraries from other sources keep their own licenses and terms.
