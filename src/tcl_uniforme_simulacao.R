output_dir <- file.path("outputs")
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

set.seed(123)
sample_sizes <- c(1, 2, 10, 25, 100)
replications <- 100

# Calcula 100 medias amostrais para cada tamanho de amostra analisado.
all_means <- lapply(sample_sizes, function(sample_size) {
  replicate(replications, mean(runif(sample_size, min = 0, max = 1)))
})
names(all_means) <- paste0("n_", sample_sizes)

# Resume o comportamento empirico das medias em cada configuracao.
summary_table <- do.call(
  rbind,
  lapply(seq_along(sample_sizes), function(index) {
    values <- all_means[[index]]
    data.frame(
      sample_size = sample_sizes[[index]],
      replications = replications,
      empirical_mean = mean(values),
      empirical_sd = sd(values),
      theoretical_mean = 0.5
    )
  })
)

write.csv(summary_table, file.path(output_dir, "sample_means_summary.csv"), row.names = FALSE)

# Salva um histograma por tamanho de amostra para comparar a concentracao das medias.
for (index in seq_along(sample_sizes)) {
  values <- all_means[[index]]
  filename <- file.path(output_dir, paste0("hist_n_", sample_sizes[[index]], ".png"))

  png(filename = filename, width = 900, height = 600)
  hist(values,
       breaks = 12,
       col = "gray80",
       border = "white",
       main = paste("Distribuicao das medias amostrais - n =", sample_sizes[[index]]),
       xlab = "Media amostral")
  abline(v = 0.5, col = "firebrick", lwd = 2)
  dev.off()
}

message("Arquivos gerados em: ", normalizePath(output_dir, winslash = "/"))
