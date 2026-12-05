# functions/03_funct_Plots_jordan.R
# Functions for exploratory and diagnostic ggplot2 visualizations for Jordan's data.

plot_jordan_ppg_comparison <- function(cleaned_df) {
  ggplot2::ggplot(cleaned_df, ggplot2::aes(x = season_type, y = ppg, fill = season_type)) +
    ggplot2::geom_boxplot(alpha = 0.65, outlier.shape = NA, width = 0.5) +
    ggplot2::geom_jitter(width = 0.12, size = 2.4, alpha = 0.85, color = "#1F2937") +
    ggplot2::scale_fill_manual(values = c("Regular Season" = "#2563EB", "Playoffs" = "#DC2626")) +
    ggplot2::labs(
      title = "Michael Jordan Scoring by Season Type (Season Averages)",
      subtitle = "Comparison across regular-season and playoff appearances",
      x = "Season Type",
      y = "Points Per Game (PPG)"
    ) +
    ggplot2::theme_minimal(base_size = 12) +
    ggplot2::theme(legend.position = "none")
}

plot_jordan_paired_trajectory <- function(paired_df) {
  long_paired <- paired_df %>%
    dplyr::select(season, start_year, reg_ppg, po_ppg) %>%
    tidyr::pivot_longer(
      cols = c(reg_ppg, po_ppg),
      names_to = "metric",
      values_to = "ppg"
    ) %>%
    dplyr::mutate(
      Season_Type = factor(
        ifelse(metric == "po_ppg", "Playoffs", "Regular Season"),
        levels = c("Regular Season", "Playoffs")
      )
    )
  
  ggplot2::ggplot(long_paired, ggplot2::aes(x = start_year, y = ppg, color = Season_Type)) +
    ggplot2::geom_line(linewidth = 0.9, alpha = 0.85) +
    ggplot2::geom_point(size = 2.5) +
    ggplot2::scale_color_manual(values = c("Regular Season" = "#2563EB", "Playoffs" = "#DC2626")) +
    ggplot2::labs(
      title = "Michael Jordan Regular Season vs. Playoff PPG Over Time",
      subtitle = "Matched playoff seasons (1984-85 through 1997-98)",
      x = "Season Start Year",
      y = "Points Per Game (PPG)",
      color = "Season Type"
    ) +
    ggplot2::theme_minimal(base_size = 12)
}

plot_jordan_model_diagnostics <- function(model_obj) {
  diag_df <- data.frame(
    fitted = stats::fitted(model_obj),
    resid = stats::residuals(model_obj)
  )
  
  ggplot2::ggplot(diag_df, ggplot2::aes(x = fitted, y = resid)) +
    ggplot2::geom_hline(yintercept = 0, linetype = "dashed", color = "#6B7280") +
    ggplot2::geom_point(size = 2.5, color = "#111827", alpha = 0.85) +
    ggplot2::labs(
      title = "Residuals vs. Fitted Values (Adjusted Scoring Model)",
      subtitle = "Diagnostic check for linearity and constant variance",
      x = "Fitted PPG",
      y = "Residuals"
    ) +
    ggplot2::theme_minimal(base_size = 12)
}
