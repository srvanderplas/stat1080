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
t
# Append to existing data, updating the date if necessary
if (file.exists(output_file)) {
  historical <- read_csv(
    output_file,
    show_col_types = FALSE
  )
  
  temperature <- bind_rows(historical, temperature) |>
    arrange(date) |>
    distinct(date, .keep_all = FALSE)
}

write_csv(temperature, output_file)

print(temperature)