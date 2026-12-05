prepare_pairs <- function(input, last_season_start = 2025L) {
  required <- c("player", "season", "phase", "team", "games", "minutes",
                "points", "rebounds", "assists")
  stopifnot(all(required %in% names(input)), !anyNA(input[required]))
  input$player <- trimws(input$player)
  input$season <- trimws(input$season)
  input$phase <- trimws(input$phase)
  stopifnot(all(grepl("^[0-9]{4}-[0-9]{2}$", input$season)),
            all(input$phase %in% c("Regular season", "Playoffs")),
            !anyDuplicated(input[c("player", "season", "phase")]),
            all(input$games > 0), all(input$minutes > 0),
            all(input$points >= 0), all(input$rebounds >= 0),
            all(input$assists >= 0))

  input <- input[as.integer(substr(input$season, 1, 4)) <= last_season_start, ]
  input$ppg <- input$points / input$games
  input$rpg <- input$rebounds / input$games
  input$apg <- input$assists / input$games
  input$mpg <- input$minutes / input$games
  input$pts36 <- 36 * input$points / input$minutes

  regular <- input[input$phase == "Regular season", setdiff(names(input), "phase")]
  playoffs <- input[input$phase == "Playoffs", setdiff(names(input), "phase")]
  key <- c("player", "season")
  pairs <- merge(regular, playoffs, by = key, suffixes = c("_regular", "_playoffs"))
  excluded <- regular[key]
  playoff_keys <- paste(playoffs$player, playoffs$season)
  excluded <- excluded[!paste(excluded$player, excluded$season) %in% playoff_keys, ]
  stopifnot(nrow(pairs) == nrow(playoffs))

  for (metric in c("ppg", "rpg", "apg", "mpg", "pts36")) {
    pairs[[paste0("delta_", metric)]] <- pairs[[paste0(metric, "_playoffs")]] -
      pairs[[paste0(metric, "_regular")]]
  }
  list(pairs = pairs, excluded = excluded)
}

summarize_players <- function(pairs) {
  players <- c("Michael Jordan", "Kobe Bryant", "LeBron James")
  summaries <- lapply(players, function(player) {
    rows <- pairs[pairs$player == player, ]
    # Testing the paired differences is equivalent to a paired t-test.
    test <- t.test(rows$delta_ppg, alternative = "greater")
    interval <- t.test(rows$delta_ppg, conf.level = 0.95)$conf.int
    data.frame(
      player = player, seasons = nrow(rows),
      ppg_regular = mean(rows$ppg_regular),
      ppg_playoffs = mean(rows$ppg_playoffs),
      delta_ppg = mean(rows$delta_ppg),
      ppg_up = sum(rows$delta_ppg > 0), t_statistic = unname(test$statistic),
      p_value = test$p.value, ci_low = interval[1], ci_high = interval[2],
      delta_rpg = mean(rows$delta_rpg), delta_apg = mean(rows$delta_apg),
      delta_mpg = mean(rows$delta_mpg), delta_pts36 = mean(rows$delta_pts36)
    )
  })
  result <- do.call(rbind, summaries)
  result$p_holm <- p.adjust(result$p_value, method = "holm")
  result
}

plot_scoring <- function(pairs, summary) {
  old <- par(mar = c(4.1, 2, 1.3, 0.8))
  on.exit(par(old))
  limits <- range(c(pairs$delta_ppg, 0))
  plot(NA, xlim = limits, ylim = c(0.5, 4), yaxt = "n", bty = "n",
       xlab = "Playoff PPG minus regular-season PPG", ylab = "")
  abline(v = 0, col = "gray55", lty = 2)
  for (i in seq_len(nrow(summary))) {
    player <- summary$player[i]
    values <- sort(pairs$delta_ppg[pairs$player == player])
    y <- 4 - i
    points(values, y + rep(c(-0.06, 0, 0.06), length.out = length(values)),
           pch = 16, cex = 0.75, col = "#376A86")
    text(limits[1], y + 0.38, player, adj = 0, font = 2, cex = 0.9)
    points(summary$delta_ppg[i], y, pch = 18, cex = 1.5, col = "#9A3300")
  }
}

