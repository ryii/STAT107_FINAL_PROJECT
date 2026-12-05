# functions/02_funct_Analysis_jordan.R
# Functions for hypothesis testing, linear modeling, and diagnostic checks on Jordan data.

run_jordan_playoff_tests <- function(cleaned_df, paired_df) {
  summary_tbl <- cleaned_df %>%
    dplyr::group_by(season_type) %>%
    dplyr::summarise(
      n_seasons = dplyr::n(),
      total_games = sum(gp),
      mean_ppg = mean(ppg),
      sd_ppg = stats::sd(ppg),
      median_ppg = stats::median(ppg),
      iqr_ppg = stats::IQR(ppg),
      mean_mpg = mean(mpg),
      mean_pts_per_min = mean(pts_per_min),
      mean_ts_pct = mean(ts_pct),
      .groups = "drop"
    )
  
  welch_t <- stats::t.test(ppg ~ season_type, data = cleaned_df, var.equal = FALSE)
  wilcox_test <- stats::wilcox.test(ppg ~ season_type, data = cleaned_df, exact = FALSE)
  paired_t <- stats::t.test(paired_df$po_ppg, paired_df$reg_ppg, paired = TRUE)
  
  shapiro_reg <- stats::shapiro.test(cleaned_df$ppg[cleaned_df$season_type == "Regular Season"])
  shapiro_po <- stats::shapiro.test(cleaned_df$ppg[cleaned_df$season_type == "Playoffs"])
  shapiro_diff <- stats::shapiro.test(paired_df$diff_ppg)
  
  list(
    summary_table = summary_tbl,
    welch_t_test = broom::tidy(welch_t),
    paired_t_test = broom::tidy(paired_t),
    wilcox_test = broom::tidy(wilcox_test),
    normality_checks = data.frame(
      group = c("Regular Season PPG", "Playoffs PPG", "Paired Diff (PO - REG)"),
      w_stat = c(shapiro_reg$statistic, shapiro_po$statistic, shapiro_diff$statistic),
      p_value = c(shapiro_reg$p.value, shapiro_po$p.value, shapiro_diff$p.value),
      row.names = NULL
    )
  )
}

fit_jordan_scoring_models <- function(cleaned_df) {
  m1_simple <- stats::lm(ppg ~ season_type, data = cleaned_df)
  m2_adjusted <- stats::lm(ppg ~ season_type + mpg + start_year, data = cleaned_df)
  
  list(
    m1_simple = m1_simple,
    m2_adjusted = m2_adjusted,
    m1_tidy = broom::tidy(m1_simple),
    m2_tidy = broom::tidy(m2_adjusted),
    model_comparison = dplyr::bind_rows(
      broom::glance(m1_simple) %>% dplyr::mutate(model = "M1: PPG ~ season_type"),
      broom::glance(m2_adjusted) %>% dplyr::mutate(model = "M2: PPG ~ season_type + mpg + start_year")
    ) %>%
      dplyr::select(model, r.squared, adj.r.squared, sigma, statistic, p.value, df.residual),
    residual_shapiro = broom::tidy(stats::shapiro.test(stats::residuals(m2_adjusted)))
  )
}
