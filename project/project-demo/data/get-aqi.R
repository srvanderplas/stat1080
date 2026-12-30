#!/usr/bin/Rscript
library(tidyverse)
library(httr2)
library(lubridate)

# Configuration
timezone <- "America/Denver"

output_file <- "~/Documents/USU/Class/Stat1080-2027A/homework/project-demo/data/air_quality.csv"

air_url <- "https://air.utah.gov/csvFeed.php?id=sm"

# Retrieve air quality data
air_response <- request(air_url) |>
  req_perform()

air_text <- resp_body_string(air_response)

air_quality <- read_tsv(
  I(air_text),
  show_col_types = FALSE
) |>
  mutate(
    datetime = mdy_hms(dtstamp, tz = timezone),
    across(
      c(ozone, pm25, pm10),
      ~ na_if(as.numeric(.x), -9999)
    )
  ) |>
  arrange(desc(datetime)) |>
  slice_head(n = 1) |>
  transmute(
    datetime,
    ozone_ppm = ozone,
    pm25_ugm3 = pm25,
    pm10_ugm3 = pm10
  )

# -------------------------------------------------------
# Retrieve overall AQI for Smithfield
# -------------------------------------------------------

waqi_token <- Sys.getenv("WAQI_TOKEN")

if (!nzchar(waqi_token)) {
  stop("Set the WAQI_TOKEN environment variable first.")
}

aqi_response <- request(
  "https://api.waqi.info/feed/@12856/"
) |>
  req_url_query(token = waqi_token) |>
  req_perform() |>
  resp_body_json()

aqi <- if (identical(aqi_response$status, "ok")) {
  suppressWarnings(as.numeric(aqi_response$data$aqi))
} else {
  NA_real_
}

# Add AQI to the air quality data
air_quality <- air_quality |>
  mutate(aqi = aqi)


# Append to existing data, avoiding duplicate timestamps
if (file.exists(output_file)) {
  historical <- read_csv(
    output_file,
    show_col_types = FALSE
  ) |>
    mutate(datetime = ymd_hms(datetime, tz = timezone))
  
  air_quality <- bind_rows(historical, air_quality) |>
    unique() |>
    arrange(datetime) |>
    distinct(datetime, .keep_all = TRUE)
}

write_csv(air_quality, output_file)

print(air_quality)