packages <- c(
  "tidyverse", "psych", "factoextra", "cluster",
  "mclust", "fpc", "sf", "jsonlite"
)
new_packages <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(new_packages) > 0) install.packages(new_packages)
invisible(lapply(packages, library, character.only = TRUE))

select    <- dplyr::select
filter    <- dplyr::filter

file_data <- "data/dataset_kerawanan_banjir_indonesia_2025.csv"
file_peta <- "data/indonesia-38-provinces.geojson"

PAKAI_LOG <- TRUE
K_MANUAL  <- NA
SEED      <- 123
BATAS_MSA <- 0.50

skewness <- function(x) { m <- mean(x); mean((x - m)^3) / mean((x - m)^2)^1.5 }

davies_bouldin <- function(m, cl) {
  ks <- sort(unique(cl))
  cen <- t(sapply(ks, function(j) colMeans(m[cl == j, , drop = FALSE])))
  s <- sapply(seq_along(ks), function(j)
    mean(sqrt(rowSums(sweep(m[cl == ks[j], , drop = FALSE], 2, cen[j, ])^2))))
  dc <- as.matrix(dist(cen))
  mean(sapply(seq_along(ks), function(i) max((s[i] + s[-i]) / dc[i, -i])))
}

dir.create("output", showWarnings = FALSE)
dir.create("output/gambar", showWarnings = FALSE)
dir.create("maps", showWarnings = FALSE)

simpan_gambar <- function(plot, nama, w = 8, h = 5) {
  plot <- plot + labs(title = NULL, subtitle = NULL)
  ggsave(file.path("output/gambar", nama), plot, width = w, height = h, dpi = 300, bg = "white")
  print(plot)
}

variables <- c(
  "Curah_Hujan_Rata2_mm",
  "Kepadatan_Penduduk_jiwa_km2",
  "Luas_Wilayah_km2",
  "Kejadian_Banjir",
  "Rumah_Rusak_Akibat_Banjir",
  "Korban_Terdampak_Banjir"
)

label_var <- c(
  Curah_Hujan_Rata2_mm        = "Curah hujan (mm/tahun)",
  Kepadatan_Penduduk_jiwa_km2 = "Kepadatan (jiwa/km²)",
  Luas_Wilayah_km2            = "Luas wilayah (km²)",
  Kejadian_Banjir             = "Kejadian banjir",
  Rumah_Rusak_Akibat_Banjir   = "Rumah rusak",
  Korban_Terdampak_Banjir     = "Korban terdampak"
)

data <- read.csv(file_data, sep = ",", dec = ".",
                 stringsAsFactors = FALSE, check.names = FALSE)

df <- data %>%
  mutate(Provinsi = trimws(Provinsi), Tahun = 2025) %>%
  select(Provinsi, Tahun, all_of(variables)) %>%
  mutate(across(all_of(variables), as.numeric))

str(df)

cat("Jumlah provinsi:", nrow(df), "\n")
if (nrow(df) != 38) warning("Jumlah provinsi bukan 38. Periksa data.")

missing_table <- tibble(
  Variabel = variables,
  Missing  = colSums(is.na(df[variables])),
  Persen   = round(100 * colSums(is.na(df[variables])) / nrow(df), 2)
)
print(missing_table)
write_csv(missing_table, "output/01_missing_value.csv")

cat("Duplikasi nama provinsi:", sum(duplicated(df$Provinsi)), "\n")

konstan <- variables[sapply(df[variables], function(x) var(x, na.rm = TRUE) == 0)]
cat("Variabel konstan:", ifelse(length(konstan) == 0, "tidak ada", konstan), "\n")

cat("Nilai negatif:", sum(df[variables] < 0, na.rm = TRUE), "\n")

df_complete <- df %>% drop_na(all_of(variables))
cat("Observasi lengkap:", nrow(df_complete), "\n")

descriptive_statistics <- df_complete %>%
  select(all_of(variables)) %>%
  psych::describe() %>%
  as.data.frame() %>%
  rownames_to_column("Variabel") %>%
  select(Variabel, n, mean, sd, median, min, max, kurtosis) %>%
  mutate(skew = sapply(df_complete[variables], skewness)[Variabel],
         CV_persen = 100 * sd / mean)

print(descriptive_statistics, digits = 3)
write_csv(descriptive_statistics, "output/02_statistik_deskriptif.csv")

