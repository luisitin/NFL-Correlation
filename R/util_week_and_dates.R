
suppressPackageStartupMessages({ library(nflreadr); library(dplyr); library(lubridate) })
resolve_last_completed_season <- function(today = Sys.Date(), tz = "America/New_York") {
  cur <- tryCatch(nflreadr::latest_season(), error = function(e) NA_integer_)
  if (is.na(cur)) cur <- lubridate::year(lubridate::with_tz(today, tzone = tz))
  wk <- tryCatch(nflreadr::get_current_week(use_date = TRUE), error = function(e) NA_integer_)
  if (is.na(wk)) return(cur - 1L)
  if (wk >= 1) return(cur - 1L) else return(cur)
}
get_current_week_for_date <- function() tryCatch(nflreadr::get_current_week(use_date = TRUE), error = function(e) NA_integer_)
