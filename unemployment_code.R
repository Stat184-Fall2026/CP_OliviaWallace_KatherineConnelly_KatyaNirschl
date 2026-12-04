# Open the Unemployment table 
library(rvest)
library(tidyverse)
library(knitr)
library(kableExtra)

testBLS <- read_html_live(
  url = "https://www.bls.gov/charts/employment-situation/civilian-unemployment-rate.htm"
)

testBLS$view()

testTable <- testBLS |>
  html_elements(css = "table") |>
  html_table() 

# Turn the table into a readable table 
## Keep the months row, and columns Men and Women

testTable2 <- testTable[[1]] |>
  select(Month, Total, White, `Black or African American`, Asian, `Hispanic or Latino`)

# Start the table at Jan 2016

testTable2 <- testTable2 |>
  filter(!grepl("2006|2007|2008|2009|2010|2011|2012|2013|2014|2015", Month))

# Get rid of Oct 2025 and 2026

testTable2 <- testTable2 |>
  filter(Month != "Oct 2025")
testTable2 <- testTable2 |>
  filter(Month != "Oct 2026")

# Open Table 2

kable(testTable2) |>
  kableExtra::kable_styling(bootstrap_options = "striped")