data_long <- df_complete %>%
  pivot_longer(all_of(variables), names_to = "Variabel", values_to = "Nilai") %>%
  mutate(Variabel = factor(label_var[Variabel], levels = label_var))

p_hist <- ggplot(data_long, aes(Nilai)) +
  geom_histogram(bins = 15, fill = "steelblue", color = "white") +
  facet_wrap(~ Variabel, scales = "free") +
  theme_minimal() +
  labs(title = "Distribusi Enam Variabel Kerawanan Banjir 2025",
       x = "Nilai", y = "Frekuensi")
simpan_gambar(p_hist, "02a_histogram.png", 10, 6)

p_box <- ggplot(data_long, aes(x = "", y = Nilai)) +
  geom_boxplot(fill = "lightblue", outlier.color = "red") +
  facet_wrap(~ Variabel, scales = "free") +
  theme_minimal() +
  labs(title = "Boxplot Enam Variabel", x = NULL, y = "Nilai")
simpan_gambar(p_box, "02b_boxplot.png", 10, 6)

outlier_table <- df_complete %>%
  pivot_longer(all_of(variables), names_to = "Variabel", values_to = "Nilai") %>%
  group_by(Variabel) %>%
  mutate(Q1 = quantile(Nilai, .25), Q3 = quantile(Nilai, .75),
         Batas_Atas = Q3 + 1.5 * (Q3 - Q1),
         Batas_Bawah = Q1 - 1.5 * (Q3 - Q1)) %>%
  filter(Nilai > Batas_Atas | Nilai < Batas_Bawah) %>%
  select(Variabel, Provinsi, Nilai, Batas_Bawah, Batas_Atas) %>%
  arrange(Variabel, desc(Nilai)) %>%
  ungroup()
print(outlier_table, n = Inf)
write_csv(outlier_table, "output/02_outlier_iqr.csv")

p_rank <- data_long %>%
  group_by(Variabel) %>%
  slice_max(Nilai, n = 10) %>%
  ungroup() %>%
  mutate(Provinsi = reorder(paste(Provinsi, Variabel, sep = "___"), Nilai)) %>%
  ggplot(aes(Nilai, Provinsi)) +
  geom_col(fill = "steelblue") +
  scale_y_discrete(labels = function(x) sub("___.*$", "", x)) +
  facet_wrap(~ Variabel, scales = "free") +
  theme_minimal(base_size = 9) +
  labs(title = "Sepuluh Provinsi Tertinggi per Variabel", x = "Nilai", y = NULL)
simpan_gambar(p_rank, "02c_top10_provinsi.png", 12, 8)

skew_awal <- sapply(df_complete[variables], skewness)
var_log   <- if (PAKAI_LOG) names(skew_awal)[abs(skew_awal) > 1] else character(0)

df_model <- df_complete %>%
  mutate(across(all_of(var_log), log1p))

transformasi_table <- tibble(
  Variabel        = variables,
  Skewness_Awal   = skew_awal,
  Ditransformasi  = variables %in% var_log,
  Skewness_Akhir  = sapply(df_model[variables], skewness)
)
print(transformasi_table)
write_csv(transformasi_table, "output/03_transformasi.csv")

p_box_log <- df_model %>%
  pivot_longer(all_of(variables), names_to = "Variabel", values_to = "Nilai") %>%
  mutate(Variabel = factor(label_var[Variabel], levels = label_var)) %>%
  ggplot(aes(x = "", y = Nilai)) +
  geom_boxplot(fill = "lightgreen", outlier.color = "red") +
  facet_wrap(~ Variabel, scales = "free") +
  theme_minimal() +
  labs(title = "Boxplot Setelah Transformasi", x = NULL, y = "Nilai")
simpan_gambar(p_box_log, "03_boxplot_setelah_transformasi.png", 10, 6)

X <- df_model %>% select(all_of(variables)) %>% scale()
rownames(X) <- df_model$Provinsi
R <- cor(X)

print(round(R, 3))
write_csv(as.data.frame(round(R, 3)) %>% rownames_to_column("Variabel"),
          "output/04_korelasi.csv")

png("output/gambar/04_pairs_panels.png", width = 2400, height = 2400, res = 300)
psych::pairs.panels(df_model[variables], method = "pearson",
                    hist.col = "lightblue", density = TRUE, ellipses = TRUE)
dev.off()

kmo_result <- psych::KMO(R)
print(kmo_result)

bartlett_result <- psych::cortest.bartlett(R, n = nrow(X))
print(bartlett_result)

correlation_determinant <- det(R)

