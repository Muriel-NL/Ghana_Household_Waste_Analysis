# 01_waste_disposal.R
# How households dispose of their waste and how often it is collected.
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
# Chart 1: Waste disposal methods
# ---------------------------------------------------------------------------

# 2. Keep the "Yes" answers for each disposal method
disposal_data <- data %>%
  filter(
    Section == "Waste disposal",
    Response == "Yes",
    Indicator != "Other disposal methods (free text)"
  ) %>%
  mutate(
    Percentage = round(Count / Total * 100, 1),
    Label = paste0(Count, " (", Percentage, "%)")
  )

# 3. Arrange methods from least to most common (largest bar ends up on top)
disposal_data <- disposal_data %>%
  mutate(Method = reorder(Indicator, Count))

# Check the calculated results
print(disposal_data %>% select(Method, Count, Total, Percentage) %>% arrange(desc(Count)))

# 4. Create the chart
# Respondents could choose more than one method, so the percentages
# do not add up to 100%.
disposal_chart <- ggplot(
  disposal_data,
  aes(x = Method, y = Count)
) +
  geom_col(width = 0.65, fill = "#1B9E77") +

  # Add counts and percentages at the end of the bars
  geom_text(
    aes(label = Label),
    hjust = -0.1,
    size = 3.5,
    colour = "black"
  ) +

  coord_flip() +

  scale_y_continuous(
    limits = c(0, 190),
    breaks = seq(0, 180, 30),
    expand = expansion(mult = c(0, 0))
  ) +

  labs(
    title = "Household Waste Disposal Methods",
    subtitle = "Multiple responses allowed (n = 363)",
    x = "Disposal Method",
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
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    plot.margin = margin(10, 15, 10, 10)
  )

# 5. Show the chart
print(disposal_chart)


# ---------------------------------------------------------------------------
# Chart 2: Waste collection frequency
# ---------------------------------------------------------------------------

# 6. Keep the collection frequency answers
frequency_data <- data %>%
  filter(Indicator == "Collection frequency") %>%
  mutate(
    Percentage = round(Count / Total * 100, 1),
    Label = paste0(Count, " (", Percentage, "%)")
  )

# 7. Put the categories in a logical order, from most to least often
frequency_data <- frequency_data %>%
  mutate(
    Frequency = factor(
      Response,
      levels = c(
        "Daily",
        "Weekly",
        "Twice a month",
        "Monthly",
        "Rarely"
      )
    )
  )

# Check the calculated results
print(frequency_data %>% select(Frequency, Count, Total, Percentage) %>% arrange(Frequency))

# 8. Create the chart
frequency_chart <- ggplot(
  frequency_data,
  aes(x = Frequency, y = Count, fill = Frequency)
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
    "Daily" = "#1B9E77",
    "Weekly" = "#D95F02",
    "Twice a month" = "#7570B3",
    "Monthly" = "#E7298A",
    "Rarely" = "#66A61E"
  )) +

  scale_y_continuous(
    limits = c(0, 200),
    breaks = seq(0, 200, 40),
    expand = expansion(mult = c(0, 0))
  ) +

  labs(
    title = "Household Waste Collection Frequency",
    subtitle = "n = 363",
    x = "Collection Frequency",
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
print(frequency_chart)


# 10. Save both charts to the outputs folder
ggsave("outputs/01_disposal_methods.png", disposal_chart,
       width = 8.5, height = 5, dpi = 300, bg = "white")
ggsave("outputs/01_collection_frequency.png", frequency_chart,
       width = 8, height = 5.2, dpi = 300, bg = "white")
