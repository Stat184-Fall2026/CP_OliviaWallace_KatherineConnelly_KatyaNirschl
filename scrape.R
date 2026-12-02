## Scrape the Unemployment data----

library(rvest)
library(tidyverse)



## Scrape the Inflation data----



##Scrape the Federal Funds Data ----


url <- "https://fred.stlouisfed.org/data/fedfunds"

page <- read_html(url)

tables <- page |> 
  html_elements("table")

tables

View(tables)