kelayakan_table <- tibble(
  Uji     = c("KMO keseluruhan", paste("MSA", variables),
              "Bartlett Chi-square", "Bartlett df", "Bartlett p-value",
              "Determinan korelasi"),
  Nilai   = c(kmo_result$MSA, kmo_result$MSAi,
              bartlett_result$chisq, bartlett_result$df, bartlett_result$p.value,
              correlation_determinant),
  Kriteria = c(">= 0,50", rep(">= 0,50", length(variables)),
               "-", "-", "< 0,05", "> 0,00001")
)
print(kelayakan_table, n = Inf)
write_csv(kelayakan_table, "output/04_kelayakan_pca.csv")

variables_pca <- variables
msa_iterasi   <- list()
repeat {
  kmo_i <- psych::KMO(cor(X[, variables_pca]))
  msa_iterasi[[length(msa_iterasi) + 1]] <- tibble(
    Langkah = length(msa_iterasi) + 1, Variabel = names(kmo_i$MSAi),
    MSA = kmo_i$MSAi, KMO_keseluruhan = kmo_i$MSA)
  if (min(kmo_i$MSAi) >= BATAS_MSA) break
  buang <- names(which.min(kmo_i$MSAi))
  message("Dibuang (MSA ", round(min(kmo_i$MSAi), 3), "): ", buang)
  variables_pca <- setdiff(variables_pca, buang)
}
msa_iterasi <- bind_rows(msa_iterasi)
print(msa_iterasi, n = Inf)
write_csv(msa_iterasi, "output/04_msa_iterasi.csv")
variabel_dibuang <- setdiff(variables, variables_pca)

X <- X[, variables_pca]
R <- cor(X)
kmo_akhir      <- psych::KMO(R)
bartlett_akhir <- psych::cortest.bartlett(R, n = nrow(X))
kelayakan_akhir <- tibble(
  Uji   = c("KMO keseluruhan", paste("MSA", variables_pca), "Bartlett Chi-square",
            "Bartlett df", "Bartlett p-value", "Determinan korelasi"),
  Nilai = c(kmo_akhir$MSA, kmo_akhir$MSAi, bartlett_akhir$chisq, bartlett_akhir$df,
            bartlett_akhir$p.value, det(R)))
print(kelayakan_akhir, n = Inf)
write_csv(kelayakan_akhir, "output/04_kelayakan_pca_akhir.csv")
if (kmo_akhir$MSA < 0.5) warning("KMO akhir < 0,50: PCA kurang layak.")

pca_result <- prcomp(X, center = FALSE, scale. = FALSE)
summary(pca_result)

eigenvalues <- pca_result$sdev^2
eigenvalue_table <- tibble(
  Komponen          = paste0("PC", seq_along(eigenvalues)),
  Eigenvalue        = eigenvalues,
  Proporsi_Varians  = eigenvalues / sum(eigenvalues),
  Varians_Kumulatif = cumsum(eigenvalues) / sum(eigenvalues),
  Kaiser_gt1        = eigenvalues > 1
)
print(eigenvalue_table)
write_csv(eigenvalue_table, "output/05_eigenvalue.csv")

p_scree <- fviz_eig(pca_result, addlabels = TRUE, choice = "eigenvalue",
                    barfill = "steelblue", barcolor = "black") +
  geom_hline(yintercept = 1, linetype = "dashed", color = "red") +
  labs(title = "Scree Plot PCA", x = "Komponen Utama", y = "Eigenvalue")
simpan_gambar(p_scree, "05a_scree_plot.png")

n_kaiser <- sum(eigenvalues > 1)
n_cum70  <- which(eigenvalue_table$Varians_Kumulatif >= 0.70)[1]
n_pc     <- max(2, n_cum70)
cat("PC menurut Kaiser:", n_kaiser, "| menurut kumulatif 70%:", n_cum70,
    "| dipakai:", n_pc, "\n")
selected_pcs <- paste0("PC", 1:n_pc)

eigenvector_table <- as.data.frame(pca_result$rotation[, 1:n_pc]) %>%
  rownames_to_column("Variabel")

loading_matrix <- pca_result$rotation %*% diag(pca_result$sdev)
colnames(loading_matrix) <- colnames(pca_result$rotation)
loading_table <- as.data.frame(loading_matrix[, 1:n_pc, drop = FALSE]) %>%
  rownames_to_column("Variabel")

