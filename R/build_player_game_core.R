
suppressPackageStartupMessages({ library(dplyr); library(arrow); library(tidyr) })
build_player_game_core <- function(season, in_dir = "data", out_dir = "data") {
  f <- file.path(in_dir, sprintf("player_weekly_offense_%s.parquet", season))
  if (!file.exists(f)) stop("Missing file: ", f, call. = FALSE)
  df <- arrow::read_parquet(f)
  keep <- df %>% transmute(
      season = coalesce(season, !!season), week, game_id, team,
      player_id, player_name = coalesce(player_name, player_display_name, full_name),
      position_group = coalesce(position_group, position),
      passing_yards = coalesce(passing_yards, pass_yds),
      receiving_yards = coalesce(receiving_yards, rec_yds),
      rushing_yards = coalesce(rushing_yards, rush_yds),
      receptions = coalesce(receptions, rec)
    )
  out <- file.path(out_dir, sprintf("player_game_core_%s.parquet", season))
  arrow::write_parquet(keep, out); message("Wrote: ", out); invisible(out)
}
