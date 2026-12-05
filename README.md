# Michael Jordan Regular Season vs. Playoffs Analysis (STAT 107)

## Repository Structure
- `00_requirements.R`: Loads required packages (`dplyr`, `tidyr`, `ggplot2`, `broom`).
- `functions/01_funct_DataCleaning_jordan.R`: Cleans raw season data, derives per-minute scoring and era indicators, and builds matched playoff-season pairs.
- `functions/02_funct_Analysis_jordan.R`: Runs Welch two-sample t-test, paired t-test, Wilcoxon rank-sum test, normality checks, and linear regression models (`M1` and `M2`) with residual diagnostics.
- `functions/03_funct_Plots_jordan.R`: Creates `ggplot2` visualizations comparing regular-season vs. playoff PPG, paired season trajectories, and model residual diagnostics.
- `scripts/11_DataCleaning_jordan.Rmd`: Loads raw Jordan data, cleans variables, and saves `12_DataSaving_jordan.RData`.
- `scripts/21_DataProcessing_jordan.Rmd`: Loads cleaned data, runs hypothesis tests and regression models, and saves `22_DataSaving_jordan.RData`.
- `scripts/31_DataVisualization_jordan.Rmd`: Loads processed results and renders exploratory and diagnostic plots.
- `data/raw/jordan_reg_playoffs_raw.csv`: Michael Jordan season-level regular-season and playoff statistics.

## Data Sources
- Basketball-Reference: https://www.basketball-reference.com/players/j/jordami01.html
- Basketball-Reference Playoffs Game Log: https://www.basketball-reference.com/players/j/jordami01/gamelog-playoffs/
- StatMuse Regular Season by Season: https://www.statmuse.com/nba/ask/michael-jordan-regular-season-record-by-season
- StatMuse Career Playoff Stats by Year: https://www.statmuse.com/nba/ask/michael-jordan-career-playoff-stats-by-year

## How to Reproduce
1. Open the project in RStudio / Posit Cloud and restart R (`Session -> Restart R`).
2. Knit `scripts/11_DataCleaning_jordan.Rmd`.
3. Knit `scripts/21_DataProcessing_jordan.Rmd`.
4. Knit `scripts/31_DataVisualization_jordan.Rmd`.