contrib_table <- as.data.frame(get_pca_var(pca_result)$contrib[, 1:n_pc, drop = FALSE])
colnames(contrib_table) <- selected_pcs
contrib_table <- rownames_to_column(contrib_table, "Variabel")

print(eigenvector_table); print(loading_table); print(contrib_table)
write_csv(eigenvector_table, "output/05_eigenvector_koefisien.csv")
write_csv(loading_table,     "output/05_loading.csv")
write_csv(contrib_table,     "output/05_kontribusi_persen.csv")

for (j in 1:n_pc) {
  koef <- round(pca_result$rotation[, j], 3)
  cat(sprintf("PC%d = %s\n", j,
              paste(sprintf("(%s)Z_%s", koef, names(koef)), collapse = " + ")))
}

for (j in 1:min(n_pc, 3)) {
  simpan_gambar(fviz_contrib(pca_result, choice = "var", axes = j) +
                  labs(title = paste("Kontribusi Variabel terhadap PC", j)),
                sprintf("05b_kontribusi_PC%d.png", j))
}

p_var <- fviz_pca_var(pca_result, col.var = "contrib",
                      gradient.cols = c("blue", "yellow", "red"), repel = TRUE) +
  labs(title = "Lingkaran Korelasi Variabel (PC1–PC2)")
simpan_gambar(p_var, "05c_pca_variabel.png", 7, 7)

p_biplot <- fviz_pca_biplot(pca_result, repel = TRUE, labelsize = 3,
                            col.var = "red", col.ind = "steelblue") +
  labs(title = "Biplot PCA Provinsi Indonesia 2025")
simpan_gambar(p_biplot, "05d_biplot.png", 10, 8)

pca_matrix <- pca_result$x[, 1:n_pc, drop = FALSE]
pca_data <- bind_cols(df_model %>% select(Provinsi, Tahun),
                      as.data.frame(pca_matrix))
write_csv(pca_data, "output/05_skor_pca.csv")

evaluate_clustering <- function(data_matrix, cluster_vector) {
  cl  <- as.integer(cluster_vector)
  m   <- as.matrix(data_matrix); storage.mode(m) <- "double"
  sil <- silhouette(cl, dist(m))
  tibble(Silhouette        = mean(sil[, "sil_width"]),
         Davies_Bouldin    = davies_bouldin(m, cl),
         Calinski_Harabasz = fpc::calinhara(m, cl),
         Ukuran_Terkecil   = min(table(cl)))
}

hc_ward <- hclust(dist(pca_matrix, method = "euclidean"), method = "ward.D2")

k_range <- 2:8
k_table <- map_dfr(k_range, function(kk) {
  set.seed(SEED)
  km <- kmeans(pca_matrix, centers = kk, nstart = 100, iter.max = 100)
  hc <- cutree(hc_ward, k = kk)
  bind_rows(
    evaluate_clustering(pca_matrix, km$cluster) %>% mutate(Metode = "K-Means"),
    evaluate_clustering(pca_matrix, hc)         %>% mutate(Metode = "Hierarchical Ward")
  ) %>% mutate(k = kk, WSS_KMeans = km$tot.withinss)
}) %>% relocate(Metode, k)

print(k_table, n = Inf)
write_csv(k_table, "output/06_evaluasi_k_2_8.csv")

p_k <- k_table %>%
  pivot_longer(c(Silhouette, Davies_Bouldin, Calinski_Harabasz),
               names_to = "Metrik", values_to = "Nilai") %>%
  ggplot(aes(k, Nilai, color = Metode)) +
  geom_line() + geom_point() +
  facet_wrap(~ Metrik, scales = "free_y") +
  scale_x_continuous(breaks = k_range) +
  theme_minimal() +
  labs(title = "Evaluasi Jumlah Cluster k = 2–8",
       subtitle = "Silhouette & CH: makin tinggi makin baik; DBI: makin rendah makin baik")
simpan_gambar(p_k, "06a_evaluasi_k.png", 11, 4)

simpan_gambar(fviz_nbclust(pca_matrix, kmeans, method = "wss", k.max = 8, nstart = 50) +
                labs(title = "Elbow Method (K-Means)", x = "Jumlah klaster k", y = "Total WSS"), "06b_elbow.png")
simpan_gambar(fviz_nbclust(pca_matrix, kmeans, method = "silhouette", k.max = 8, nstart = 50) +
                labs(title = "Silhouette Method (K-Means)", x = "Jumlah klaster k", y = "Rata-rata silhouette"), "06c_silhouette_kmeans.png")
