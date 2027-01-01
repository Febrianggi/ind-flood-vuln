# Pengelompokan Kerawanan Banjir 38 Provinsi Indonesia Tahun 2025

[English](../README.md) · **Bahasa Indonesia**

Analisis multivariat dengan R yang mengelompokkan 38 provinsi di Indonesia menurut pola kerawanan banjir tahun 2025. Lima variabel diringkas dengan Principal Component Analysis (PCA), lalu dikelompokkan dengan K-Means dan hierarchical clustering Ward.D2. Repositori ini berisi kode R dan R Markdown (versi bahasa Inggris dan Indonesia), data, dua peta klaster, dan dasbor interaktif.

- **Dasbor interaktif:** https://febrianggi.github.io/ind-flood-vuln/dashboard/ (dari [`dashboard/index.html`](../dashboard/index.html))
- **Peta:** [`maps/`](../maps)

## Temuan utama

- **Provinsi yang paling sering banjir bukan yang paling rusak.** Jawa Barat (229 kejadian) dan Jawa Timur (184) memimpin jumlah kejadian banjir, sedangkan Aceh (197.638 rumah rusak, 2.610.635 korban terdampak) dan Sumatera Utara memimpin kerusakan.
- **Luas wilayah tidak layak masuk PCA.** Nilai MSA-nya **0,406** (di bawah 0,50), sehingga dikeluarkan. Lima variabel lainnya lolos semua uji: KMO **0,662**, chi-square Bartlett **70,58** (`p` = 3,42 × 10^-11), determinan **0,1293**.
- **Dua komponen menjelaskan 75,23% ragam.** PC1 (54,48%) mengukur intensitas kejadian dan dampak banjir; PC2 (20,74%) membedakan provinsi padat penduduk dari provinsi bercurah hujan tinggi.
- **Dua klaster (`k = 2`).** Silhouette, Davies-Bouldin, dan Calinski-Harabasz pada kedua metode memberi suara terbanyak (3 dari 6) untuk `k = 2`. Gap statistic memilih `k = 1`, sehingga struktur klaster tidak terlalu tegas dan kestabilannya diuji dengan bootstrap. K-Means dan Ward berturut-turut memilih 2/2 menurut silhouette, 6/2 menurut Davies–Bouldin, dan 7/8 menurut Calinski–Harabasz.
- **K-Means menjadi hasil utama.** Ward.D2 lebih baik pada silhouette (0,490 dibanding 0,424) dan DBI (0,526 dibanding 0,874), tetapi klaster 4 provinsinya di bawah ambang stabilitas 0,75 (Jaccard bootstrap **0,612**). Kedua klaster K-Means stabil (Jaccard **0,878** dan **0,942**) dan tidak ada provinsi dengan silhouette negatif.
  - **Tinggi (27 provinsi):** hampir seluruh Sumatra, seluruh Jawa, Bali, Nusa Tenggara, sebagian besar Kalimantan dan Sulawesi, serta Maluku Utara. Median 58 kejadian banjir, 222 rumah rusak, 201.696 korban terdampak.
  - **Rendah (11 provinsi):** keenam provinsi Papua, Maluku, Kepulauan Riau, Bengkulu, Kalimantan Utara, dan Sulawesi Barat. Median 8 kejadian banjir, 4 rumah rusak, 9.925 korban terdampak, walaupun curah hujannya lebih tinggi (median 3.867 dibanding 3.366 mm per tahun). Pembedanya adalah kepadatan penduduk (median 24 dibanding 124 jiwa per km²).

Label bersifat relatif terhadap 38 provinsi pada 2025. "Rendah" tidak berarti bebas bahaya banjir.

## Peta (`k = 2`)

| K-Means | Ward.D2 |
|---|---|
| ![Klaster K-Means, k = 2](../maps/peta_kmeans_k2.png) | ![Klaster Ward.D2, k = 2](../maps/peta_ward_k2.png) |

