
library(tidyverse)

work_dir <- "/data/users/vmungai/genome_annotation_course_2026"

# Read AED cumulative distribution
AED_txt <- paste0(work_dir, "output/AED_values/assembly.all.maker.renamed.gff.AED.txt")

# output directory 
out_dir <- paste0(work_dir, "/plots") 

# plot name 
plot_filename <- paste0(out_dir, "AED_cumulative_distribution.pdf")

aed_data <- read_tsv(
  AED_txt,
  skip = 1,
  col_names = c("AED", "CDF"),
  show_col_types = FALSE
)

# Plot cumulative distribution
p <- ggplot(aed_data, aes(x = AED, y = CDF)) +
  geom_line(linewidth = 1) +
  scale_x_continuous(
    breaks = seq(0, 1, 0.1)
  ) +
  scale_y_continuous(
    breaks = seq(0, 1, 0.1),
    labels = scales::percent
  ) +
  labs(
    title = "Cumulative distribution of AED values",
    x = "Annotation Edit Distance (AED)",
    y = "Cumulative percentage of gene models"
  ) +
  theme_minimal()

ggsave(
  plot_filename,
  plot = p,
  width = 7,
  height = 5
)