simpan_gambar(fviz_nbclust(pca_matrix, hcut, hc_method = "ward.D2",
                           method = "silhouette", k.max = 8) +
                labs(title = "Silhouette Method (Hierarchical Ward)", x = "Jumlah klaster k", y = "Rata-rata silhouette"), "06d_silhouette_hc.png")

set.seed(SEED)
gap_result <- clusGap(pca_matrix, FUN = kmeans, nstart = 50, K.max = 8, B = 100)
print(gap_result, method = "firstSEmax")
write_csv(as.data.frame(gap_result$Tab) %>% mutate(k = row_number(), .before = 1),
          "output/06_gap.csv")
simpan_gambar(fviz_gap_stat(gap_result) + labs(title = "Gap Statistic", x = "Jumlah klaster k", y = "Gap(k)"), "06e_gap.png")

k_vote <- k_table %>%
  filter(Ukuran_Terkecil >= 2) %>%
  group_by(Metode) %>%
  summarise(Sil = k[which.max(Silhouette)],
            DBI = k[which.min(Davies_Bouldin)],
            CH  = k[which.max(Calinski_Harabasz)], .groups = "drop")
print(k_vote)
write_csv(k_vote, "output/06_voting_k.csv")

votes <- unlist(k_vote[, c("Sil", "DBI", "CH")])
k <- if (!is.na(K_MANUAL)) K_MANUAL else min(as.integer(names(which(table(votes) == max(table(votes))))))
cat(">>> k yang digunakan:", k, "\n")

d_pca <- dist(pca_matrix, method = "euclidean")
linkage_table <- map_dfr(c("single", "complete", "average", "ward.D2"), function(m) {
  h <- hclust(d_pca, method = m)
  tibble(Linkage = m,
         Korelasi_Cophenetic = cor(d_pca, cophenetic(h)),
         Silhouette_k = mean(silhouette(cutree(h, k), d_pca)[, "sil_width"]),
         Ukuran_Terkecil = min(table(cutree(h, k))))
})
print(linkage_table)
write_csv(linkage_table, "output/07_perbandingan_linkage.csv")

set.seed(SEED)
kmeans_result <- kmeans(pca_matrix, centers = k, nstart = 100, iter.max = 100)
print(kmeans_result$size)
print(round(kmeans_result$centers, 3))

p_km <- fviz_cluster(kmeans_result, data = pca_matrix, geom = c("point", "text"),
                     labelsize = 8, ellipse.type = "convex", repel = TRUE,
                     palette = "jco", ggtheme = theme_minimal()) +
  labs(title = paste("Hasil K-Means (k =", k, ")"))
simpan_gambar(p_km, "08_kmeans.png", 10, 7)

hc_cluster <- cutree(hc_ward, k = k)
print(table(hc_cluster))

png("output/gambar/09a_dendrogram.png", width = 3600, height = 2000, res = 300)
plot(hc_ward, labels = df_model$Provinsi, cex = 0.6,
     main = "", xlab = "", sub = "", ylab = "Tinggi penggabungan")
rect.hclust(hc_ward, k = k, border = 2:(k + 1))
dev.off()

p_hc <- fviz_cluster(list(data = pca_matrix, cluster = hc_cluster),
                     geom = c("point", "text"), labelsize = 8,
                     ellipse.type = "convex", repel = TRUE,
                     palette = "jco", ggtheme = theme_minimal()) +
  labs(title = paste("Hasil Hierarchical Ward.D2 (k =", k, ")"))
simpan_gambar(p_hc, "09b_hierarchical.png", 10, 7)

evaluation_result <- bind_rows(
  evaluate_clustering(pca_matrix, kmeans_result$cluster) %>% mutate(Metode = "K-Means"),
  evaluate_clustering(pca_matrix, hc_cluster)            %>% mutate(Metode = "Hierarchical Ward")
) %>% relocate(Metode)

set.seed(SEED)
match_jaccard_to_partition <- function(target_cl, boot_ref_cl, boot_means) {
  target_ids <- sort(unique(target_cl))
  ref_ids    <- sort(unique(boot_ref_cl))
  stopifnot(length(target_ids) == length(ref_ids), length(ref_ids) == length(boot_means))
  sapply(target_ids, function(tid) {
    A <- target_cl == tid
    j_scores <- sapply(seq_along(ref_ids), function(ridx) {
      B <- boot_ref_cl == ref_ids[ridx]
      sum(A & B) / sum(A | B)
    })
    stopifnot(max(j_scores) == 1)  # The reference fit must reproduce this exact group.
    boot_means[which.max(j_scores)]
  })
}

