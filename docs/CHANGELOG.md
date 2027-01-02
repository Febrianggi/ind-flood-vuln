# Changelog

**English** · [Bahasa Indonesia](CHANGELOG.id.md)

Commit-by-commit change history and modified files in this repository (newest first).

Status legend: `A` Added · `M` Modified · `D` Deleted · `R` Renamed

## Contents

- [2027-01-02: Hide the grey scrollbar](#2027-01-02-hide-the-grey-scrollbar)
- [`32c49c1` (2027-01-01): Fill the source box and repair two labels](#32c49c1-2027-01-01-fill-the-source-box-and-repair-two-labels)
- [`952c5d6` (2027-01-01): Check the site before it is published](#952c5d6-2027-01-01-check-the-site-before-it-is-published)
- [`29f4ce4` (2026-12-29): Draw a tab only when it is open](#29f4ce4-2026-12-29-draw-a-tab-only-when-it-is-open)
- [`e2d0595` (2026-12-18): Keep map focus and update only province selection details](#e2d0595-2026-12-18-keep-map-focus-and-update-only-province-selection-details)
- [`11078b2` (2026-12-16): Manage files location](#11078b2-2026-12-16-manage-files-location)
- [`6360b15` (2026-12-14): Add MIT License](#6360b15-2026-12-14-add-mit-license)
- [`170ee2c` (2026-12-13): Remove unused CSS rules and variables from the dashboard](#170ee2c-2026-12-13-remove-unused-css-rules-and-variables-from-the-dashboard)
- [`8ff0f40` (2026-12-13): Glass window over the fixed valley photo, tabs in the top bar](#8ff0f40-2026-12-13-glass-window-over-the-fixed-valley-photo-tabs-in-the-top-bar)
- [`cd7b0ea` (2026-12-12): Align bootstrap memberships and clarify cluster votes](#cd7b0ea-2026-12-12-align-bootstrap-memberships-and-clarify-cluster-votes)
- [`8d5e805` · 2026-12-08 — Wave cursor and map panning cursor](#8d5e805-2026-12-08-wave-cursor-and-map-panning-cursor)
- [`b027206` · 2026-12-07 — Overhaul bilingual changelogs with navigation and annotated file lists](#b027206-2026-12-07-overhaul-bilingual-changelogs-with-navigation-and-annotated-file-lists)
- [`2c02630` · 2026-12-06 — Credit project contributors and backfill changelog commit hash](#2c02630-2026-12-06-credit-project-contributors-and-backfill-changelog-commit-hash)
- [`c6c08b7` · 2026-12-06 — Upgrade dashboard hero, animated theme toggle, and interactive landmark map overlay](#c6c08b7-2026-12-06-upgrade-dashboard-hero-animated-theme-toggle-and-interactive-landmark-map-overlay)
- [`809983e` · 2026-12-06 — Replace changelogs with per-commit history and file lists](#809983e-2026-12-06-replace-changelogs-with-per-commit-history-and-file-lists)
- [`0aad5fe` · 2026-12-06 — Add flood vulnerability analysis, maps, and interactive dashboard](#0aad5fe-2026-12-06-add-flood-vulnerability-analysis-maps-and-interactive-dashboard)
- [`00c43aa` · 2026-12-06 — Initial commit](#00c43aa-2026-12-06-initial-commit)

---

## 2027-01-02: Hide the grey scrollbar

The grey scrollbar at the right edge of the page is gone. Pages still scroll with the mouse wheel, touch and the keyboard.

### What changed

- **Page and panels (`dashboard/index.html`):** the scrollbar of the page and of every panel that scrolls up and down is hidden.
- **Wide tables (`dashboard/index.html`):** areas that scroll sideways keep a thin bar without arrows, so a mouse user can see that there is more.

### Changed files (3)

- `M` `dashboard/index.html` — hides the scrollbars
- `M` `docs/CHANGELOG.id.md` — this entry, and the hash of the previous one
- `M` `docs/CHANGELOG.md` — this entry, and the hash of the previous one

---

## `32c49c1` (2027-01-01): Fill the source box and repair two labels

The text in the box with the data sources stopped at 80 characters, so the right half of the box stayed empty. Two labels in the other tabs were hard to read.

### What changed

- **Source box (`dashboard/index.html`):** the data sources stand on the left, the map and photo credits and the repository link on the right, with justified text. Below 1240 px they stay in one column, and on phones the text is left-aligned.
- **Width (`dashboard/index.html`):** the box is now as wide as the window above it.
- **Arrow labels (`dashboard/index.html`):** in the PCA space tab, "People affected" is no longer cut off or close to "Damaged houses", and points no longer cover the labels.
- **Cluster stability (`dashboard/index.html`):** in the Choosing k tab, there is now space between the value and its rating, as in "0.612 intermediate".

### Changed files (3)

- `M` `dashboard/index.html` — source box, arrow labels and stability table
- `M` `docs/CHANGELOG.md` — this entry and the hash of the previous one
- `M` `docs/CHANGELOG.id.md` — the same in Indonesian

## `952c5d6` (2027-01-01): Check the site before it is published

GitHub now opens the site before publishing it. When something is broken, the publish step does not run and the live site stays as it was.

### What changed

- **Site check (`tests/check_site.py`):** opens the pages at desktop and phone width and clicks every tab. It stops on script errors, missing files, dead links inside the site, empty pages and sideways scrolling.
- **Workflow (`.github/workflows/pages.yml`):** publishing waits for the checks. Pull requests are checked and not published.

### Changed files (6)

- `A` `.github/workflows/pages.yml` — run the checks, then publish
- `M` `README.md` — list the site check
- `M` `docs/CHANGELOG.id.md` — this entry, and the hash of the previous one
- `M` `docs/CHANGELOG.md` — this entry, and the hash of the previous one
- `M` `docs/README.id.md` — list the site check
- `A` `tests/check_site.py` — open pages and tabs in Chrome and report what is broken

---

## `29f4ce4` (2026-12-29): Draw a tab only when it is open

Changing the number of clusters, the method, the language or the theme redrew all four tabs, although only one is visible.

### What changed

- **Tabs (`dashboard/index.html`):** only the open tab is redrawn. The others are drawn once when they are opened, with the latest choices.

### Changed files (3)

- `M` `dashboard/index.html` — mark hidden tabs and draw them on opening
- `M` `docs/CHANGELOG.id.md` — this entry in Indonesian, and the hash of the previous one
- `M` `docs/CHANGELOG.md` — this entry, and the hash of the previous one

---

## `e2d0595` (2026-12-18): Keep map focus and update only province selection details

Selecting a province preserves keyboard focus on its path. The selection updates the map, scatterplot and table without rebuilding all controls.

### What changed

- **`dashboard/index.html`** Draw a non-interactive outline over the selected province and keep the original path in place.

### Changed files (3)

- `M` `dashboard/index.html` — Draw a non-interactive outline over the selected province and keep the original path in place.
- `M` `docs/CHANGELOG.md` — Record the changes and link the previous commit.
- `M` `docs/CHANGELOG.id.md` — Record the changes and link the previous commit.

## `11078b2` (2026-12-16): Manage files location

Moved `README.id.md`, changelogs, and `DATA_LICENSE*.md` into `docs/`, updating dashboard license links in `dashboard/index.html` and relative links across READMEs.

<details><summary>Changed files (9)</summary>

- `M` `README.md` — Updated relative links and repository structure
- `M` `dashboard/index.html` — Updated asset and document paths to match the new locations
- `R` `CHANGELOG.id.md` -> `docs/CHANGELOG.id.md` — Moved from `CHANGELOG.id.md` to `docs/CHANGELOG.id.md`
- `M` `docs/CHANGELOG.id.md` — Backfilled previous commit hash and recorded file reorganization
- `R` `CHANGELOG.md` -> `docs/CHANGELOG.md` — Moved from `CHANGELOG.md` to `docs/CHANGELOG.md`
- `M` `docs/CHANGELOG.md` — Backfilled previous commit hash and recorded file reorganization
- `R` `data/DATA_LICENSE.id.md` -> `docs/DATA_LICENSE.id.md` — Moved from `data/DATA_LICENSE.id.md` to `docs/DATA_LICENSE.id.md`
- `R` `data/DATA_LICENSE.md` -> `docs/DATA_LICENSE.md` — Moved from `data/DATA_LICENSE.md` to `docs/DATA_LICENSE.md`
- `R` `README.id.md` -> `docs/README.id.md` — Moved from `README.id.md` to `docs/README.id.md`

</details>

---

## `6360b15` (2026-12-14): Add MIT License

Added an MIT License for the code, so others may reuse it as long as the copyright notice stays with it. Both READMEs now have a License section, which also says that data, images, and libraries from other sources keep their own terms.

### Changed files (5)

- `A` `LICENSE` — MIT License text with the copyright holders
- `M` `README.md` — Added the License section and listed `LICENSE` in the repository structure
- `M` `README.id.md` — Same changes in Indonesian
- `M` `CHANGELOG.md` — Backfilled the previous commit hash and added this entry
- `M` `CHANGELOG.id.md` — Same changes in Indonesian

---

## `170ee2c` (2026-12-13): Remove unused CSS rules and variables from the dashboard

An audit for unused code found styles left over from the glass redesign that no element or rule uses. The dashboard looks the same.

### What changed

- **Dashboard styles (`dashboard/index.html`):** no element has the class `glass` (the window is `.glass-window`), so `.glass` left the shared panel selector; the `.sr` rule and the `--page-bg` and `--hero-bg` variables, which nothing reads, are gone.

### Changed files (3)

- `M` `CHANGELOG.id.md` — Recorded this cleanup and the previous commit hash in Indonesian.
- `M` `CHANGELOG.md` — Recorded this cleanup and the previous commit hash.
- `M` `dashboard/index.html` — Removed the unused .glass selector, .sr rule, --page-bg and --hero-bg.

## `8ff0f40` (2026-12-13): Glass window over the fixed valley photo, tabs in the top bar

The dashboard now uses glassmorphism, as requested: the valley photo stays fixed behind every view at full strength, the title and the app sit on frosted glass, and the four tabs moved into the sticky top bar.

### What changed

- **Fixed photo (`dashboard/index.html`):** the hero no longer carries its own image (`.mast-photo` removed). `body::before` holds the valley photo fixed to the screen (1280 px, 1920 px above 1280) with no veils or gradient bands over it, so nothing cuts across the page while it scrolls. Dark mode dims the whole photo evenly (`rgba(4, 10, 18, 0.35)`).
- **Title card (`dashboard/index.html`):** the masthead scrim is gone; the title and lede sit in their own glass card with a slightly denser fill, and their colour follows the theme.
- **Glass layers (`dashboard/index.html`):** following Febri's references, `#app` is one large frosted window (`.glass-window`: 34% white or 50% navy fill, 26 px backdrop blur, 28 px radius, thin bright rim, a faint sheen in the top-left corner, deep soft shadow). Cards, the control rows and the table frame are lighter panes inside it with their own rim and no second blur. The footer, zoom buttons, map hint, province spotlight, loading state and data note use the same glass tokens; the footer and the overlays use a denser fill because they sit straight on the photo or the map, so no text ever sits on the bare photo.
- **Tabs in the top bar (`dashboard/index.html`):** the tablist moved from the app into the top bar between the title and the language pill, and the bar is now sticky dark glass in both themes. Below 1024 px the tabs take a second row of the same bar; on phones the title and the pill share the first row. The tabs stay hidden until the data has loaded.
- **Contrast (`dashboard/index.html`):** muted text darkened to `#2E3A48` and links to `#0A5B70` (light); dark-mode muted text and tab labels lightened to `#DCE5EE`. A screenshot check of text against the real pixels behind it, at 390 and 1440 px in both themes, finds every text at WCAG AA.
- **READMEs (`README.md`, `README.id.md`):** describe the glass window, the fixed photo, and the tabs in the top bar.

### Changed files (5)

- `M` `CHANGELOG.id.md` — Added this entry and the hash of the previous commit.
- `M` `CHANGELOG.md` — Added this entry and the hash of the previous commit.
- `M` `README.id.md` — Described the glass layout and the tab position in the Indonesian reading guide.
- `M` `README.md` — Described the glass layout and the tab position in the reading guide.
- `M` `dashboard/index.html` — Fixed photo, glass title card, window and panes, tabs in the sticky top bar.

## `cd7b0ea` (2026-12-12): Align bootstrap memberships and clarify cluster votes

Ward now uses the same PCA scale for the map and bootstrap. Its smaller group scores 0.612. K-Means remains the selected solution.

### What changed

- **Method (`analysis/flood_vulnerability_2025.R`)** Match Jaccard scores by membership and reject a different reference partition.
- **Interpretation (`dashboard/index.html`)** Report all six votes, the smaller-k tie rule and the gap statistic.

<details><summary>Changed files (10)</summary>

- `M` `CHANGELOG.id.md` — Record this revision and link the preceding commit.
- `M` `CHANGELOG.md` — Record this revision and link the preceding commit.
- `M` `README.id.md` — Match Jaccard scores by membership and reject a different reference partition. Report all six votes, the smaller-k tie rule and the gap statistic.
- `M` `README.md` — Match Jaccard scores by membership and reject a different reference partition. Report all six votes, the smaller-k tie rule and the gap statistic.
- `M` `analysis/flood_vulnerability_2025.R` — Match Jaccard scores by membership and reject a different reference partition.
- `M` `analysis/flood_vulnerability_2025.Rmd` — Match Jaccard scores by membership and reject a different reference partition.
- `M` `analysis/kerawanan_banjir_2025.R` — Match Jaccard scores by membership and reject a different reference partition.
- `M` `analysis/kerawanan_banjir_2025.Rmd` — Match Jaccard scores by membership and reject a different reference partition.
- `M` `dashboard/index.html` — Report all six votes, the smaller-k tie rule and the gap statistic.
- `M` `data/dashboard_2025.json` — Replace both Ward Jaccard scores after removing the extra scaling.

</details>

## `8d5e805` (2026-12-08): Wave cursor and map panning cursor

Gave the dashboard its own cursors: an arrow with water waves (blue at rest, orange over clickable items), and a four-arrow move cursor for panning the map (blue dot, orange and tighter while dragging).

### What changed

- **Custom cursor (`dashboard/index.html`):** SVG data-URI cursor with a hover variant for links and buttons; text fields keep the text cursor and touch screens never show it.
- **Map panning cursor (`dashboard/index.html`):** `#map.grab` and `#map.dragging` use custom `--cur-grab` and `--cur-grabbing` SVG cursors, falling back to the system grab and grabbing cursors.

### Changed files (3)

- `M` `CHANGELOG.md` — Backfilled the previous commit hash and added this entry
- `M` `CHANGELOG.id.md` — Backfilled the previous commit hash and added this entry (Indonesian)
- `M` `dashboard/index.html` — Wave cursor and map panning cursors

---

## `b027206` (2026-12-07): Overhaul bilingual changelogs with navigation and annotated file lists

Restructured both changelogs into clickable, commit-by-commit technical documentation with detailed change summaries, per-file annotations, and backfilled contributor metadata.

### What changed

- **Clickable Table of Contents (`CHANGELOG.md`, `CHANGELOG.id.md`):** Added newest-first navigation links using single-hyphen GitHub anchors matching every commit heading.
- **Commit hash backfill (`CHANGELOG.md`, `CHANGELOG.id.md`):** Backfilled the real short hash `2c02630` (2026-12-06) onto the previously unhashed contributor-credit entry.
- **Detailed breakdowns and file notes (`CHANGELOG.md`, `CHANGELOG.id.md`):** Added narrative overviews, structured `What changed` bullets for substantive commits, and concise descriptions on every changed file.

### Changed files (2)

- `M` `CHANGELOG.id.md` — Overhauled Indonesian changelog with Table of Contents, commit `2c02630` hash backfill, narrative summaries, and per-file annotations
- `M` `CHANGELOG.md` — Overhauled English changelog with Table of Contents, commit `2c02630` hash backfill, narrative summaries, and per-file annotations

---

## `2c02630` (2026-12-06): Credit project contributors and backfill changelog commit hash

Added GitHub `Co-authored-by` commit trailers to credit all three project collaborators and backfilled commit hash `c6c08b7` into both bilingual changelogs.

### Changed files (2)

- `M` `CHANGELOG.id.md` — Added entry for contributor credit commit and backfilled hash `c6c08b7`
- `M` `CHANGELOG.md` — Added entry for contributor credit commit and backfilled hash `c6c08b7`

---

## `c6c08b7` (2026-12-06): Upgrade dashboard hero, animated theme toggle, and interactive landmark map overlay

Delivered a major visual and interactive upgrade to the 2025 flood vulnerability dashboard, pairing a monsoon river-basin hero backdrop and frosted animated theme pill with a 38-province landmark spotlight overlay on the interactive map.

### What changed

- **Hero backdrop & typography (`dashboard/index.html`, `dashboard/img/flood-hero-*.webp`):** Added responsive 768/1280/1920 px WebP river-basin hero images with bottom opacity fade, multi-stop transition gradient, and Archivo/Public Sans typography.
- **Animated control pill (`dashboard/index.html`):** Built the frosted pill toggle combining `ID / EN` language buttons with a circular animated moon/sun theme switcher.
- **38-province landmark map spotlight (`dashboard/index.html`, `dashboard/img/landmarks/*.webp`):** Docked a province landmark photo and context card directly over the left side of the zoomed map while keeping province polygons interactive, adding smooth zoom framing and search-clear reset.
- **License attributions & docs (`data/DATA_LICENSE*.md`, `README*.md`, `CHANGELOG*.md`):** Added Wikimedia Commons author and license credits for all 38 landmark thumbnails and updated both READMEs and changelogs.

<details>
<summary>Changed files (48)</summary>

- `M` `CHANGELOG.id.md` — Added entry for dashboard hero, animated toggle, and landmark overlay
- `M` `CHANGELOG.md` — Added English entry for the dashboard hero, theme toggle, and landmark map upgrade
- `M` `README.id.md` — Documented frosted control pill, smooth zoom reset, and Province Spotlight map card
- `M` `README.md` — Updated dashboard guide for the frosted pill toggle, map zoom reset, and spotlight overlay
- `A` `dashboard/img/flood-hero-1280.webp` — Added 1280 px responsive WebP monsoon river-basin hero backdrop
- `A` `dashboard/img/flood-hero-1920.webp` — Added 1920 px responsive WebP monsoon river-basin hero backdrop
- `A` `dashboard/img/flood-hero-768.webp` — Added 768 px responsive WebP monsoon river-basin hero backdrop
- `A` `dashboard/img/landmarks/aceh.webp` — Added Aceh landmark thumbnail (Baiturrahman Grand Mosque)
- `A` `dashboard/img/landmarks/bali.webp` — Added Bali landmark thumbnail (Ulun Danu Beratan Temple)
- `A` `dashboard/img/landmarks/bangka-belitung.webp` — Added Kepulauan Bangka Belitung landmark thumbnail (Lengkuas Island Lighthouse)
- `A` `dashboard/img/landmarks/banten.webp` — Added Banten landmark thumbnail (Great Mosque of Banten)
- `A` `dashboard/img/landmarks/bengkulu.webp` — Added Bengkulu landmark thumbnail (Fort Marlborough)
- `A` `dashboard/img/landmarks/di-yogyakarta.webp` — Added DI Yogyakarta landmark thumbnail (Yogyakarta Monument)
- `A` `dashboard/img/landmarks/dki-jakarta.webp` — Added DKI Jakarta landmark thumbnail (National Monument (Monas) and Jakarta skyline)
- `A` `dashboard/img/landmarks/gorontalo.webp` — Added Gorontalo landmark thumbnail (Otanaha Fortress)
- `A` `dashboard/img/landmarks/jambi.webp` — Added Jambi landmark thumbnail (Muaro Jambi Temple Compound)
- `A` `dashboard/img/landmarks/jawa-barat.webp` — Added Jawa Barat landmark thumbnail (Gedung Sate)
- `A` `dashboard/img/landmarks/jawa-tengah.webp` — Added Jawa Tengah landmark thumbnail (Borobudur Temple)
- `A` `dashboard/img/landmarks/jawa-timur.webp` — Added Jawa Timur landmark thumbnail (Mount Bromo)
- `A` `dashboard/img/landmarks/kalimantan-barat.webp` — Added Kalimantan Barat landmark thumbnail (Equator Monument, Pontianak)
- `A` `dashboard/img/landmarks/kalimantan-selatan.webp` — Added Kalimantan Selatan landmark thumbnail (Banjarmasin city and riverfront)
- `A` `dashboard/img/landmarks/kalimantan-tengah.webp` — Added Kalimantan Tengah landmark thumbnail (Tanjung Puting National Park)
- `A` `dashboard/img/landmarks/kalimantan-timur.webp` — Added Kalimantan Timur landmark thumbnail (Samarinda Islamic Center Mosque)
- `A` `dashboard/img/landmarks/kalimantan-utara.webp` — Added Kalimantan Utara landmark thumbnail (Islamic Center Baitul Izzah, Tarakan)
- `A` `dashboard/img/landmarks/kepulauan-riau.webp` — Added Kepulauan Riau landmark thumbnail (Barelang Bridge)
- `A` `dashboard/img/landmarks/lampung.webp` — Added Lampung landmark thumbnail (Siger Tower)
- `A` `dashboard/img/landmarks/maluku-utara.webp` — Added Maluku Utara landmark thumbnail (Mount Gamalama, Ternate)
- `A` `dashboard/img/landmarks/maluku.webp` — Added Maluku landmark thumbnail (Merah Putih Bridge)
- `A` `dashboard/img/landmarks/nusa-tenggara-barat.webp` — Added Nusa Tenggara Barat landmark thumbnail (Mount Rinjani)
- `A` `dashboard/img/landmarks/nusa-tenggara-timur.webp` — Added Nusa Tenggara Timur landmark thumbnail (Padar Island, Komodo National Park)
- `A` `dashboard/img/landmarks/papua-barat-daya.webp` — Added Papua Barat Daya landmark thumbnail (Raja Ampat Islands)
- `A` `dashboard/img/landmarks/papua-barat.webp` — Added Papua Barat landmark thumbnail (Arfak Mountains)
- `A` `dashboard/img/landmarks/papua-pegunungan.webp` — Added Papua Pegunungan landmark thumbnail (Baliem Valley, Wamena)
- `A` `dashboard/img/landmarks/papua-selatan.webp` — Added Papua Selatan landmark thumbnail (Wasur National Park, Merauke)
- `A` `dashboard/img/landmarks/papua-tengah.webp` — Added Papua Tengah landmark thumbnail (Puncak Jaya, Lorentz National Park)
- `A` `dashboard/img/landmarks/papua.webp` — Added Papua landmark thumbnail (Youtefa Bridge, Jayapura Bay)
- `A` `dashboard/img/landmarks/riau.webp` — Added Riau landmark thumbnail (Siak Sri Indrapura Palace)
- `A` `dashboard/img/landmarks/sulawesi-barat.webp` — Added Sulawesi Barat landmark thumbnail (Sandeq outrigger boat)
- `A` `dashboard/img/landmarks/sulawesi-selatan.webp` — Added Sulawesi Selatan landmark thumbnail (Fort Rotterdam)
- `A` `dashboard/img/landmarks/sulawesi-tengah.webp` — Added Sulawesi Tengah landmark thumbnail (Lake Lindu, Lore Lindu National Park)
- `A` `dashboard/img/landmarks/sulawesi-tenggara.webp` — Added Sulawesi Tenggara landmark thumbnail (Buton Palace Fortress (Wolio))
- `A` `dashboard/img/landmarks/sulawesi-utara.webp` — Added Sulawesi Utara landmark thumbnail (Bunaken National Park)
- `A` `dashboard/img/landmarks/sumatera-barat.webp` — Added Sumatera Barat landmark thumbnail (Jam Gadang Clock Tower)
- `A` `dashboard/img/landmarks/sumatera-selatan.webp` — Added Sumatera Selatan landmark thumbnail (Ampera Bridge)
- `A` `dashboard/img/landmarks/sumatera-utara.webp` — Added Sumatera Utara landmark thumbnail (Lake Toba)
- `M` `dashboard/index.html` — Upgraded hero masthead, frosted animated theme pill, smooth map zoom, and 38-province landmark spotlight overlay
- `M` `data/DATA_LICENSE.id.md` — Added Wikimedia Commons attribution table for all 38 province landmark photos and hero artwork
- `M` `data/DATA_LICENSE.md` — Documented Wikimedia Commons authors and free licenses for all 38 province landmark photos and hero visual

</details>

---

## `809983e` (2026-12-06): Replace changelogs with per-commit history and file lists

Replaced high-level changelog summaries with structured per-commit history and complete file lists across both languages, and updated changelog links in both READMEs.

### What changed

- **Per-commit changelog rewrite (`CHANGELOG.md`, `CHANGELOG.id.md`):** Listed every repository commit chronologically with `A`/`M`/`D`/`R` file inventories.
- **Documentation cross-links (`README.md`, `README.id.md`):** Updated changelog links in both README files to reflect the per-commit history format.

### Changed files (4)

- `M` `CHANGELOG.id.md` — Replaced summary changelog with per-commit history and file list in Indonesian
- `M` `CHANGELOG.md` — Replaced summary changelog with per-commit history and file list in English
- `M` `README.id.md` — Updated changelog reference wording in Indonesian README
- `M` `README.md` — Updated changelog reference wording in English README

---

## `0aad5fe` (2026-12-06): Add flood vulnerability analysis, maps, and interactive dashboard

Built the complete 2025 Indonesia 38-province flood vulnerability project, including bilingual R/R Markdown PCA and clustering pipelines, static cluster maps, validated datasets, and the four-tab interactive dashboard.

### What changed

- **Bilingual R & R Markdown pipelines (`analysis/`):** Implemented data quality checks, `ln(1 + x)` skewness transforms, KMO/MSA screening, PCA, K-Means (`k = 2`), Ward.D2 clustering, and bootstrap Jaccard stability analysis in both English and Indonesian.
- **Geospatial & tabular datasets (`data/`):** Added the 38-province flood CSV, province GeoJSON boundaries, generated `dashboard_2025.json`, and bilingual data license files.
- **Dashboard & static maps (`dashboard/index.html`, `index.html`, `maps/`):** Created the four-tab bilingual dashboard (Map, PCA space, Choosing k, Data table), root redirect page, and static K-Means/Ward.D2 cluster maps.
- **Validation & documentation (`tests/check_data.py`, `README*.md`, `CHANGELOG*.md`, `.gitignore`):** Added automated CSV/JSON/GeoJSON consistency checks alongside bilingual READMEs and initial changelogs.

<details>
<summary>Changed files (21)</summary>

- `A` `.gitignore` — Excluded local R/knitr outputs and temporary files from Git tracking
- `A` `CHANGELOG.id.md` — Created initial Indonesian changelog
- `A` `CHANGELOG.md` — Created initial English changelog
- `A` `README.id.md` — Added full Indonesian project documentation and reproduction guide
- `M` `README.md` — Expanded placeholder README into full English documentation and dashboard guide
- `A` `analysis/flood_vulnerability_2025.R` — Added English R analysis script for PCA, K-Means, Ward.D2, and map export
- `A` `analysis/flood_vulnerability_2025.Rmd` — Added English R Markdown narrative report for the flood clustering pipeline
- `A` `analysis/kerawanan_banjir_2025.R` — Added Indonesian R analysis script mirroring the English pipeline
- `A` `analysis/kerawanan_banjir_2025.Rmd` — Added Indonesian R Markdown narrative report mirroring the English report
- `A` `dashboard/index.html` — Built self-contained four-tab interactive bilingual dashboard
- `A` `data/DATA_LICENSE.id.md` — Added Indonesian CC BY 4.0 license notes for province boundary GeoJSON
- `A` `data/DATA_LICENSE.md` — Added English CC BY 4.0 license notes for province boundary GeoJSON
- `A` `data/dashboard_2025.json` — Exported precomputed PCA, clustering, stability, and metric payload for the dashboard
- `A` `data/dataset_kerawanan_banjir_indonesia_2025.csv` — Added 38-province 2025 flood vulnerability dataset (CHIRPS, BPS, BNPB)
- `A` `data/indonesia-38-provinces.geojson` — Added 38-province Indonesia boundary polygons for mapping
- `A` `index.html` — Added root HTML redirect to `dashboard/`
- `A` `maps/map_kmeans_k2.png` — Added English static choropleth map of K-Means (`k = 2`) clusters
- `A` `maps/map_ward_k2.png` — Added English static choropleth map of Ward.D2 (`k = 2`) clusters
- `A` `maps/peta_kmeans_k2.png` — Added Indonesian static choropleth map of K-Means (`k = 2`) clusters
- `A` `maps/peta_ward_k2.png` — Added Indonesian static choropleth map of Ward.D2 (`k = 2`) clusters
- `A` `tests/check_data.py` — Added Python consistency checks across CSV, JSON, GeoJSON, and dashboard assets

</details>

---

## `00c43aa` (2026-12-06): Initial commit

Initialized the repository with a placeholder `README.md`.

### Changed files (1)

- `A` `README.md` — Created initial repository placeholder README
