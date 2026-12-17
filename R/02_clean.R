# 02_clean.R: Clean and Reshape imported data

library(tidyverse)

# ---- Wage Price Index ----
wpi <- read_rds("data/raw/wpi_2b.rds")

wpi_clean <- wpi |> 
  filter(data_type == "INDEX") |>          # drop % change rows
  filter(date >= as.Date("2011-09-01")) |> # project start
  mutate(
    state = case_when(
      str_detect(series, "New South Wales") ~ "NSW",
      str_detect(series, "Victoria") ~ "VIC",
      str_detect(series, "Queensland") ~ "QLD",
      str_detect(series, "South Australia") ~ "SA",
      str_detect(series, "Western Australia") ~ "WA",
      str_detect(series, "Tasmania") ~ "TAS",
      str_detect(series, "Northern Territory") ~ "NT",
      str_detect(series, "Australian Capital Territory") ~ "ACT",
      TRUE ~ "AUS"
    )
  ) |>
  select(date, state, wage_index = value)

count(wpi_clean, state)
head(wpi_clean)

# Rebase: Sep 2011 = 100 for each state
wpi_clean <- wpi_clean |> 
  group_by(state) |> 
  mutate(
    wage_100 = wage_index / wage_index[date == as.Date("2011-09-01")] * 100
  ) |> ungroup()

# Checks
wpi_clean |> filter(date == as.Date("2011-09-01"))
wpi_clean |> filter(date == max(date))

ggplot(wpi_clean, aes(date, wage_100, colour = state)) + 
  geom_line()

# Save
write_csv(wpi_clean, "data/clean/wpi_clean.csv")