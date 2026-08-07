# Gerekli paketi yükle 
suppressPackageStartupMessages(library(ggplot2))

args <- commandArgs(trailingOnly = TRUE)
target_dir <- args[1]
mutant_name <- args[2]

# Çalışma dizinini mutantın klasörüne ayarla
setwd(target_dir)

# ---------------------------------------------------------
# 1. RMSD GRAFİĞİ (25 ns) - steelblue3
# ---------------------------------------------------------
rmsd_file <- paste0(mutant_name, "_rmsd_25ns.dat")
if(file.exists(rmsd_file)) {
  rmsd_data <- read.table(rmsd_file, header = TRUE)
  
  p_rmsd <- ggplot(rmsd_data, aes(x = Frame, y = RMSD)) +
    geom_point(size = 0.7, alpha = 0.75, color = "steelblue3") +
    geom_line(linewidth = 0.65, alpha = 0.75, color = "steelblue3") +
    theme_minimal() +
    labs(title = paste("RMSD -", mutant_name), x = "Frame", y = "RMSD (Å)") +
    theme(
      plot.title = element_text(hjust = 0.5, face = "bold", size = 12),
      axis.title = element_text(face = "bold", size = 12),
      axis.ticks = element_line(),
      axis.text = element_text(size = 9),
      panel.border = element_rect(colour = "gray60", fill = NA, linewidth = 0.5)
    )
  
  ggsave(paste0(mutant_name, "_rmsd_25ns.png"), plot = p_rmsd, width = 8, height = 5, dpi = 300)
  ggsave(paste0(mutant_name, "_rmsd_25ns.tiff"), plot = p_rmsd, width = 8, height = 5, dpi = 300, compression = "lzw")
} else {
  cat(paste("HATA:", rmsd_file, "bulunamadi.\n"))
}

# ---------------------------------------------------------
# 2. RMSF GRAFİĞİ - orangered3
# ---------------------------------------------------------
rmsf_file <- paste0(mutant_name, "_rmsf.dat")
if(file.exists(rmsf_file)) {
  rmsf_data <- read.table(rmsf_file, header = TRUE)
  
  p_rmsf <- ggplot(rmsf_data, aes(x = Residue, y = RMSF)) +
    geom_point(size = 0.7, alpha = 0.75, color = "orangered3") +
    geom_line(linewidth = 0.65, alpha = 0.75, color = "orangered3") +
    theme_minimal() +
    labs(title = paste("RMSF -", mutant_name), x = "Residue Number", y = "RMSF (Å)") +
    theme(
      plot.title = element_text(hjust = 0.5, face = "bold", size = 12),
      axis.title = element_text(face = "bold", size = 12),
      axis.ticks = element_line(),
      axis.text = element_text(size = 9),
      panel.border = element_rect(colour = "gray60", fill = NA, linewidth = 0.5)
    )
  
  ggsave(paste0(mutant_name, "_rmsf.png"), plot = p_rmsf, width = 8, height = 5, dpi = 300)
  ggsave(paste0(mutant_name, "_rmsf.tiff"), plot = p_rmsf, width = 8, height = 5, dpi = 300, compression = "lzw")
} else {
  cat(paste("HATA:", rmsf_file, "bulunamadi.\n"))
}

# ---------------------------------------------------------
# 3. RADIUS OF GYRATION (Rg) GRAFİĞİ (25 ns) - royalblue2
# ---------------------------------------------------------
rg_file <- paste0(mutant_name, "_rg_25ns.dat")
if(file.exists(rg_file)) {
  rg_data <- read.table(rg_file, header = TRUE)
  
  p_rg <- ggplot(rg_data, aes(x = Frame, y = Rg)) +
    geom_point(size = 0.7, alpha = 0.75, color = "royalblue2") +
    geom_line(linewidth = 0.65, alpha = 0.75, color = "royalblue2") +
    theme_minimal() +
    labs(title = paste("Radius of Gyration -", mutant_name), x = "Frame", y = "Rg (Å)") +
    theme(
      plot.title = element_text(hjust = 0.5, face = "bold", size = 12),
      axis.title = element_text(face = "bold", size = 12),
      axis.ticks = element_line(),
      axis.text = element_text(size = 9),
      panel.border = element_rect(colour = "gray60", fill = NA, linewidth = 0.5)
    )
  
  ggsave(paste0(mutant_name, "_rg_25ns.png"), plot = p_rg, width = 8, height = 5, dpi = 300)
  ggsave(paste0(mutant_name, "_rg_25ns.tiff"), plot = p_rg, width = 8, height = 5, dpi = 300, compression = "lzw")
} else {
  cat(paste("HATA:", rg_file, "bulunamadi.\n"))
}
