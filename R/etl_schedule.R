
suppressPackageStartupMessages({ library(nflreadr); library(dplyr); library(arrow); library(tidyr) })
etl_schedule <- function(season, out_dir = "data") {
  sched <- nflreadr::load_schedules(seasons = season) %>%
    mutate(home = coalesce(home_team, home_team_abbr, team_home),
           away = coalesce(away_team, away_team_abbr, team_away),
           week = coalesce(week, game_week),
           season = !!season,
           season_type = coalesce(season_type, game_type),
           game_date = coalesce(gameday, game_date, start_time))
  out <- file.path(out_dir, sprintf("schedule_%s.parquet", season))
  arrow::write_parquet(sched, out); message("Wrote: ", out); invisible(out)
}
