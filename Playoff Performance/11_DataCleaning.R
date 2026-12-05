source("functions.R")
raw <- read.csv("data/raw/statmuse_seasons.csv", stringsAsFactors = FALSE)
clean <- prepare_pairs(raw)
summary <- summarize_players(clean$pairs)
dir.create("data/processed", showWarnings = FALSE, recursive = TRUE)
write.csv(clean$pairs, "data/processed/season_pairs.csv", row.names = FALSE)
write.csv(clean$excluded, "data/processed/regular_only_seasons.csv", row.names = FALSE)
write.csv(summary, "data/processed/player_summary.csv", row.names = FALSE)
true_shooting <- read.csv("data/raw/statmuse_true_shooting.csv")
robustness <- summarize_scoring_robustness(clean$pairs, true_shooting)
checks <- check_contributed_data(
  raw, clean$pairs, true_shooting,
  read.csv("data/contributed/jordan_reg_playoffs_raw.csv"),
  read.csv("data/contributed/lebron.csv")
)
write.csv(robustness, "data/processed/scoring_robustness.csv", row.names = FALSE)
write.csv(checks, "data/processed/contribution_checks.csv", row.names = FALSE)
