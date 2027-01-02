# Catatan Perubahan

[English](CHANGELOG.md) · **Bahasa Indonesia**

Riwayat perubahan per commit beserta daftar berkas yang berubah di repositori ini (terbaru di atas).

Keterangan status: `A` Ditambahkan · `M` Diubah · `D` Dihapus · `R` Diganti nama

## Daftar Isi

- [2027-01-02: Sembunyikan scrollbar abu-abu](#2027-01-02-sembunyikan-scrollbar-abu-abu)
- [`32c49c1` (2027-01-01): Isi kotak sumber dan perbaiki dua label](#32c49c1-2027-01-01-isi-kotak-sumber-dan-perbaiki-dua-label)
- [`952c5d6` (2027-01-01): Periksa situs sebelum diterbitkan](#952c5d6-2027-01-01-periksa-situs-sebelum-diterbitkan)
- [`29f4ce4` (2026-12-29): Gambar tab hanya saat dibuka](#29f4ce4-2026-12-29-gambar-tab-hanya-saat-dibuka)
- [`e2d0595` (2026-12-18): Pertahankan fokus peta dan perbarui rincian pilihan provinsi](#e2d0595-2026-12-18-pertahankan-fokus-peta-dan-perbarui-rincian-pilihan-provinsi)
- [`11078b2` (2026-12-16): Merapikan lokasi berkas](#11078b2-2026-12-16-merapikan-lokasi-berkas)
- [`6360b15` (2026-12-14): Menambahkan Lisensi MIT](#6360b15-2026-12-14-menambahkan-lisensi-mit)
- [`170ee2c` (2026-12-13): Menghapus aturan dan variabel CSS yang tidak terpakai dari dasbor](#170ee2c-2026-12-13-menghapus-aturan-dan-variabel-css-yang-tidak-terpakai-dari-dasbor)
- [`8ff0f40` (2026-12-13): Jendela kaca di atas foto lembah yang diam, tab di bilah atas](#8ff0f40-2026-12-13-jendela-kaca-di-atas-foto-lembah-yang-diam-tab-di-bilah-atas)
- [`cd7b0ea` (2026-12-12): Menyelaraskan anggota bootstrap dan suara pemilihan klaster](#cd7b0ea-2026-12-12-menyelaraskan-anggota-bootstrap-dan-suara-pemilihan-klaster)
- [`8d5e805` · 2026-12-08 — Kursor gelombang dan kursor geser peta](#8d5e805-2026-12-08-kursor-gelombang-dan-kursor-geser-peta)
- [`b027206` · 2026-12-07 — Pembaruan catatan perubahan dwibahasa dengan daftar isi dan penjelasan berkas](#b027206-2026-12-07-pembaruan-catatan-perubahan-dwibahasa-dengan-daftar-isi-dan-penjelasan-berkas)
- [`2c02630` · 2026-12-06 — Menambahkan kredit kontributor proyek dan melengkapi kode commit catatan perubahan](#2c02630-2026-12-06-menambahkan-kredit-kontributor-proyek-dan-melengkapi-kode-commit-catatan-perubahan)
- [`c6c08b7` · 2026-12-06 — Pembaruan latar hero dasbor, tombol tema beranimasi, dan overlay landmark interaktif di atas peta](#c6c08b7-2026-12-06-pembaruan-latar-hero-dasbor-tombol-tema-beranimasi-dan-overlay-landmark-interaktif-di-atas-peta)
- [`809983e` · 2026-12-06 — Mengganti catatan perubahan menjadi riwayat per commit beserta daftar berkas](#809983e-2026-12-06-mengganti-catatan-perubahan-menjadi-riwayat-per-commit-beserta-daftar-berkas)
- [`0aad5fe` · 2026-12-06 — Menambahkan analisis kerawanan banjir, peta statis, dan dasbor interaktif](#0aad5fe-2026-12-06-menambahkan-analisis-kerawanan-banjir-peta-statis-dan-dasbor-interaktif)
- [`00c43aa` · 2026-12-06 — Commit awal](#00c43aa-2026-12-06-commit-awal)

---

## 2027-01-02: Sembunyikan scrollbar abu-abu

Scrollbar abu-abu di tepi kanan halaman sudah tidak tampil. Halaman tetap bisa digulir dengan roda mouse, sentuhan, dan keyboard.

### Ringkasan perubahan

- **Halaman dan panel (`dashboard/index.html`):** scrollbar halaman dan semua panel yang bergulir naik turun disembunyikan.
- **Tabel lebar (`dashboard/index.html`):** bagian yang bergulir ke samping tetap punya garis tipis tanpa panah, supaya pengguna mouse tahu masih ada isi lain.

### Berkas berubah (3)

- `M` `dashboard/index.html` — menyembunyikan scrollbar
- `M` `docs/CHANGELOG.id.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/CHANGELOG.md` — entri ini, dan hash entri sebelumnya

---

## `32c49c1` (2027-01-01): Isi kotak sumber dan perbaiki dua label

Teks di kotak sumber data berhenti di 80 karakter, sehingga separuh kanan kotak kosong. Dua label di tab lain juga sulit dibaca.

### Ringkasan perubahan

- **Kotak sumber (`dashboard/index.html`):** sumber data ada di kiri, kredit peta dan foto serta tautan repositori di kanan, dengan teks rata kanan kiri. Di bawah 1240 px tetap satu kolom, dan di ponsel teksnya rata kiri.
- **Lebar (`dashboard/index.html`):** kotaknya kini selebar jendela di atasnya.
- **Label panah (`dashboard/index.html`):** di tab Ruang PCA, label korban terdampak tidak lagi terpotong atau berdempetan dengan label rumah rusak, dan titik tidak lagi menutupi label.
- **Stabilitas klaster (`dashboard/index.html`):** di tab Memilih k, kini ada jarak antara angka dan keterangannya, seperti "0,612 menengah".

### Berkas berubah (3)

- `M` `dashboard/index.html` — kotak sumber, label panah, dan tabel stabilitas
- `M` `docs/CHANGELOG.md` — catatan yang sama dalam bahasa Inggris
- `M` `docs/CHANGELOG.id.md` — catatan ini dan hash catatan sebelumnya

## `952c5d6` (2027-01-01): Periksa situs sebelum diterbitkan

GitHub kini membuka situs sebelum menerbitkannya. Bila ada yang rusak, langkah penerbitan tidak berjalan dan situs yang tayang tetap seperti semula.

### Ringkasan perubahan

- **Pemeriksaan situs (`tests/check_site.py`):** membuka halaman pada lebar desktop dan ponsel lalu mengeklik setiap tab. Pemeriksaan berhenti bila ada galat skrip, berkas hilang, tautan mati di dalam situs, halaman kosong, atau halaman yang bergeser ke samping.
- **Alur kerja (`.github/workflows/pages.yml`):** penerbitan menunggu pemeriksaan. Pull request diperiksa dan tidak diterbitkan.

### Berkas berubah (6)

- `A` `.github/workflows/pages.yml` — menjalankan pemeriksaan, lalu menerbitkan situs
- `M` `README.md` — mencantumkan pemeriksaan situs
- `M` `docs/CHANGELOG.id.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/CHANGELOG.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/README.id.md` — mencantumkan pemeriksaan situs
- `A` `tests/check_site.py` — membuka halaman dan tab di Chrome lalu melaporkan yang rusak

---

## `29f4ce4` (2026-12-29): Gambar tab hanya saat dibuka

Mengubah jumlah cluster, metode, bahasa, atau tema menggambar ulang keempat tab, padahal hanya satu yang terlihat.

### Ringkasan perubahan

- **Tab (`dashboard/index.html`):** hanya tab yang terbuka yang digambar ulang. Tab lain digambar sekali saat dibuka, dengan pilihan terbaru.

### Berkas berubah (3)

- `M` `dashboard/index.html` — menandai tab tersembunyi dan menggambarnya saat dibuka
- `M` `docs/CHANGELOG.id.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/CHANGELOG.md` — entri ini dalam bahasa Inggris, dan hash entri sebelumnya

---

## `e2d0595` (2026-12-18): Pertahankan fokus peta dan perbarui rincian pilihan provinsi

Pemilihan provinsi mempertahankan fokus keyboard pada wilayahnya. Sorotan peta, diagram pencar, dan tabel diperbarui tanpa membangun ulang semua kontrol.

### Ringkasan perubahan

- **`dashboard/index.html`** Gambar salinan visual tanpa interaksi di atas provinsi terpilih dan pertahankan posisi elemen asli.

### Berkas berubah (3)

- `M` `dashboard/index.html` — Gambar salinan visual tanpa interaksi di atas provinsi terpilih dan pertahankan posisi elemen asli.
- `M` `docs/CHANGELOG.md` — Catat perubahan dan tautkan commit sebelumnya.
- `M` `docs/CHANGELOG.id.md` — Catat perubahan dan tautkan commit sebelumnya.

## `11078b2` (2026-12-16): Merapikan lokasi berkas

Memindahkan `README.id.md`, catatan perubahan, dan `DATA_LICENSE*.md` ke `docs/`, serta memperbarui tautan lisensi di `dashboard/index.html` dan seluruh tautan relatif README.

<details><summary>Berkas berubah (9)</summary>

- `M` `README.md` — Memperbarui tautan relatif dan struktur repositori
- `M` `dashboard/index.html` — Memperbarui jalur aset/dokumen agar mengikuti lokasi baru
- `R` `CHANGELOG.id.md` -> `docs/CHANGELOG.id.md` — Dipindahkan dari `CHANGELOG.id.md` ke `docs/CHANGELOG.id.md`
- `M` `docs/CHANGELOG.id.md` — Mengisi hash commit sebelumnya dan mencatat penataan lokasi berkas
- `R` `CHANGELOG.md` -> `docs/CHANGELOG.md` — Dipindahkan dari `CHANGELOG.md` ke `docs/CHANGELOG.md`
- `M` `docs/CHANGELOG.md` — Mengisi hash commit sebelumnya dan mencatat penataan lokasi berkas
- `R` `data/DATA_LICENSE.id.md` -> `docs/DATA_LICENSE.id.md` — Dipindahkan dari `data/DATA_LICENSE.id.md` ke `docs/DATA_LICENSE.id.md`
- `R` `data/DATA_LICENSE.md` -> `docs/DATA_LICENSE.md` — Dipindahkan dari `data/DATA_LICENSE.md` ke `docs/DATA_LICENSE.md`
- `R` `README.id.md` -> `docs/README.id.md` — Dipindahkan dari `README.id.md` ke `docs/README.id.md`

</details>

---

## `6360b15` (2026-12-14): Menambahkan Lisensi MIT

Menambahkan Lisensi MIT untuk kode, sehingga orang lain boleh memakainya ulang asalkan pemberitahuan hak cipta tetap disertakan. Kedua README kini punya bagian Lisensi, yang juga menyebutkan bahwa data, gambar, dan pustaka dari sumber lain tetap mengikuti ketentuan masing-masing.

### Berkas berubah (5)

- `A` `LICENSE` — Teks Lisensi MIT beserta pemegang hak cipta
- `M` `README.md` — Menambahkan bagian License dan mencantumkan `LICENSE` di struktur repositori
- `M` `README.id.md` — Perubahan yang sama dalam bahasa Indonesia
- `M` `CHANGELOG.md` — Mengisi hash commit sebelumnya dan menambahkan entri ini
- `M` `CHANGELOG.id.md` — Perubahan yang sama dalam bahasa Indonesia

---

## `170ee2c` (2026-12-13): Menghapus aturan dan variabel CSS yang tidak terpakai dari dasbor

Audit kode tidak terpakai menemukan sisa gaya dari desain kaca yang tidak dipakai elemen atau aturan mana pun. Tampilan dasbor tidak berubah.

### Ringkasan perubahan

- **Gaya dasbor (`dashboard/index.html`):** tidak ada elemen berkelas `glass` (jendelanya `.glass-window`), jadi `.glass` keluar dari selektor panel bersama; aturan `.sr` serta variabel `--page-bg` dan `--hero-bg` yang tidak dibaca apa pun dihapus.

### Berkas berubah (3)

- `M` `CHANGELOG.id.md` — Mencatat pembersihan ini dan hash commit sebelumnya.
- `M` `CHANGELOG.md` — Mencatat pembersihan ini dan hash commit sebelumnya (bahasa Inggris).
- `M` `dashboard/index.html` — Menghapus selektor .glass, aturan .sr, --page-bg, dan --hero-bg yang tidak dipakai.

## `8ff0f40` (2026-12-13): Jendela kaca di atas foto lembah yang diam, tab di bilah atas

Dasbor kini memakai gaya glassmorphism sesuai permintaan: foto lembah tetap diam di belakang setiap tampilan tanpa lapisan penutup, judul dan aplikasi berada di atas kaca buram, dan keempat tab pindah ke bilah atas yang menempel.

### Ringkasan perubahan

- **Foto yang diam (`dashboard/index.html`):** hero tidak lagi memuat gambarnya sendiri (`.mast-photo` dihapus). `body::before` memuat foto lembah yang diam di layar (1280 px, 1920 px di atas 1280) tanpa lapisan atau pita gradasi di atasnya, sehingga tidak ada bagian yang tampak terpotong saat halaman digulir. Mode gelap meredupkan seluruh foto secara rata (`rgba(4, 10, 18, 0.35)`).
- **Kartu judul (`dashboard/index.html`):** scrim masthead dihapus; judul dan pengantar berada di kartu kaca sendiri dengan isian sedikit lebih pekat, dan warnanya mengikuti tema.
- **Lapisan kaca (`dashboard/index.html`):** mengikuti referensi Febri, `#app` menjadi satu jendela kaca buram besar (`.glass-window`: isian putih 34% atau biru tua 50%, blur latar 26 px, sudut 28 px, tepi tipis yang terang, kilau samar di sudut kiri atas, bayangan dalam yang lembut). Kartu, baris kontrol, dan bingkai tabel menjadi panel yang lebih terang di dalamnya dengan tepi sendiri tanpa blur kedua. Footer, tombol zoom, petunjuk peta, sorotan provinsi, status memuat, dan catatan data memakai token kaca yang sama; footer dan lapisan di atas peta memakai isian lebih pekat karena langsung berada di atas foto atau peta, sehingga tidak ada teks yang langsung berada di atas foto.
- **Tab di bilah atas (`dashboard/index.html`):** daftar tab pindah dari aplikasi ke bilah atas, di antara judul dan kapsul bahasa, dan bilah itu kini berupa kaca gelap yang menempel di kedua tema. Di bawah 1024 px tab menempati baris kedua bilah yang sama; di ponsel judul dan kapsul berbagi baris pertama. Tab tetap tersembunyi sampai data selesai dimuat.
- **Kontras (`dashboard/index.html`):** teks redup digelapkan menjadi `#2E3A48` dan tautan `#0A5B70` (terang); teks redup dan label tab di mode gelap dicerahkan menjadi `#DCE5EE`. Pemeriksaan tangkapan layar terhadap piksel nyata di balik teks, pada 390 dan 1440 px di kedua tema, menunjukkan semua teks lolos WCAG AA.
- **README (`README.md`, `README.id.md`):** menjelaskan jendela kaca, foto yang diam, dan letak tab di bilah atas.

### Berkas berubah (5)

- `M` `CHANGELOG.id.md` — Menambahkan entri ini dan hash commit sebelumnya.
- `M` `CHANGELOG.md` — Menambahkan entri ini dan hash commit sebelumnya.
- `M` `README.id.md` — Menjelaskan tata letak kaca dan letak tab di panduan membaca.
- `M` `README.md` — Menjelaskan tata letak kaca dan letak tab di panduan membaca bahasa Inggris.
- `M` `dashboard/index.html` — Foto yang diam, kartu judul kaca, jendela dan panel kaca, tab di bilah atas yang menempel.

## `cd7b0ea` (2026-12-12): Menyelaraskan anggota bootstrap dan suara pemilihan klaster

Ward memakai skala PCA yang sama pada peta dan bootstrap. Nilai kelompok kecilnya 0,612. K-Means tetap terpilih.

### Ringkasan perubahan

- **Metode (`analysis/kerawanan_banjir_2025.R`)** Memasangkan Jaccard menurut anggota dan menolak partisi acuan yang berbeda.
- **Interpretasi (`dashboard/index.html`)** Menampilkan enam suara, aturan k terkecil saat seri dan statistik gap.

<details><summary>Berkas berubah (10)</summary>

- `M` `CHANGELOG.id.md` — Mencatat revisi ini dan menautkan commit sebelumnya.
- `M` `CHANGELOG.md` — Mencatat revisi ini dan menautkan commit sebelumnya.
- `M` `README.id.md` — Memasangkan Jaccard menurut anggota dan menolak partisi acuan yang berbeda. Menampilkan enam suara, aturan k terkecil saat seri dan statistik gap.
- `M` `README.md` — Memasangkan Jaccard menurut anggota dan menolak partisi acuan yang berbeda. Menampilkan enam suara, aturan k terkecil saat seri dan statistik gap.
- `M` `analysis/flood_vulnerability_2025.R` — Memasangkan Jaccard menurut anggota dan menolak partisi acuan yang berbeda.
- `M` `analysis/flood_vulnerability_2025.Rmd` — Memasangkan Jaccard menurut anggota dan menolak partisi acuan yang berbeda.
- `M` `analysis/kerawanan_banjir_2025.R` — Memasangkan Jaccard menurut anggota dan menolak partisi acuan yang berbeda.
- `M` `analysis/kerawanan_banjir_2025.Rmd` — Memasangkan Jaccard menurut anggota dan menolak partisi acuan yang berbeda.
- `M` `dashboard/index.html` — Menampilkan enam suara, aturan k terkecil saat seri dan statistik gap.
- `M` `data/dashboard_2025.json` — Memperbarui dua nilai Jaccard Ward setelah menghapus standardisasi ulang.

</details>

## `8d5e805` (2026-12-08): Kursor gelombang dan kursor geser peta

Memberi dasbor kursor sendiri: panah dengan gelombang air (biru saat diam, oranye di atas elemen yang bisa diklik), dan kursor panah empat arah untuk menggeser peta (titik biru, oranye dan lebih rapat saat diseret).

### Ringkasan perubahan

- **Kursor kustom (`dashboard/index.html`):** kursor SVG data-URI dengan varian hover untuk tautan dan tombol; kolom teks tetap memakai kursor teks dan layar sentuh tidak menampilkannya.
- **Kursor geser peta (`dashboard/index.html`):** `#map.grab` dan `#map.dragging` memakai kursor SVG kustom `--cur-grab` dan `--cur-grabbing`, dengan cadangan kursor grab dan grabbing bawaan sistem.

### Berkas berubah (3)

- `M` `CHANGELOG.md` — Mengisi hash commit sebelumnya dan menambahkan entri ini
- `M` `CHANGELOG.id.md` — Mengisi hash commit sebelumnya dan menambahkan entri ini (bahasa Indonesia)
- `M` `dashboard/index.html` — Kursor gelombang dan kursor geser peta

---

## `b027206` (2026-12-07): Pembaruan catatan perubahan dwibahasa dengan daftar isi dan penjelasan berkas

Menata ulang kedua catatan perubahan menjadi dokumentasi teknis per commit yang dapat dinavigasi, lengkap dengan ringkasan naratif, rincian perubahan, penjelasan tiap berkas, serta pelengkapan kode commit yang belum tercantum.

### Ringkasan perubahan

- **Daftar isi interaktif (`CHANGELOG.md`, `CHANGELOG.id.md`):** Menambahkan tautan navigasi dari yang terbaru menggunakan jangkar tanda hubung tunggal yang cocok dengan setiap judul commit.
- **Pelengkapan kode commit (`CHANGELOG.md`, `CHANGELOG.id.md`):** Melengkapi kode commit singkat `2c02630` (2026-12-06) pada entri kredit kontributor yang sebelumnya belum memiliki hash.
- **Rincian perubahan dan anotasi berkas (`CHANGELOG.md`, `CHANGELOG.id.md`):** Menambahkan paragraf ringkasan naratif, poin `Ringkasan perubahan` untuk commit substantif, dan keterangan singkat pada setiap berkas yang berubah.

### Berkas berubah (2)

- `M` `CHANGELOG.id.md` — Memperbarui catatan perubahan Indonesia dengan Daftar Isi, pelengkapan hash `2c02630`, ringkasan naratif, dan penjelasan per berkas
- `M` `CHANGELOG.md` — Memperbarui catatan perubahan Inggris dengan Table of Contents, pelengkapan hash `2c02630`, ringkasan naratif, dan penjelasan per berkas

---

## `2c02630` (2026-12-06): Menambahkan kredit kontributor proyek dan melengkapi kode commit catatan perubahan

Menambahkan trailer `Co-authored-by` pada metadata commit untuk mencantumkan ketiga kontributor proyek di GitHub serta melengkapi kode commit `c6c08b7` pada kedua catatan perubahan dwibahasa.

### Berkas berubah (2)

- `M` `CHANGELOG.id.md` — Menambahkan entri commit kredit kontributor dan melengkapi kode commit `c6c08b7`
- `M` `CHANGELOG.md` — Menambahkan entri commit kredit kontributor dan melengkapi kode commit `c6c08b7`

---

## `c6c08b7` (2026-12-06): Pembaruan latar hero dasbor, tombol tema beranimasi, dan overlay landmark interaktif di atas peta

Menghadirkan pembaruan visual dan interaktivitas utama pada dasbor kerawanan banjir 2025, memadukan latar hero sungai monsun dan kapsul tema beranimasi dengan kartu sorotan landmark 38 provinsi langsung di atas peta interaktif.

### Ringkasan perubahan

- **Latar hero & tipografi (`dashboard/index.html`, `dashboard/img/flood-hero-*.webp`):** Menambahkan gambar hero sungai monsun WebP responsif (768/1280/1920 px) dengan pudar opasitas bawah, gradien transisi bertingkat, dan tipografi Archivo/Public Sans.
- **Kapsul kontrol beranimasi (`dashboard/index.html`):** Membangun kapsul kontrol frosted yang menggabungkan pengalih bahasa `ID / EN` dengan tombol tema bulan/matahari melingkar beranimasi.
- **Sorotan landmark 38 provinsi di peta (`dashboard/index.html`, `dashboard/img/landmarks/*.webp`):** Menyematkan kartu foto landmark dan konteks provinsi di sisi kiri peta yang diperbesar sambil mempertahankan poligon provinsi yang dapat digeser/diklik, animasi zoom halus, dan reset pencarian.
- **Atribusi lisensi & dokumentasi (`data/DATA_LICENSE*.md`, `README*.md`, `CHANGELOG*.md`):** Mendokumentasikan pencipta dan lisensi Wikimedia Commons untuk ke-38 foto landmark serta memperbarui README dan catatan perubahan dwibahasa.

<details>
<summary>Berkas berubah (48)</summary>

- `M` `CHANGELOG.id.md` — Menambahkan entri untuk latar hero dasbor, tombol tema beranimasi, dan overlay landmark
- `M` `CHANGELOG.md` — Menambahkan entri bahasa Inggris untuk pembaruan latar hero, tombol tema, dan overlay landmark
- `M` `README.id.md` — Mendokumentasikan kapsul kontrol frosted, reset zoom halus, dan kartu Sorotan Provinsi di peta
- `M` `README.md` — Memperbarui panduan dasbor untuk kapsul tombol frosted, reset zoom peta, dan kartu sorotan landmark
- `A` `dashboard/img/flood-hero-1280.webp` — Menambahkan gambar latar hero sungai monsun WebP responsif lebar 1280 px
- `A` `dashboard/img/flood-hero-1920.webp` — Menambahkan gambar latar hero sungai monsun WebP responsif lebar 1920 px
- `A` `dashboard/img/flood-hero-768.webp` — Menambahkan gambar latar hero sungai monsun WebP responsif lebar 768 px
- `A` `dashboard/img/landmarks/aceh.webp` — Menambahkan foto landmark Aceh (Masjid Raya Baiturrahman)
- `A` `dashboard/img/landmarks/bali.webp` — Menambahkan foto landmark Bali (Pura Ulun Danu Beratan)
- `A` `dashboard/img/landmarks/bangka-belitung.webp` — Menambahkan foto landmark Kepulauan Bangka Belitung (Mercusuar Pulau Lengkuas)
- `A` `dashboard/img/landmarks/banten.webp` — Menambahkan foto landmark Banten (Masjid Agung Banten)
- `A` `dashboard/img/landmarks/bengkulu.webp` — Menambahkan foto landmark Bengkulu (Benteng Marlborough)
- `A` `dashboard/img/landmarks/di-yogyakarta.webp` — Menambahkan foto landmark DI Yogyakarta (Tugu Yogyakarta)
- `A` `dashboard/img/landmarks/dki-jakarta.webp` — Menambahkan foto landmark DKI Jakarta (Monumen Nasional (Monas) dan lanskap Jakarta)
- `A` `dashboard/img/landmarks/gorontalo.webp` — Menambahkan foto landmark Gorontalo (Benteng Otanaha)
- `A` `dashboard/img/landmarks/jambi.webp` — Menambahkan foto landmark Jambi (Kompleks Candi Muaro Jambi)
- `A` `dashboard/img/landmarks/jawa-barat.webp` — Menambahkan foto landmark Jawa Barat (Gedung Sate)
- `A` `dashboard/img/landmarks/jawa-tengah.webp` — Menambahkan foto landmark Jawa Tengah (Candi Borobudur)
- `A` `dashboard/img/landmarks/jawa-timur.webp` — Menambahkan foto landmark Jawa Timur (Gunung Bromo)
- `A` `dashboard/img/landmarks/kalimantan-barat.webp` — Menambahkan foto landmark Kalimantan Barat (Tugu Khatulistiwa, Pontianak)
- `A` `dashboard/img/landmarks/kalimantan-selatan.webp` — Menambahkan foto landmark Kalimantan Selatan (Kota Banjarmasin dan tepian sungai)
- `A` `dashboard/img/landmarks/kalimantan-tengah.webp` — Menambahkan foto landmark Kalimantan Tengah (Taman Nasional Tanjung Puting)
- `A` `dashboard/img/landmarks/kalimantan-timur.webp` — Menambahkan foto landmark Kalimantan Timur (Masjid Islamic Center Samarinda)
- `A` `dashboard/img/landmarks/kalimantan-utara.webp` — Menambahkan foto landmark Kalimantan Utara (Islamic Center Baitul Izzah, Tarakan)
- `A` `dashboard/img/landmarks/kepulauan-riau.webp` — Menambahkan foto landmark Kepulauan Riau (Jembatan Barelang)
- `A` `dashboard/img/landmarks/lampung.webp` — Menambahkan foto landmark Lampung (Menara Siger)
- `A` `dashboard/img/landmarks/maluku-utara.webp` — Menambahkan foto landmark Maluku Utara (Gunung Gamalama, Ternate)
- `A` `dashboard/img/landmarks/maluku.webp` — Menambahkan foto landmark Maluku (Jembatan Merah Putih)
- `A` `dashboard/img/landmarks/nusa-tenggara-barat.webp` — Menambahkan foto landmark Nusa Tenggara Barat (Gunung Rinjani)
- `A` `dashboard/img/landmarks/nusa-tenggara-timur.webp` — Menambahkan foto landmark Nusa Tenggara Timur (Pulau Padar, Taman Nasional Komodo)
- `A` `dashboard/img/landmarks/papua-barat-daya.webp` — Menambahkan foto landmark Papua Barat Daya (Kepulauan Raja Ampat)
- `A` `dashboard/img/landmarks/papua-barat.webp` — Menambahkan foto landmark Papua Barat (Pegunungan Arfak)
- `A` `dashboard/img/landmarks/papua-pegunungan.webp` — Menambahkan foto landmark Papua Pegunungan (Lembah Baliem, Wamena)
- `A` `dashboard/img/landmarks/papua-selatan.webp` — Menambahkan foto landmark Papua Selatan (Taman Nasional Wasur, Merauke)
- `A` `dashboard/img/landmarks/papua-tengah.webp` — Menambahkan foto landmark Papua Tengah (Puncak Jaya, Taman Nasional Lorentz)
- `A` `dashboard/img/landmarks/papua.webp` — Menambahkan foto landmark Papua (Jembatan Youtefa, Teluk Jayapura)
- `A` `dashboard/img/landmarks/riau.webp` — Menambahkan foto landmark Riau (Istana Siak Sri Indrapura)
- `A` `dashboard/img/landmarks/sulawesi-barat.webp` — Menambahkan foto landmark Sulawesi Barat (Perahu layar Sandeq)
- `A` `dashboard/img/landmarks/sulawesi-selatan.webp` — Menambahkan foto landmark Sulawesi Selatan (Benteng Rotterdam)
- `A` `dashboard/img/landmarks/sulawesi-tengah.webp` — Menambahkan foto landmark Sulawesi Tengah (Danau Lindu, Taman Nasional Lore Lindu)
- `A` `dashboard/img/landmarks/sulawesi-tenggara.webp` — Menambahkan foto landmark Sulawesi Tenggara (Benteng Keraton Buton (Wolio))
- `A` `dashboard/img/landmarks/sulawesi-utara.webp` — Menambahkan foto landmark Sulawesi Utara (Taman Nasional Bunaken)
- `A` `dashboard/img/landmarks/sumatera-barat.webp` — Menambahkan foto landmark Sumatera Barat (Jam Gadang)
- `A` `dashboard/img/landmarks/sumatera-selatan.webp` — Menambahkan foto landmark Sumatera Selatan (Jembatan Ampera)
- `A` `dashboard/img/landmarks/sumatera-utara.webp` — Menambahkan foto landmark Sumatera Utara (Danau Toba)
- `M` `dashboard/index.html` — Memperbarui latar hero, kapsul tema beranimasi, animasi zoom peta halus, dan overlay kartu landmark 38 provinsi
- `M` `data/DATA_LICENSE.id.md` — Menambahkan tabel atribusi Wikimedia Commons untuk ke-38 foto landmark provinsi dan ilustrasi hero
- `M` `data/DATA_LICENSE.md` — Mendokumentasikan pencipta dan lisensi bebas Wikimedia Commons untuk ke-38 foto landmark dan visual hero

</details>

---

## `809983e` (2026-12-06): Mengganti catatan perubahan menjadi riwayat per commit beserta daftar berkas

Mengubah format catatan perubahan dari ringkasan umum menjadi riwayat per commit lengkap dengan daftar berkas di kedua bahasa, serta memperbarui tautannya di kedua README.

### Ringkasan perubahan

- **Penulisan ulang riwayat per commit (`CHANGELOG.md`, `CHANGELOG.id.md`):** Mencatat seluruh commit repositori secara kronologis beserta inventaris status berkas `A`/`M`/`D`/`R`.
- **Tautan dokumentasi (`README.md`, `README.id.md`):** Memperbarui kalimat rujukan catatan perubahan pada kedua berkas README.

### Berkas berubah (4)

- `M` `CHANGELOG.id.md` — Mengganti ringkasan catatan perubahan menjadi riwayat per commit dan daftar berkas berbahasa Indonesia
- `M` `CHANGELOG.md` — Mengganti ringkasan catatan perubahan menjadi riwayat per commit dan daftar berkas berbahasa Inggris
- `M` `README.id.md` — Memperbarui rujukan tautan catatan perubahan pada README Indonesia
- `M` `README.md` — Memperbarui rujukan tautan catatan perubahan pada README Inggris

---

## `0aad5fe` (2026-12-06): Menambahkan analisis kerawanan banjir, peta statis, dan dasbor interaktif

Membangun proyek lengkap analisis kerawanan banjir 38 provinsi Indonesia 2025, mencakup alur analisis R/R Markdown dwibahasa (PCA, K-Means, dan Ward.D2), peta klaster statis, dataset tervalidasi, dan dasbor interaktif empat tab.

### Ringkasan perubahan

- **Alur analisis R & R Markdown dwibahasa (`analysis/`):** Mengimplementasikan uji kualitas data, transformasi kecondongan `ln(1 + x)`, seleksi KMO/MSA, PCA, K-Means (`k = 2`), Ward.D2, dan uji stabilitas bootstrap Jaccard dalam bahasa Inggris dan Indonesia.
- **Data geospasial & tabular (`data/`):** Menambahkan dataset CSV kerawanan banjir 38 provinsi, batas wilayah GeoJSON provinsi, berkas `dashboard_2025.json` hasil komputasi, dan lisensi data dwibahasa.
- **Dasbor & peta statis (`dashboard/index.html`, `index.html`, `maps/`):** Membuat dasbor web empat tab dwibahasa (Peta, Ruang PCA, Memilih k, Tabel data), pengalihan HTML root, serta peta koroplet statis K-Means dan Ward.D2.
- **Validasi & dokumentasi (`tests/check_data.py`, `README*.md`, `CHANGELOG*.md`, `.gitignore`):** Menambahkan skrip uji konsistensi CSV/JSON/GeoJSON beserta README dwibahasa dan catatan perubahan awal.

<details>
<summary>Berkas berubah (21)</summary>

- `A` `.gitignore` — Mengecualikan keluaran lokal R/knitr dan berkas sementara dari pelacakan Git
- `A` `CHANGELOG.id.md` — Membuat berkas catatan perubahan awal berbahasa Indonesia
- `A` `CHANGELOG.md` — Membuat berkas catatan perubahan awal berbahasa Inggris
- `A` `README.id.md` — Menambahkan dokumentasi proyek dan panduan reproduksi lengkap berbahasa Indonesia
- `M` `README.md` — Mengembangkan README awal menjadi dokumentasi lengkap berbahasa Inggris beserta panduan dasbor
- `A` `analysis/flood_vulnerability_2025.R` — Menambahkan skrip analisis R berbahasa Inggris untuk PCA, K-Means, Ward.D2, dan ekspor peta
- `A` `analysis/flood_vulnerability_2025.Rmd` — Menambahkan laporan naratif R Markdown berbahasa Inggris
- `A` `analysis/kerawanan_banjir_2025.R` — Menambahkan skrip analisis R berbahasa Indonesia yang setara dengan versi Inggris
- `A` `analysis/kerawanan_banjir_2025.Rmd` — Menambahkan laporan naratif R Markdown berbahasa Indonesia
- `A` `dashboard/index.html` — Membangun dasbor interaktif dwibahasa empat tab mandiri
- `A` `data/DATA_LICENSE.id.md` — Menambahkan keterangan lisensi CC BY 4.0 berbahasa Indonesia untuk GeoJSON provinsi
- `A` `data/DATA_LICENSE.md` — Menambahkan keterangan lisensi CC BY 4.0 berbahasa Inggris untuk GeoJSON provinsi
- `A` `data/dashboard_2025.json` — Mengekspor muatan hasil PCA, klastering, stabilitas, dan metrik untuk dasbor
- `A` `data/dataset_kerawanan_banjir_indonesia_2025.csv` — Menambahkan dataset kerawanan banjir 38 provinsi 2025 (CHIRPS, BPS, BNPB)
- `A` `data/indonesia-38-provinces.geojson` — Menambahkan poligon batas 38 provinsi Indonesia untuk pemetaan
- `A` `index.html` — Menambahkan halaman pengalihan root HTML menuju `dashboard/`
- `A` `maps/map_kmeans_k2.png` — Menambahkan peta koroplet statis K-Means (`k = 2`) versi bahasa Inggris
- `A` `maps/map_ward_k2.png` — Menambahkan peta koroplet statis Ward.D2 (`k = 2`) versi bahasa Inggris
- `A` `maps/peta_kmeans_k2.png` — Menambahkan peta koroplet statis K-Means (`k = 2`) versi bahasa Indonesia
- `A` `maps/peta_ward_k2.png` — Menambahkan peta koroplet statis Ward.D2 (`k = 2`) versi bahasa Indonesia
- `A` `tests/check_data.py` — Menambahkan skrip Python untuk memvalidasi konsistensi CSV, JSON, GeoJSON, dan aset dasbor

</details>

---

## `00c43aa` (2026-12-06): Commit awal

Menginisialisasi repositori dengan berkas `README.md` awal.

### Berkas berubah (1)

- `A` `README.md` — Membuat berkas `README.md` awal sebagai penanda repositori
