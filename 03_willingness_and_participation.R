# 03_willingness_and_participation.R
# Willingness to use a recycling system, willingness to separate waste at
# source, and how households sort their waste today.
# Data: data/household_waste_survey_summary.csv (anonymised summary counts)

library(readr)
library(dplyr)
library(ggplot2)

# 1. Import the summary data
data <- read_csv(
  "data/household_waste_survey_summary.csv",
  show_col_types = FALSE
)


# ---------------------------------------------------------------------------
# Chart 1: Willingness to recycle and to separate waste
# ---------------------------------------------------------------------------

# 2. Keep the two willingness questions and calculate percentages
willingness_data <- data %>%
  filter(
    Indicator %in% c(
      "Willingness to use a recycling system",
      "Willingness to separate waste at source"
    )
  ) %>%
  mutate(
    Percentage = round(Count / Total * 100, 1),
    Label = paste0(Count, " (", Percentage, "%)")
  )

# 3. Put the questions and answers in a logical order
willingness_data <- willingness_data %>%
  mutate(
    Indicator = factor(
      Indicator,
      levels = c(
        "Willingness to use a recycling system",
        "Willingness to separate waste at source"
      )
    ),
    Response = factor(Response, levels = c("Yes", "Not sure", "No"))
  ) %>%
  arrange(Indicator, Response)

# Check the calculated results
print(willingness_data %>% select(Indicator, Response, Count, Total, Percentage))

# 4. Create the chart (one panel per question)
willingness_chart <- ggplot(
  willingness_data,
  aes(x = Response, y = Count, fill = Response)
) +
  geom_col(width = 0.65) +

  # Add counts and percentages above the bars
  geom_text(
    aes(label = Label),
    vjust = -0.4,
    size = 3.5,
    colour = "black"
  ) +

  facet_wrap(~ Indicator, scales = "free_x") +

  scale_fill_manual(values = c(
    "Yes" = "#1B9E77",
    "Not sure" = "#D95F02",
    "No" = "#7570B3"
  )) +

  scale_y_continuous(
    limits = c(0, 400),
    breaks = seq(0, 400, 50),
    expand = expansion(mult = c(0, 0))
  ) +

  labs(
    title = "Willingness to Recycle and Separate Waste",
    subtitle = "n = 352 respondents per question",
    x = "Response",
    y = "Respondents"
  ) +

  theme_minimal(base_size = 12) +

  theme(
    plot.title = element_text(size = 13, face = "bold", colour = "black", hjust = 0.5),
    plot.subtitle = element_text(size = 9, colour = "grey30", hjust = 0.5),
    axis.title.x = element_text(size = 10, colour = "black", margin = margin(t = 15)),
    axis.title.y = element_text(size = 10, colour = "black", margin = margin(r = 15)),
    axis.text = element_text(size = 10, colour = "black"),
    strip.text = element_text(size = 10, face = "bold"),
    legend.position = "none",
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.margin = margin(10, 15, 10, 10)
  )

# 5. Show the chart
print(willingness_chart)


# ---------------------------------------------------------------------------
# Chart 2: Current household waste-sorting behaviour
# ---------------------------------------------------------------------------

# 6. Keep the sorting behaviour answers and calculate percentages
sorting_data <- data %>%
  filter(Indicator == "Current waste-sorting behaviour") %>%
  mutate(
    Percentage = round(Count / Total * 100, 1),
    Label = paste0(Count, " (", Percentage, "%)")
  )

# 7. Put the categories in a logical order
sorting_data <- sorting_data %>%
  mutate(
    Behaviour = factor(
      Response,
      levels = c(
        "Yes, always",
        "Sometimes",
        "No, never"
      )
    )
  ) %>%
  arrange(Behaviour)

# Check the calculated results
print(sorting_data %>% select(Behaviour, Count, Total, Percentage))

# 8. Create the chart
sorting_chart <- ggplot(
  sorting_data,
  aes(x = Behaviour, y = Count, fill = Behaviour)
) +
  geom_col(width = 0.65) +

  # Add counts and percentages above the bars
  geom_text(
    aes(label = Label),
    vjust = -0.4,
    size = 3.8,
    colour = "black"
  ) +

  scale_fill_manual(values = c(
    "Yes, always" = "#1B9E77",
    "Sometimes" = "#D95F02",
    "No, never" = "#7570B3"
  )) +

  scale_y_continuous(
    limits = c(0, 190),
    breaks = seq(0, 180, 30),
    expand = expansion(mult = c(0, 0))
  ) +

  labs(
    title = "Current Household Waste-Sorting Behaviour",
    subtitle = "n = 363",
    x = "Waste-Sorting Behaviour",
    y = "Respondents"
  ) +

  theme_minimal(base_size = 12) +

  theme(
    plot.title = element_text(size = 13, face = "bold", colour = "black", hjust = 0.5),
    plot.subtitle = element_text(size = 9, colour = "grey30", hjust = 0.5),
    axis.title.x = element_text(size = 10, colour = "black", margin = margin(t = 15)),
    axis.title.y = element_text(size = 10, colour = "black", margin = margin(r = 15)),
    axis.text = element_text(size = 10, colour = "black"),
    legend.position = "none",
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.margin = margin(10, 15, 10, 10)
  )

# 9. Show the chart
print(sorting_chart)


# 10. Save both charts to the outputs folder
ggsave("outputs/03_willingness.png", willingness_chart,
       width = 10, height = 6, dpi = 300, bg = "white")
ggsave("outputs/03_sorting_behaviour.png", sorting_chart,
       width = 8, height = 5.2, dpi = 300, bg = "white")
