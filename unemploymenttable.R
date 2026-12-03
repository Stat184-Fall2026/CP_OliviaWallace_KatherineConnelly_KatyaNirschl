library(rvest)
library(tidyverse)

testBLS <- read_html_live(
  url = "https://www.bls.gov/charts/employment-situation/civilian-unemployment-rate.htm"
)

testBLS$view()

testTable <- testBLS |>
  html_elements(css = "table") |>
  html_table()