Kedua metode sepakat pada 31 dari 38 provinsi (Adjusted Rand Index 0,318). Ward.D2 hanya memisahkan empat provinsi Papua paling ekstrem (Papua Barat, Papua Barat Daya, Papua Selatan, Papua Tengah); K-Means juga memasukkan Papua, Papua Pegunungan, Maluku, Kepulauan Riau, Bengkulu, Kalimantan Utara, dan Sulawesi Barat ke klaster Rendah. Versi bahasa Inggris peta: [`maps/map_kmeans_k2.png`](../maps/map_kmeans_k2.png) dan [`maps/map_ward_k2.png`](../maps/map_ward_k2.png).

## Cara membaca dasbor

Pakai kapsul kaca di kanan atas (**ID / EN** dan tombol bulan/matahari beranimasi) untuk mengganti bahasa dan tema. Keempat tab (**Peta**, **Ruang PCA**, **Memilih k**, **Tabel data**) ada di bilah atas yang menempel, di antara judul dan kapsul; di bawah lebar 1024 piksel tab menempati baris kedua bilah yang sama. Dasbor bergaya kaca buram: foto lembah tetap diam di belakang setiap tampilan tanpa lapisan penutup (hanya diredupkan rata di mode gelap), judul berada di kartu kacanya sendiri, satu jendela kaca besar menampung kontrol, kartu, dan tabel sebagai panel yang lebih terang, sementara peta, grafik, dan warna klaster tetap padat. Tiga kontrol di bagian atas jendela itu berlaku di semua tab:

- **Metode klaster:** `K-Means` atau `Ward.D2`.
- **Jumlah klaster (k):** `2` sampai `8`. `k = 2` adalah hasil utama; `k` yang lebih besar menunjukkan bagaimana kelompok terpecah lebih jauh. Label selalu diurutkan dari skor dampak banjir rata-rata terendah ke tertinggi.
- **Cari provinsi:** ketik nama untuk memilih provinsi dan mengarahkan zoom peta secara halus ke wilayah tersebut. Menghapus isi kotak (atau menekan `×` / `Esc`) membatalkan pilihan dan mengembalikan tampilan peta seluruh Indonesia seperti semula.

Empat tab:

1. **Peta:** memilih provinsi mengarahkan zoom peta secara halus ke kanan sambil memunculkan kartu **Sorotan Provinsi** langsung di atas sisi kiri peta (menampilkan **foto landmark beserta penjelasan provinsi** berdampingan dengan poligon peta yang aktif), bersama profil kuantitatif di panel kanan (label kedua metode, silhouette, skala skor dampak, enam nilai beserta peringkat, dan profil nilai z). Poligon peta tetap bisa digeser dan provinsi lain bisa diklik langsung untuk mengganti kartu landmark seketika. **Warnai peta menurut** mengganti warna antara klaster, kesepakatan K-Means dan Ward.D2, atau satu variabel (per kuintil). Klik dua kali atau tekan `+` dan `−` untuk zoom, lalu tekan `×`, `↺`, `Esc`, atau hapus kotak pencarian untuk kembali ke tampilan penuh.
2. **Ruang PCA:** setiap provinsi pada bidang PC1 dan PC2 beserta batas klasternya. **Tampilkan arah variabel** menggambar panah loading. Tabel di kanan berisi nilai loading.
3. **Memilih k:** silhouette, Davies-Bouldin, Calinski-Harabasz, dan WSS untuk `k = 2` sampai `8` pada kedua metode. Klik titik untuk mengganti `k`. Tabulasi silang membandingkan label K-Means dan Ward.D2 pada `k` terpilih beserta Adjusted Rand Index-nya, dan tabel stabilitas berisi indeks Jaccard bootstrap setiap klaster `k = 2`.
4. **Tabel data:** klik judul kolom untuk mengurutkan, ketik di **Saring nama provinsi**, klik baris untuk membuka provinsi itu di peta, dan tekan **Unduh CSV tampilan ini** untuk menyimpan tabel yang sedang tampil.

URL menyimpan bahasa, metode, `k`, tab, dan provinsi terpilih, jadi tautan yang disalin membuka tampilan yang sama.

## Data

Unit: provinsi, 38 baris, tahun 2025. Berkas: [`data/dataset_kerawanan_banjir_indonesia_2025.csv`](../data/dataset_kerawanan_banjir_indonesia_2025.csv).

