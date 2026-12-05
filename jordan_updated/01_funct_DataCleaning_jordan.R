# functions/01_funct_DataCleaning_jordan.R
# Functions for cleaning and enriching Michael Jordan's regular-season and playoff data.

clean_jordan_data <- function(df) {
  df %>%
    dplyr::mutate(
      season = as.character(trimws(season)),
      season_type = factor(
        trimws(season_type),
        levels = c("Regular Season", "Playoffs")
      ),
      team = as.character(trimws(team)),
      start_year = as.integer(substr(season, 1, 4)),
      gp = as.numeric(gp),
      mpg = as.numeric(mpg),
      ppg = as.numeric(ppg),
      rpg = as.numeric(rpg),
      apg = as.numeric(apg),
      fg_pct = as.numeric(fg_pct),
      ts_pct = as.numeric(ts_pct)
    ) %>%
    dplyr::filter(
      !is.na(season_type),
      !is.na(ppg),
      !is.na(mpg),
      gp > 0,
      mpg > 0
    ) %>%
    dplyr::mutate(
      pts_per_min = ppg / mpg,
      era_group = factor(
        ifelse(start_year <= 1998, "Bulls Era (1984-1998)", "Wizards Era (2001-2003)"),
        levels = c("Bulls Era (1984-1998)", "Wizards Era (2001-2003)")
      ),
      is_playoffs = ifelse(season_type == "Playoffs", 1L, 0L)
    ) %>%
    dplyr::arrange(season_type, start_year)
}

build_paired_jordan_seasons <- function(cleaned_df) {
  reg_df <- cleaned_df %>%
    dplyr::filter(season_type == "Regular Season") %>%
    dplyr::select(season, start_year, team, reg_gp = gp, reg_mpg = mpg, reg_ppg = ppg, reg_ts = ts_pct)
  
  po_df <- cleaned_df %>%
    dplyr::filter(season_type == "Playoffs") %>%
    dplyr::select(season, po_gp = gp, po_mpg = mpg, po_ppg = ppg, po_ts = ts_pct)
  
  dplyr::inner_join(reg_df, po_df, by = "season") %>%
    dplyr::mutate(
      diff_ppg = po_ppg - reg_ppg,
      diff_mpg = po_mpg - reg_mpg,
      diff_ts = po_ts - reg_ts
    )
}
