#!/usr/bin/Rscript
library(tidyverse)
library(httr2)
library(lubridate)

# Configuration
timezone <- "America/Denver"
latitude <- 41.634
longitude <- -111.852

output_file <- "~/Documents/USU/Class/Stat1080-2027A/homework/project-demo/data/daily_temperature.csv"

yesterday <- as_date(now(tzone = timezone)) - days(1)

null_data_spec <- tibble(date = NA_Date_, tmin = NA_real_, tmax = NA_real_) |>
  filter(!is.na(date))

# Get existing data, updating the date if necessary
if (file.exists(output_file)) {
  historical <- read_csv(
    output_file,
    col_names = c("date", "tmin", "tmax"),
    col_types = "Ddd",
    show_col_types = F,
    skip = 1
  ) |>
    full_join(null_data_spec)
} else {
  historical <- null_data_spec
}


# Retrieve temperature data
weather <- request(
  "https://api.open-meteo.com/v1/forecast"
) |>
  req_url_query(
    latitude = latitude,
    longitude = longitude,
    daily = "temperature_2m_max,temperature_2m_min",
    temperature_unit = "fahrenheit",
    timezone = timezone,
    past_days = 2,
    forecast_days = 0
  ) |>
  req_perform() |>
  resp_body_json(simplifyVector = TRUE)

temperature <- tibble(
  date = as_date(weather$daily$time),
  tmin = weather$daily$temperature_2m_min,
  tmax = weather$daily$temperature_2m_max
) |>
  filter(date == yesterday)

tempout <- bind_rows(historical, temperature) |>
  group_by(date) |> 
  fill(c(tmin, tmax), .direction = "downup") |>
  unique()


write_csv(tempout, output_file)

print(temperature)
