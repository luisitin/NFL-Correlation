# NFL Parlay Builder — R Data Backend (NFL-only)

**Run once:**

```bash
Rscript R/01_fetch_last_season.R
```

This downloads last season's NFL **schedule**, **player weekly offense**, and (optional) **play-by-play** via `nflreadr`, then builds a compact `player_game_core_<season>.parquet` for correlation work.

**Scripts** live in `R/`. Outputs are written to `data/` as Parquet. For the fully detailed README, check the Canvas doc or open this file in a Markdown viewer.
