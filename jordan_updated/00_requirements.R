# 00_requirements.R
# Loads required R packages for Michael Jordan Regular Season vs. Playoffs analysis.

required_packages <- c("dplyr", "tidyr", "ggplot2", "broom")

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cloud.r-project.org")
  }
  library(pkg, character.only = TRUE)
}
