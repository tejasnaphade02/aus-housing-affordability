# 01_import.R: download raw ABS data

library(tidyverse)
library(readabs)

# Save downloaded ABS files in data/raw (not a temp folder)
Sys.setenv(R_READABS_PATH = "data/raw")

# Wage Price Index
wpi_raw <- read_abs("6345.0")

glimpse(wpi_raw)

# Keep only Table 2b: all sectors by state, quarterly index numbers
wpi <- wpi_raw |>
  filter(table_no == "634502b")

glimpse(wpi)
wpi |> distinct(series)
range(wpi$date)

# Save Table 2b for the cleaning script
write_rds(wpi, "data/raw/wpi_2b.rds")