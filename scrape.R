## Scrape the Unemployment data----

library(rvest)
library(tidyverse)

url <- "https://www.bls.gov/charts/employment-situation/civilian-unemployment-rate.htm"

page <- read_html(url)

unemployment_raw <- page |>
  html_elements("table") |>
  html_table()

View(unemployment_raw)

## Scrape the Inflation data----

url <- "https://data.bls.gov/timeseries/CUUR0000SA0L1E?output_view=pct_12mths"

page <- read_html(url)

inflation_page <- page |>
  html_elements("table") |>
  html_table()

inflation_raw <- inflation_page[[2]]

View(inflation_raw)


##Scrape the Federal Funds Data ----

url <- "https://fred.stlouisfed.org/data/fedfunds"

page <- read_html(url)

fed_funds_page <- page |>
  html_elements("table") |>
  html_table()

fed_funds_raw <- fed_funds_page[[2]]

View(fed_funds_raw)