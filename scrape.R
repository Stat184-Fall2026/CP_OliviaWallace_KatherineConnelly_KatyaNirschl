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

## 1e. Scrape the Extended Inflation data

extended_inflation_raw <- read_csv("inflation.csv")

View(extended_inflation_raw)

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
  ) |>
  rename(
    "unemployment_value" = "Value"
  ) |>
  slice(1:129) |>
  slice(-118)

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
  ) |>
  rename(
    "underemployment_value" = "Value"
  ) |>
  slice(1:129) |>
  slice(-118)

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
  filter(!is.na(Year)) |>
  rename(
    "inflation_value" = "Value"
  ) |>
  slice(1:129) |>
  slice(-118)

View(inflation_tidy)


## 2d. Tidy the Federal Funds data

fed_funds_tidy <- fed_funds_raw |>
  separate_wider_delim(
    cols = DATE,
    delim = "-",
    names = c("Year", "Month", "Day")
  ) |>
  select(-3) |>
  mutate(
    Month = case_when(
      Month == "01" ~ "Jan",
      Month == "02" ~ "Feb",
      Month == "03" ~ "Mar",
      Month == "04" ~ "Apr",
      Month == "05" ~ "May",
      Month == "06" ~ "Jun",
      Month == "07" ~ "Jul",
      Month == "08" ~ "Aug",
      Month == "09" ~ "Sep",
      Month == "10" ~ "Oct",
      Month == "11" ~ "Nov",
      Month == "12" ~ "Dec"
    )
      ) |>
  rename(
    "fed_fund_value" = "VALUE"
  ) |>
  filter(Year >= 2016) |>
  slice(1:129) |>
  slice(-118)

View(fed_funds_tidy)

## 2e. Tidy the extended inflation data

extended_inflation_tidy <- extended_inflation_raw |> 
  select("Month", "All items", "Food at home", "Energy", "All items less food and energy") |> 
  separate_wider_delim(
    cols = "Month",
    delim = " ",
    names = c("Month", "Year")
  ) |> 
  filter(Year >= 2016) |> 
  drop_na() |> 
  relocate(Month, .after = Year)

View(extended_inflation_tidy)
  