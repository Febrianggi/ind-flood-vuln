# Catatan perubahan

[English](CHANGELOG.md) · **Bahasa Indonesia**

## 1.0.0 (2026-12-06)

Versi publik pertama.

### Ditambahkan

- Analisis R dalam bahasa Inggris (`analysis/flood_vulnerability_2025.R`) dan bahasa Indonesia (`analysis/kerawanan_banjir_2025.R`), beserta versi R Markdown keduanya. Kode mencakup pemeriksaan kualitas data, transformasi `ln(1 + x)`, uji kelayakan KMO, MSA, dan Bartlett, PCA, penentuan `k`, pengelompokan K-Means dan Ward.D2, stabilitas bootstrap, Adjusted Rand Index, dan profil klaster.
- Peta K-Means dan Ward.D2 untuk `k = 2` dalam bahasa Inggris (`maps/map_*`) dan Indonesia (`maps/peta_*`), digambar dari GeoJSON 38 provinsi.
- Dasbor interaktif (`dashboard/index.html`) dalam bahasa Indonesia dan Inggris dengan tema terang dan gelap: peta klaster yang bisa diperbesar beserta profil provinsi, ruang PCA dengan loading, kriteria untuk `k = 2` sampai `8` beserta tabulasi silang K-Means dan Ward.D2, serta tabel yang bisa diurutkan dan diunduh sebagai CSV.
- Data dasbor yang dihasilkan kode R (`data/dashboard_2025.json`): label klaster `k = 2` sampai `8` untuk kedua metode, silhouette per provinsi, dan ringkasan evaluasi.
- Pemeriksaan data (`tests/check_data.py`).
- README dan catatan perubahan dalam bahasa Inggris dan Indonesia, serta ringkasan lisensi data batas wilayah dalam bahasa Indonesia.
