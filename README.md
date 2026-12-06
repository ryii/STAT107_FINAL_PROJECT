# STAT107 Playoff Performance

This project compares Michael Jordan, Kobe Bryant and LeBron James with their
own regular-season production from the same NBA seasons. Scoring per game is
the primary outcome. Rebounds, assists, minutes, points per 36 minutes and
true shooting percentage add context. The report uses Q–Q plots and a
leave-one-season-out comparison to show how sensitive the mean is. Jordan and Bryant are retired. The last playoff seasons included
are 1997–98 for Jordan and 2011–12 for Bryant. James was active in 2026–27,
and his data end with the 2025–26 postseason, his latest completed season
at the time of analysis.

## Team contributions

The Jordan analysis supplied the true shooting comparison and highlighted
the need to examine the distribution of paired changes. The LeBron analysis
supplied an independent matched PPG snapshot and a Q–Q diagnostic. The Kobe
analysis provided same perfomance stats as well. We verified both contributed 
datasets, extended the efficiency comparison and diagnostics to all three 
players, and use a single paired testing procedure throughout. Season totals 
determine PPG at full precision for the report.

## Reproduce the analysis

Download and extract the ZIP [here](<./Playoff_Performance .zip>). Make sure it is the zip file and not the regular git folder.
Open R or RStudio in the `Playoff_Performance` folder.
Run `source("11_DataCleaning.R")` to recreate all processed CSVs with base R.
Run `source("00_requirements.R")` and then `source("render_all.R")` to rebuild
the reports. Report rendering needs Pandoc and PDF rendering needs LaTeX.
RStudio usually includes Pandoc. If LaTeX is missing, TinyTeX can be installed
using `install.packages("tinytex")` followed by `tinytex::install_tinytex()`.
The saved inputs let you rerun the analysis without fetching live NBA data.

The scoring p-values are one-sided and Holm-adjusted across the three players.
Confidence intervals in the report are two-sided, individual 95% intervals.
All changes are playoffs minus regular season. Season pairs receive equal weight.

## Files

| File | Contents |
|---|---|
| FinalReport.Rmd and FinalReport.pdf | Analysis, tests, results and conclusion |
| 11_DataCleaning.Rmd and its HTML output | Matching rules, data checks and exclusions |
| 31_DataVisualization.Rmd and its HTML output | Season-level scoring chart, descriptive summaries and Q–Q plots |
| functions.R and 11_DataCleaning.R | Base R functions and data-processing script |
| 00_requirements.R and render_all.R | Package installation and report rendering |
| [SOURCES.md](SOURCES.md) and data/raw/ | Direct retrieval links, contributed references, input totals and true shooting percentages |
| data/contributed/ | Original Jordan and LeBron data snapshots supplied by the team |
| data/processed/contribution_checks.csv | Cross-check of contributed games, PPG and true shooting against the main data |
| data/processed/scoring_robustness.csv | Median PPG change, leave-one-out ranges and matched true shooting summaries |
| data/processed/season_pairs.csv | One row per player-season with regular-season and playoff values |
| data/processed/regular_only_seasons.csv | Regular seasons with no corresponding playoff appearance |
| data/processed/player_summary.csv | Mean changes, scoring tests and confidence intervals |
