kable(testTable2) |>
  kableExtra::kable_styling(bootstrap_options = "striped")

# Graph: unemployment rate by group over time

unemp_long <- testTable2 |>
  mutate(across(-Month, as.numeric)) |>
  pivot_longer(cols = -Month,
               names_to = "Race",
               values_to = "Rate")

unemp_long$Date <- as.Date(paste("01", unemp_long$Month), format = "%d %b %Y")

ggplot(unemp_long, aes(x = Date, y = Rate, color = Race, shape = Race)) +
  geom_point() +
  scale_color_manual(values = c("Total" = "#efc86e",
                                "White" = "#97c684",
                                "Black or African American" = "#6f9969",
                                "Asian" = "#454a74",
                                "Hispanic or Latino" = "#aab5d5")) +
  labs(title = "Unemployment Rate by Race, Jan 2016 to Present",
       x = "Month",
       y = "Unemployment Rate (%)") +
  theme_bw() +
theme(legend.position = "bottom",
      text = element_text(family = "serif"),
      plot.title = element_text(face = "bold"))