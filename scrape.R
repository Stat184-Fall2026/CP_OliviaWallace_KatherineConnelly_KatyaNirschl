## Step 1: Scrape all data -----

## 1a. Scrape the Unemployment data----

library(rvest)
library(tidyverse)

unemployment_raw <- read_csv("unemployment_rates.csv")

View(unemployment_raw)

## 1b. Scrape the Under**employment data----

underemployment_raw <- read_csv("U6_underemployment_rates.csv")

View(underemployment_raw)

## 1c. Scrape the Inflation data----

url <- "https://data.bls.gov/timeseries/CUUR0000SA0L1E?output_view=pct_12mths"

page <- read_html(url)

inflation_page <- page |>
  html_elements("table") |>
  html_table()

inflation_raw <- inflation_page[[2]]

View(inflation_raw)


## 1d. Scrape the Federal Funds Data ----

url <- "https://fred.stlouisfed.org/data/fedfunds"

page <- read_html(url)

fed_funds_page <- page |>
  html_elements("table") |>
  html_table()

fed_funds_raw <- fed_funds_page[[2]]

View(fed_funds_raw)