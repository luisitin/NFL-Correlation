
suppressPackageStartupMessages({ library(nflreadr); library(dplyr); library(arrow) })
etl_pbp <- function(season, out_dir = "data") {
  if (identical(Sys.getenv("DOWNLOAD_PBP"), "0")) { message("Skipping PBP (DOWNLOAD_PBP=0)"); return(invisible(NULL)) }
  pbp <- nflreadr::load_pbp(seasons = season)
  out <- file.path(out_dir, sprintf("pbp_%s.parquet", season))
  arrow::write_parquet(pbp, out); message("Wrote: ", out); invisible(out)
}