| Variabel (kolom) | Satuan | Sumber | Masuk PCA |
|---|---|---|---|
| Curah hujan (`Curah_Hujan_Rata2_mm`) | mm/tahun | CHIRPS v3.0, Climate Hazards Center, UC Santa Barbara. Akumulasi Januari sampai Desember 2025, dirata-ratakan atas piksel valid dengan bobot bagian piksel di dalam provinsi | Ya |
| Kepadatan penduduk (`Kepadatan_Penduduk_jiwa_km2`) | jiwa/km² | BPS | Ya |
| Luas wilayah (`Luas_Wilayah_km2`) | km² | BPS | Tidak (MSA 0,406) |
| Kejadian banjir (`Kejadian_Banjir`) | kali | Kompilasi data bencana BNPB 2025 | Ya |
| Rumah rusak (`Rumah_Rusak_Akibat_Banjir`) | unit | Kompilasi data bencana BNPB 2025 | Ya |
| Korban terdampak (`Korban_Terdampak_Banjir`) | jiwa | Kompilasi data bencana BNPB 2025 | Ya |

Batas provinsi: [`data/indonesia-38-provinces.geojson`](../data/indonesia-38-provinces.geojson), dari *Indonesia GeoJSON & TopoJSON Maps (38 Provinces)* oleh Deny Herianto, CC BY 4.0 ([`docs/DATA_LICENSE.id.md`](DATA_LICENSE.id.md)). Batas ini adalah data terbuka untuk visualisasi, bukan batas resmi Badan Informasi Geospasial (BIG).

## Metode

1. **Pemeriksaan kualitas:** 38 provinsi, tanpa nilai hilang, duplikasi, variabel konstan, atau nilai negatif.
2. **Transformasi:** variabel dengan kemencengan momen `|g1| > 1` ditransformasi dengan `ln(1 + x)` (lima dari enam; curah hujan tidak), lalu distandardisasi menjadi nilai z.
3. **Kelayakan:** matriks korelasi, KMO, MSA, uji Bartlett, dan determinan. Variabel dengan MSA < 0,50 dikeluarkan satu per satu, mulai dari yang terendah.
4. **PCA:** jumlah komponen ditentukan dengan kriteria Kaiser, scree plot, dan ragam kumulatif minimal 70%.
5. **Jumlah klaster:** silhouette, Davies-Bouldin, dan Calinski-Harabasz untuk `k = 2` sampai `8` pada kedua metode (suara terbanyak, k lebih kecil jika seri, tanpa klaster beranggota satu provinsi), dengan Elbow dan gap statistic (B = 100) sebagai pembanding. Nilai Jaccard bootstrap dipasangkan menurut tumpang tindih anggota terbesar tanpa bergantung pada nomor klaster. Bootstrap Ward menggunakan skor PCA asli tanpa standardisasi ulang.
6. **Pengelompokan:** K-Means (100 titik awal acak, seed 123) dan Ward.D2 pada jarak Euclidean skor PCA; Ward.D2 dipilih dibanding single, complete, dan average linkage berdasarkan korelasi cophenetic, silhouette, dan ukuran klaster terkecil.
7. **Evaluasi:** silhouette, DBI, CH, stabilitas Jaccard bootstrap (B = 200), dan Adjusted Rand Index. Bila kedua metode unggul pada jumlah kriteria yang sama, dipilih metode yang seluruh klasternya stabil (Jaccard ≥ 0,75).
8. **Label:** klaster diurutkan menurut rata-rata skor dampak banjir `S = (z_kejadian + z_rumah + z_korban) / 3`.

## Cara menjalankan di lokal

### 1. Dasbor

Dasbor membaca datanya dengan `fetch`, jadi jalankan server HTTP dari akar repositori, jangan membuka berkasnya langsung:

```bash
python -m http.server 8000
```

Buka http://localhost:8000/dashboard/ (http://localhost:8000 juga diarahkan ke sana). Hentikan server dengan `Ctrl+C`.

### 2. Pemeriksaan data

```bash
python tests/check_data.py
```

Baris terakhir berbunyi `OK: data and dashboard checks passed`.

### 3. Menjalankan ulang analisis di R

Pasang R (4.3 atau lebih baru) dan paketnya:

```r
install.packages(c("tidyverse", "psych", "factoextra", "cluster", "mclust", "fpc", "sf", "jsonlite", "rmarkdown"))
```

