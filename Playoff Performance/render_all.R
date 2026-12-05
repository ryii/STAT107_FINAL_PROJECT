# Run from the extracted project directory after installing the requirements.
source("11_DataCleaning.R")
rmarkdown::render("11_DataCleaning.Rmd", quiet = TRUE)
rmarkdown::render("31_DataVisualization.Rmd", quiet = TRUE)
rmarkdown::render("FinalReport.Rmd", quiet = TRUE)