boot_km <- fpc::clusterboot(pca_matrix, B = 200, bootmethod = "boot",
                            clustermethod = fpc::kmeansCBI,
                            krange = k, runs = 50, seed = SEED, count = FALSE)
boot_hc <- fpc::clusterboot(pca_matrix, B = 200, bootmethod = "boot",
                            clustermethod = fpc::hclustCBI,
                            method = "ward.D2", scaling = FALSE, k = k, seed = SEED, count = FALSE)
jac_km <- match_jaccard_to_partition(kmeans_result$cluster, boot_km$result$partition, boot_km$bootmean)
jac_hc <- match_jaccard_to_partition(hc_cluster, boot_hc$result$partition, boot_hc$bootmean)
stopifnot(length(jac_km) == k, length(jac_hc) == k, all(is.finite(c(jac_km, jac_hc))))


evaluation_result <- evaluation_result %>%
  mutate(Jaccard_Rata2 = c(mean(boot_km$bootmean), mean(boot_hc$bootmean)))
print(evaluation_result)
write_csv(evaluation_result, "output/10_perbandingan_evaluasi.csv")

stabilitas_table <- bind_rows(
  tibble(Metode = "K-Means", Cluster = seq_along(jac_km),
         Jaccard = jac_km),
  tibble(Metode = "Hierarchical Ward", Cluster = seq_along(jac_hc),
         Jaccard = jac_hc)
)
print(stabilitas_table)
write_csv(stabilitas_table, "output/10_stabilitas_per_cluster.csv")

tabulasi_silang <- table(KMeans = kmeans_result$cluster, Hierarchical = hc_cluster)
print(tabulasi_silang)
ari <- mclust::adjustedRandIndex(kmeans_result$cluster, hc_cluster)
cat("Adjusted Rand Index K-Means vs Hierarchical:", round(ari, 3), "\n")
write_csv(as.data.frame(tabulasi_silang), "output/10_tabulasi_silang.csv")

sil_km <- silhouette(kmeans_result$cluster, d_pca)
sil_hc <- silhouette(hc_cluster, d_pca)
simpan_gambar(fviz_silhouette(sil_km, print.summary = FALSE) +
                labs(title = "Silhouette Plot K-Means"), "10a_silhouette_kmeans.png")
simpan_gambar(fviz_silhouette(sil_hc, print.summary = FALSE) +
                labs(title = "Silhouette Plot Hierarchical Ward"), "10b_silhouette_hc.png")

sil_negatif <- bind_rows(
  tibble(Metode = "K-Means", Provinsi = df_model$Provinsi, sil = sil_km[, "sil_width"]),
  tibble(Metode = "Hierarchical Ward", Provinsi = df_model$Provinsi, sil = sil_hc[, "sil_width"])
) %>% filter(sil < 0)
print(sil_negatif)

best_method <- evaluation_result %>%
  mutate(skor = (Silhouette == max(Silhouette)) +
                (Davies_Bouldin == min(Davies_Bouldin)) +
                (Calinski_Harabasz == max(Calinski_Harabasz)) +
                (Jaccard_Rata2 == max(Jaccard_Rata2)),
         semua_stabil = c(all(boot_km$bootmean >= 0.75), all(boot_hc$bootmean >= 0.75)),
         n_sil_negatif = c(sum(sil_km[, "sil_width"] < 0), sum(sil_hc[, "sil_width"] < 0))) %>%
  arrange(desc(skor), desc(semua_stabil), n_sil_negatif) %>%
  slice(1) %>% pull(Metode)
cat(">>> Metode dengan kinerja internal terbaik:", best_method, "\n")

var_skor <- c("Kejadian_Banjir", "Rumah_Rusak_Akibat_Banjir", "Korban_Terdampak_Banjir")
z_skor <- rowMeans(X[, var_skor])

label_set <- function(k) {
  switch(as.character(k),
         "2" = c("Rendah", "Tinggi"),
         "3" = c("Rendah", "Sedang", "Tinggi"),
         "4" = c("Rendah", "Sedang", "Tinggi", "Sangat Tinggi"),
         "5" = c("Sangat Rendah", "Rendah", "Sedang", "Tinggi", "Sangat Tinggi"),
         paste("Tingkat", 1:k))
}