Jalankan dari akar repositori, versi bahasa Indonesia atau Inggris:

```bash
Rscript analysis/kerawanan_banjir_2025.R
Rscript analysis/flood_vulnerability_2025.R
```

Atau knit versi R Markdown (jalur dibaca dari akar repositori):

```bash
Rscript -e 'rmarkdown::render("analysis/kerawanan_banjir_2025.Rmd")'
```

Setiap kali dijalankan, tabel dan gambar ditulis ke `output/` (tidak dilacak git), dua peta ke `maps/`, dan data dasbor ke `data/dashboard_2025.json`. Kedua versi bahasa menghasilkan angka dan berkas dasbor yang sama.

## Struktur repositori

| Jalur | Isi |
|---|---|
| [`dashboard/index.html`](../dashboard/index.html) | Dasbor interaktif (tanpa build) |
| `dashboard/img/` | Latar hero WebP responsif dan 38 gambar landmark provinsi WebP |
| [`index.html`](../index.html) | Mengarahkan ke dasbor |
| [`analysis/kerawanan_banjir_2025.R`](../analysis/kerawanan_banjir_2025.R), [`.Rmd`](../analysis/kerawanan_banjir_2025.Rmd) | Analisis, label bahasa Indonesia |
| [`analysis/flood_vulnerability_2025.R`](../analysis/flood_vulnerability_2025.R), [`.Rmd`](../analysis/flood_vulnerability_2025.Rmd) | Analisis, label bahasa Inggris |
| [`data/`](../data) | Data masukan, batas provinsi, dan data dasbor hasil analisis |
| [`maps/`](../maps) | Peta K-Means dan Ward.D2 untuk `k = 2` (Indonesia `peta_*`, Inggris `map_*`) |
| [`tests/check_data.py`](../tests/check_data.py) | Pemeriksaan konsistensi data dan dasbor |
| [`tests/check_site.py`](../tests/check_site.py) | Membuka tiap halaman dan tab di Chrome; berjalan sebelum tiap deploy |
| [`docs/CHANGELOG.id.md`](CHANGELOG.id.md) ([English](CHANGELOG.md)) | Riwayat perubahan per commit |
| [`LICENSE`](../LICENSE) | Lisensi MIT untuk kode |

## Keterbatasan

- Hanya satu tahun (2025) pada tingkat provinsi, sehingga perbedaan antarkabupaten/kota di dalam provinsi tidak terlihat.
- Hanya enam indikator. Kapasitas daerah (anggaran kebencanaan, kesiapsiagaan) dan indikator fisik (tutupan lahan, kemiringan, daerah aliran sungai) tidak tersedia.
- Data dampak adalah data tercatat: provinsi dengan pencatatan kurang lengkap bisa tampak lebih aman daripada kenyataannya.
- Gap statistic memilih `k = 1`, sehingga struktur dua klaster tidak terlalu tegas; karena itu dipakai bersama uji stabilitas bootstrap.
- Label bersifat relatif terhadap 38 provinsi pada 2025, bukan ukuran risiko absolut.

## Sumber data

- Badan Nasional Penanggulangan Bencana. (2025). *Kompilasi data kejadian dan dampak bencana 2025* [Kumpulan data]. https://data.bnpb.go.id/dataset/kompilasi-data-kejadian-dan-dampak-bencana-2025
- Badan Pusat Statistik. (2025). Kepadatan penduduk dan luas daerah menurut provinsi [Tabel statistik]. https://www.bps.go.id
- Climate Hazards Center. (2025). *Climate Hazards Center Infrared Precipitation with Stations version 3 (CHIRPS v3.0)* [Kumpulan data]. University of California, Santa Barbara. https://doi.org/10.15780/G2JQ0P
- Herianto, D. (2025). *Indonesia GeoJSON & TopoJSON maps (38 provinces)* (Versi 1.0.0) [Kumpulan data, CC BY 4.0]. https://github.com/denyherianto/indonesia-geojson-topojson-maps-with-38-provinces

## Lisensi

Kode di repositori ini dirilis dengan [Lisensi MIT](../LICENSE). Data, gambar, dan pustaka dari sumber lain tetap mengikuti lisensi dan ketentuan masing-masing.
