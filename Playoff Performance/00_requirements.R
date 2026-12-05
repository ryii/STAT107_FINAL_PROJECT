# Run once if the R Markdown reporting packages are missing.
required <- c("knitr", "rmarkdown")
missing_packages <- required[!vapply(required, requireNamespace, logical(1),
                                      quietly = TRUE)]
if (length(missing_packages)) {
  install.packages(missing_packages, repos = "https://cloud.r-project.org")
}