beri_label <- function(cluster) {
  urutan <- tibble(Cluster = cluster, z = z_skor) %>%
    group_by(Cluster) %>% summarise(z = mean(z), .groups = "drop") %>%
    arrange(z) %>% mutate(Tingkat = label_set(k))
  factor(urutan$Tingkat[match(cluster, urutan$Cluster)], levels = label_set(k))
}

hasil <- df_complete %>%
  select(Provinsi, Tahun, all_of(variables)) %>%
  bind_cols(as.data.frame(pca_matrix)) %>%
  mutate(Skor_Kerawanan_z       = z_skor,
         Cluster_KMeans         = kmeans_result$cluster,
         Cluster_Hierarchical   = hc_cluster,
         Kerawanan_KMeans       = beri_label(kmeans_result$cluster),
         Kerawanan_Hierarchical = beri_label(hc_cluster))

profil_cluster <- function(kolom) {
  hasil %>%
    group_by(Tingkat = .data[[kolom]]) %>%
    summarise(Jumlah_Provinsi = n(),
              across(all_of(variables),
                     list(Mean = mean, Median = median), .names = "{.col}_{.fn}"),
              Anggota = paste(Provinsi, collapse = ", "),
              .groups = "drop")
}

profil_km <- profil_cluster("Kerawanan_KMeans")
profil_hc <- profil_cluster("Kerawanan_Hierarchical")
print(profil_km, width = Inf); print(profil_hc, width = Inf)
write_csv(profil_km, "output/11_profil_kmeans.csv")
write_csv(profil_hc, "output/11_profil_hierarchical.csv")

heat_data <- bind_rows(
  as.data.frame(X) %>% mutate(Tingkat = hasil$Kerawanan_KMeans, Metode = "K-Means"),
  as.data.frame(X) %>% mutate(Tingkat = hasil$Kerawanan_Hierarchical, Metode = "Hierarchical Ward")
) %>%
  pivot_longer(all_of(variables_pca), names_to = "Variabel", values_to = "z") %>%
  group_by(Metode, Tingkat, Variabel) %>% summarise(z = mean(z), .groups = "drop") %>%
  mutate(Variabel = factor(label_var[Variabel], levels = label_var[variables_pca]))

p_heat <- ggplot(heat_data, aes(Variabel, Tingkat, fill = z)) +
  geom_tile(color = "white") +
  geom_text(aes(label = round(z, 2)), size = 3) +
  scale_fill_gradient2(low = "#2166ac", mid = "white", high = "#b2182b") +
  facet_wrap(~ Metode) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 30, hjust = 1)) +
  labs(title = "Profil Cluster (rata-rata z-score)", x = NULL, y = NULL, fill = "z")
simpan_gambar(p_heat, "11_heatmap_profil.png", 12, 5)

anggota <- hasil %>%
  select(Provinsi, Kerawanan_KMeans, Kerawanan_Hierarchical, Skor_Kerawanan_z) %>%
  mutate(Sama = as.character(Kerawanan_KMeans) == as.character(Kerawanan_Hierarchical)) %>%
  arrange(desc(Skor_Kerawanan_z))
print(as_tibble(anggota), n = Inf)
write_csv(anggota, "output/11_anggota_cluster_kedua_metode.csv")

provinsi_map <- st_read(file_peta, quiet = TRUE) %>%
  mutate(Provinsi = recode(PROVINSI, "Daerah Istimewa Yogyakarta" = "DI Yogyakarta")) %>%
  left_join(hasil %>% select(Provinsi, Kerawanan_KMeans, Kerawanan_Hierarchical), by = "Provinsi")
stopifnot(nrow(provinsi_map) == 38, !anyNA(provinsi_map$Kerawanan_KMeans))

peta_klaster <- function(kolom, judul, berkas) {
  peta <- provinsi_map %>% mutate(Tingkat = .data[[kolom]])
  jumlah <- table(peta$Tingkat)
  p <- ggplot(peta) +
    geom_sf(aes(fill = Tingkat), color = "white", linewidth = 0.2) +
    scale_fill_manual(values = c(Tinggi = "#B4530F", Rendah = "#6C8FB3"),
                      breaks = c("Tinggi", "Rendah"),
                      labels = c(sprintf("Tinggi (%d provinsi)", jumlah[["Tinggi"]]),
                                 sprintf("Rendah (%d provinsi)", jumlah[["Rendah"]]))) +
    coord_sf(xlim = c(94.5, 141.5), ylim = c(-11.5, 6.5), expand = FALSE) +
    scale_x_continuous(labels = function(x) paste0(x, "\u00B0BT")) +
    scale_y_continuous(labels = function(y) ifelse(y < 0, paste0(-y, "\u00B0LS"),
                                            ifelse(y > 0, paste0(y, "\u00B0LU"), "0\u00B0"))) +
    theme_bw() +
    theme(legend.position = "bottom") +
    labs(title = judul, x = "Bujur", y = "Lintang", fill = NULL)
  ggsave(file.path("maps", berkas), p, width = 11, height = 5.4, dpi = 200, bg = "white")
  print(p)
}

