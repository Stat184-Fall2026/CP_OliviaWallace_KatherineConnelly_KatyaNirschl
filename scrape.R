#### Step 1: Scrape all data -----

## 1a. Scrape the Unemployment data

library(rvest)
library(tidyverse)

unemployment_raw <- read_csv("unemployment_rates.csv")

View(unemployment_raw)

## 1b. Scrape the Under**employment data

underemployment_raw <- read_csv("U6_underemployment_rates.csv")

View(underemployment_raw)

## 1c. Scrape the Inflation data

url <- "https://data.bls.gov/timeseries/CUUR0000SA0L1E?output_view=pct_12mths"

page <- read_html(url)

inflation_page <- page |>
  html_elements("table") |>
  html_table()

inflation_raw <- inflation_page[[2]]

View(inflation_raw)


## 1d. Scrape the Federal Funds Data

url <- "https://fred.stlouisfed.org/data/fedfunds"

page <- read_html(url)

fed_funds_page <- page |>
  html_elements("table") |>
  html_table()

fed_funds_raw <- fed_funds_page[[2]]

View(fed_funds_raw)

#### Step 2: Tidy all data----

## 2a. Tidy the unemployment data

unemployment_tidy <- unemployment_raw |> 
  select("Label", "Value") |> 
  separate_wider_delim(
    cols = "Label",
    delim = " ",
    names = c("Year", "Month")
    ) |>
  mutate(
    Year = as.integer(Year)
  )

View(unemployment_tidy)

## 2b. Tidy the underemployment data 

underemployment_tidy <- underemployment_raw |>
  mutate(
    across(Jan:Dec, as.character)
  ) |> 
  pivot_longer(
    cols = Jan:Dec,
    names_to = "Month",
    values_to = "Value"
  ) |> 
  mutate(
    Value = parse_number(Value)
  )

View(underemployment_tidy)

## 2c. Tidy the inflation data

inflation_tidy <- inflation_raw |> 
  select(Year:Dec) |> 
  pivot_longer(
    cols = Jan:Dec,
    names_to = "Month",
    values_to = "Value"
  ) |> 
  mutate(
    Year = as.integer(Year)
  ) |> 
  filter(!is.na(Year))

View(inflation_tidy)


## 2d. Tidy the Federal Funds data
  