summarize_scoring_robustness <- function(pairs, true_shooting) {
  key <- c("player", "season", "phase")
  stopifnot(!anyNA(true_shooting[key]), !anyDuplicated(true_shooting[key]),
            all(true_shooting$ts_pct >= 0 & true_shooting$ts_pct <= 100))
  regular <- true_shooting[true_shooting$phase == "Regular season", ]
  playoffs <- true_shooting[true_shooting$phase == "Playoffs", ]
  efficiency <- merge(regular[c("player", "season", "ts_pct")],
                      playoffs[c("player", "season", "ts_pct")],
                      by = c("player", "season"), suffixes = c("_regular", "_playoffs"))
  matched <- merge(pairs, efficiency, by = c("player", "season"), all.x = TRUE)
  stopifnot(nrow(matched) == nrow(pairs),
            !anyNA(matched[c("ts_pct_regular", "ts_pct_playoffs")]))
  matched$delta_ts <- matched$ts_pct_playoffs - matched$ts_pct_regular

  players <- c("Michael Jordan", "Kobe Bryant", "LeBron James")
  do.call(rbind, lapply(players, function(player) {
    rows <- matched[matched$player == player, ]
    changes <- rows$delta_ppg
    omitted <- (sum(changes) - changes) / (length(changes) - 1L)
    data.frame(
      player = player, median_ppg = median(changes),
      min_leave_one_out_ppg = min(omitted), max_leave_one_out_ppg = max(omitted),
      season_at_min = rows$season[which.min(omitted)],
      season_at_max = rows$season[which.max(omitted)],
      mean_ts_regular = mean(rows$ts_pct_regular),
      mean_ts_playoffs = mean(rows$ts_pct_playoffs),
      delta_ts = mean(rows$delta_ts),
      ts_up = sum(rows$delta_ts > 0)
    )
  }))
}

check_contributed_data <- function(raw, pairs, true_shooting, jordan, lebron) {
  jordan$phase <- c("Regular Season" = "Regular season", "Playoffs" = "Playoffs")[jordan$season_type]
  jordan_input <- raw[raw$player == "Michael Jordan", ]
  jordan_ts <- true_shooting[true_shooting$player == "Michael Jordan", ]
  keys <- c("season", "phase")
  jordan_check <- merge(jordan, jordan_input, by = keys)
  jordan_ts_check <- merge(jordan, jordan_ts, by = keys, suffixes = c("_team", "_source"))
  lebron_input <- pairs[pairs$player == "LeBron James", ]
  lebron_check <- merge(lebron, lebron_input, by = "season")
  within_rounding <- function(published, exact) all(abs(published - exact) <= 0.05 + 1e-8)
  stopifnot(!anyDuplicated(jordan[keys]), !anyDuplicated(lebron$season),
            nrow(jordan_check) == nrow(jordan), nrow(jordan_check) == nrow(jordan_input),
            nrow(jordan_ts_check) == nrow(jordan),
            nrow(lebron_check) == nrow(lebron), nrow(lebron_check) == nrow(lebron_input),
            all(jordan_check$gp == jordan_check$games),
            within_rounding(jordan_check$ppg, jordan_check$points / jordan_check$games),
            all(abs(jordan_ts_check$ts_pct_team * 100 - jordan_ts_check$ts_pct_source) < 1e-8),
            within_rounding(lebron_check$regular_ppg, lebron_check$ppg_regular),
            within_rounding(lebron_check$playoff_ppg, lebron_check$ppg_playoffs))
  data.frame(
    contribution = c("Jordan games and PPG", "Jordan true shooting", "LeBron paired PPG"),
    rows_checked = c(nrow(jordan_check), nrow(jordan_ts_check), nrow(lebron_check)),
    result = "Agrees with the main source at the submitted precision"
  )
}

plot_scoring_qq <- function(pairs, players) {
  old <- par(mfrow = c(1, length(players)), mar = c(3.8, 3.8, 2.2, 0.6))
  on.exit(par(old))
  for (player in players) {
    changes <- pairs$delta_ppg[pairs$player == player]
    qqnorm(changes, main = player, xlab = "Normal quantiles",
           ylab = "PPG change quantiles", pch = 16, col = "#376A86", cex = 0.8)
    qqline(changes, col = "#9A3300", lty = 2)
  }
}