peta_klaster("Kerawanan_KMeans", "Klaster K-Means (k = 2), 38 provinsi tahun 2025", "peta_kmeans_k2.png")
peta_klaster("Kerawanan_Hierarchical", "Klaster Hierarchical Ward.D2 (k = 2), 38 provinsi tahun 2025", "peta_ward_k2.png")

urut_klaster <- function(cl) as.integer(rank(tapply(z_skor, cl, mean))[as.character(cl)])
klaster_k <- lapply(k_range, function(kk) {
  set.seed(SEED)
  km <- kmeans(pca_matrix, centers = kk, nstart = 100, iter.max = 100)$cluster
  hc <- cutree(hc_ward, k = kk)
  list(k = kk,
       kmeans = urut_klaster(km), ward = urut_klaster(hc),
       sil_kmeans = round(silhouette(km, d_pca)[, "sil_width"], 4),
       sil_ward = round(silhouette(hc, d_pca)[, "sil_width"], 4))
})
stopifnot(identical(klaster_k[[1]]$kmeans, as.integer(hasil$Kerawanan_KMeans)),
          identical(klaster_k[[1]]$ward, as.integer(hasil$Kerawanan_Hierarchical)))

kode_prov <- st_drop_geometry(provinsi_map) %>% select(Provinsi, KODE_PROV)
dashboard <- list(
  provinces = hasil %>%
    left_join(kode_prov, by = "Provinsi") %>%
    transmute(name = Provinsi, code = KODE_PROV,
              rain = Curah_Hujan_Rata2_mm, density = Kepadatan_Penduduk_jiwa_km2,
              area = Luas_Wilayah_km2, events = Kejadian_Banjir,
              houses = Rumah_Rusak_Akibat_Banjir, affected = Korban_Terdampak_Banjir,
              pc1 = round(PC1, 4), pc2 = round(PC2, 4), s = round(Skor_Kerawanan_z, 4)),
  z = round(as.data.frame(X), 4),
  clusters = klaster_k,
  evaluation = k_table %>% mutate(across(where(is.numeric), ~ round(.x, 4))),
  eigen = eigenvalue_table %>% mutate(across(where(is.numeric), ~ round(.x, 4))),
  loadings = loading_table %>% mutate(across(where(is.numeric), ~ round(.x, 4))),
  comparison = evaluation_result %>% mutate(across(where(is.numeric), ~ round(.x, 4))),
  stability = stabilitas_table %>%
    mutate(Jaccard = round(Jaccard, 4),
           Level = ifelse(Metode == "K-Means",
                          urut_klaster(kmeans_result$cluster)[match(Cluster, kmeans_result$cluster)],
                          urut_klaster(hc_cluster)[match(Cluster, hc_cluster)])),
  kmo = list(before = round(kmo_result$MSA, 3), after = round(kmo_akhir$MSA, 3),
             msa_area = round(kmo_result$MSAi[["Luas_Wilayah_km2"]], 3)),
  ari = round(ari, 4)
)
write_json(dashboard, "data/dashboard_2025.json", auto_unbox = TRUE, digits = NA)

write_csv(hasil, "output/hasil_akhir_clustering_banjir_2025.csv")

saveRDS(list(
  data_asli      = df_complete,
  data_model     = df_model,
  variabel_log   = var_log,
  variabel_pca   = variables_pca,
  variabel_buang = variabel_dibuang,
  pca            = pca_result,
  n_pc           = n_pc,
  k              = k,
  evaluasi_k     = k_table,
  kmeans         = kmeans_result,
  hierarchical   = hc_ward,
  evaluasi       = evaluation_result,
  ari            = ari,
  hasil          = hasil
), "output/hasil_analisis_banjir_2025.rds")

writeLines(capture.output(sessionInfo()), "output/sessionInfo.txt")
cat("Selesai. Tabel ada di output/, gambar di output/gambar/ dan maps/\n")
