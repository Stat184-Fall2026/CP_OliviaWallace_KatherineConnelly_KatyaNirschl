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
  ) |>
  rename(
    "unemployment_value" = "Value"
  ) |>
  slice(1:129) |>
  slice(-118) |>
  mutate(
    unemployment_value = as.numeric(unemployment_value)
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
  slice(-118) |>
  mutate(
    inflation_value = as.numeric(inflation_value)
  )

View(inflation_tidy)


## 2d. Tidy the Federal Funds data

fed_funds_tidy <- fed_funds_raw |>
  separate_wider_delim(
    cols = DATE,
    delim = "-",
    names = c("Year", "Month", "Day")
  ) |>
  mutate(
    Year = as.integer(Year)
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

#### Step 3: Join Data Frames

## 3a. Join first two data frames

join_1 <- full_join(
  x = unemployment_tidy,
  y = underemployment_tidy,
  by = join_by(Year == Year, Month == Month)
)

## 3b. Join other two data frames

join_2 <- full_join(
  x = inflation_tidy,
  y = fed_funds_tidy,
  by = join_by(Year == Year, Month == Month)
)

## 3c. Join two temporary data frames

library(kableExtra)

economic_data <- full_join(
  x = join_1,
  y = join_2,
  by = join_by(Year == Year, Month == Month)
) 

#### Step 4: Create Table

## 4a. Average Years for table

average_data <- economic_data |>
  select(-2) |>
  group_by(Year) |>
  summarize(
    unemployment_value = mean(unemployment_value),
    underemployment_value = mean(underemployment_value),
    inflation_value = mean(inflation_value),
    fed_fund_value = mean(fed_fund_value)
    )

## 4b. Create table

average_data |>
  kable(caption = "Rates of Economics Monthly for the Past 10 Years",
        col.names = c("Year", "Unemployment Rate", "Underemployment Rate",
                      "Inflation Rate", "Federal Funds Rate")) |>
  kable_styling(
    "striped",
    position = "center",
    row_label_position = "ccccccccccc",
    html_font = "sans-serif"
  )

#### Step 5: Create Plot

## 5a. Prepare Data for Graph

line_data <- economic_data |>
  pivot_longer(
    cols = c("unemployment_value", "underemployment_value", "inflation_value", 
             "fed_fund_value"),
    names_to = "stat",
    values_to = "rate"
  ) |> mutate(
    Month = case_when(
      Month == "Jan" ~ .000,
      Month == "Feb" ~ .0833,
      Month == "Mar" ~ .1667,
      Month == "Apr" ~ .25,
      Month == "May" ~ .3333,
      Month == "Jun" ~ .4167,
      Month == "Jul" ~ .5,
      Month == "Aug" ~ .5833,
      Month == "Sep" ~ .6667,
      Month == "Oct" ~ .75,
      Month == "Nov" ~ .8333,
      Month == "Dec" ~ .9167
    ) ) |>
  mutate(Year = Year + Month) |>
  select(-2)
  

point_data <- average_data |>
  pivot_longer(
    cols = 2:5,
    names_to = "stat",
    values_to = "rate"
  )

ggplot() + 
  geom_line(data = line_data,
            mapping = aes(
              x = Year,
              y = rate,
              color = stat,
              linetype = stat,
            ),
            linewidth = .7
            ) +
  geom_point(
    data = point_data,
    mapping = aes(
      x = Year,
      y = rate,
      color = stat,
      shape = stat
    ),
    size = 2.5,
    alpha = .7
  ) +
  scale_color_manual(values = c("#efc86e", "#6f9969", "#aab5d5", "#454a74")) +
  labs(
    title = "How Dual Mandate affects the Federal Funds Rate",
    x = "Year",
    y = "Rate (%)",
    color = "Indicators",
    shape = "Indicators",
    linetype = "Indicators",
    alt = "A graph showing year on the x and rate on the y with four different economic indicators graphed."
  ) +
  scale_x_continuous(breaks = c(2016, 2018, 2020, 2022, 2024, 2026)) +
  theme_bw() +
  theme(legend.position = "bottom",
        text = element_text(family = "serif"),
        plot.title = element_text(face = "bold"))



