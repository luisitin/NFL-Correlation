
pkgs <- c("nflreadr","dplyr","tidyr","stringr","purrr","readr","tibble","lubridate","arrow","jsonlite")
to_install <- pkgs[!pkgs %in% rownames(installed.packages())]
if(length(to_install)) install.packages(to_install, repos = "https://cloud.r-project.org")
options(nflreadr.prefer = "parquet")
if (!requireNamespace("arrow", quietly = TRUE)) warning("Install 'arrow' for Parquet writes.")
message("Packages ready.")
