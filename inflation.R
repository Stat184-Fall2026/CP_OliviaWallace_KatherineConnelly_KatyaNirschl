## 1. Load Packages----

library(rvest)
library(tidyverse)
library(patchwork)
library(kableExtra)

## 2.

measure_colors <- c(
  Headline = "#454a74",
  Core = "#6f9969",
  Food = "#aab5d5",
  Energy = "#efc86e"
)

## 3. Scrape the extended inflation data----

extended_inflation_raw <- read_csv("inflation.csv")
View(extended_inflation_raw)


## 4. Tidy the extended inflation data----


extended_inflation_tidy <- extended_inflation_raw |>
  rename(
    Core = `All items less food and energy`, 
    Headline = `All items`
  ) |>
  ## Format dates like Year-Month-Day
  mutate(
    Date = as.Date(paste("01", Month), format = "%d %b %Y")
  ) |>
  ## Only need data starting in 2016
  filter(Date >= as.Date("2016-01-01")) |>
  ## Keep only 5 columns 
  select(Date, Headline, Food, Energy, Core) |>
  mutate(
    Headline = parse_number(Headline),
    Core = parse_number(Core),
    Food = parse_number(Food),
    Energy = parse_number(Energy)
  ) |>
  ## Get rid of NA values
  drop_na()

View(extended_inflation_tidy)

## 5. Create table ----

 extended_inflation_tidy|>
  kable(caption = "Rates of Inflation for the Past 10 Years") |>
  kable_styling(
    "striped",
    position = "center",
    html_font = "sans-serif"
  )

View(inflation_data)

## 6 Create visualizations----

## 6.1 Creat plot 1: box plot of SD of all items, food, energy, and core

inflation_boxplot <- extended_inflation_tidy |>
  summarise(
    Headline = sd(Headline),
    Energy = sd(Energy),
    Food = sd(Food),
    Core = sd(Core,)
  ) |>
  pivot_longer(
    cols = everything(),
    names_to = "Measure",
    values_to = "SD"
  ) |>
  mutate(
    Measure = factor(Measure, levels = c("Headline", "Food","Energy", "Core"))
  ) |>
  ggplot(
    aes(
      x = Measure, 
      y = SD,
      fill = Measure
    )
  ) +
  geom_col() +
  scale_fill_manual(values = measure_colors) +
  labs(
    title = "Volatility of Inflation Measures, 2016–2026",
    x = "Inflation Measure",
    y = "Standard Deviation"
  ) +
  theme_bw()+ 
  theme(
    text = element_text(family = "serif"),
    legend.position = "bottom"
  )

## 6.2 Create line plot of Headline vs core

inflation_line <- extended_inflation_tidy |> 
  ggplot(
    aes(x = Date)) +
  geom_line(aes(y = Headline, color = "Headline"), linewidth = .8) +
  geom_line(aes(y = Core, color = "Core"), linetype = "dashed", linewidth = .8) +
  scale_color_manual(values = measure_colors) +
  scale_x_date(
    date_breaks = "1 year",
    date_labels = "%Y"
  ) +
  labs(
    title = "Headline and Core Inflation Over Time",
    x = "Year",
    y = "Inflation Rate (%)",
    color = "Measure"
  ) +
  theme_bw() + 
  theme(
    text = element_text(family = "serif"),
    legend.position = "bottom"
  )
  
## 6.3 Present them side by side

inflation_boxplot + inflation_line +
  plot_annotation(
    title = "Why Headline Inflation Is More Volatile Than Core Inflation",
    theme = theme(
      plot.title = element_text(
        family = "serif",
        face = "bold",
        size = 18,
        hjust = 0.5
      )
    )
  )
