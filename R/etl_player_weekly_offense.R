
suppressPackageStartupMessages({ library(nflreadr); library(dplyr); library(arrow); library(tidyr) })
etl_player_weekly_offense <- function(season, out_dir = "data") {
  df <- nflreadr::load_player_stats(seasons = season, stat_type = "offense") %>%
    mutate(team = coalesce(recent_team, team),
           player_id = coalesce(player_id, gsis_id, gsis),
           player_name = coalesce(player_name, player_display_name, full_name),
           position_group = coalesce(position_group, position),
           game_id = coalesce(game_id, g_id),
           passing_yards   = coalesce(passing_yards, pass_yds),
           receiving_yards = coalesce(receiving_yards, rec_yds),
           rushing_yards   = coalesce(rushing_yards, rush_yds),
           receptions      = coalesce(receptions, rec))
  out <- file.path(out_dir, sprintf("player_weekly_offense_%s.parquet", season))
  arrow::write_parquet(df, out); message("Wrote: ", out); invisible(out)
}
