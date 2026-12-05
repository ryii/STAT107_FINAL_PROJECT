# Data sources and verification

## Primary season data

We retrieved season aggregates from the six StatMuse tables below. The December 3, 2026 snapshot used for the main tests is stored in `data/raw/statmuse_seasons.csv`. It contains games played, minutes, points, rebounds and assists by player, season and phase. We calculated PPG from the points and games columns. Published true shooting percentages from the same source tables are stored in `data/raw/statmuse_true_shooting.csv`.

| Player | StatMuse regular-season table | StatMuse playoff table |
|---|---|---|
| Michael Jordan | [Regular-season stats by season](https://www.statmuse.com/nba/ask/michael-jordan-stats-by-season) | [Playoff stats by season](https://www.statmuse.com/nba/ask/michael-jordan-playoff-stats-by-season) |
| Kobe Bryant | [Regular-season stats by season](https://www.statmuse.com/nba/ask/kobe-bryant-stats-by-season) | [Playoff stats by season](https://www.statmuse.com/nba/ask/kobe-bryant-playoff-stats-by-season) |
| LeBron James | [Regular-season stats by season](https://www.statmuse.com/nba/ask/lebron-james-stats-by-season) | [Playoff stats by season](https://www.statmuse.com/nba/ask/lebron-james-playoff-stats-by-season) |

## Contributed data and references

The team supplied a Jordan season dataset (`jordan_reg_playoffs_raw.csv`) and a LeBron matched PPG dataset (`lebron.csv`). Both are in `data/contributed/`. We cross-checked the contributed values against the main season data. The results of those checks are in `data/processed/contribution_checks.csv`.

The Jordan contributor supplied four reference links. The Basketball-Reference game log is a game-level reference. The tests use the season-level aggregates linked in the table above.

- [Basketball-Reference Michael Jordan player page](https://www.basketball-reference.com/players/j/jordami01.html)
- [Basketball-Reference Michael Jordan playoff game log](https://www.basketball-reference.com/players/j/jordami01/gamelog-playoffs/)
- [StatMuse Michael Jordan regular-season record by season](https://www.statmuse.com/nba/ask/michael-jordan-regular-season-record-by-season)
- [StatMuse Michael Jordan career playoff stats by year](https://www.statmuse.com/nba/ask/michael-jordan-career-playoff-stats-by-year)

The LeBron contributor used StatMuse's [regular-season PPG by season](https://www.statmuse.com/nba/ask/lebron-james-points-per-game-by-season) and [playoff PPG by season](https://www.statmuse.com/nba/ask/lebron-james-playoff-points-per-game-stats-year-by-year) tables for the rounded PPG values.

## NBA references

We cross-checked career playoff games, points, rebounds and assists using the [NBA Official Guide](https://cdn.nba.com/manage/2026/10/2026-27-NBA-Guide_v2.pdf#page=174). The [NBA stats glossary](https://www.nba.com/stats/help/glossary) defines true shooting percentage, and the [NBA player profile](https://www.nba.com/player/2544/lebron-james) documents James's activity in the 2026–27 season.
