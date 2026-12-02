# 02_awareness.R
# How aware households are of circular economy, waste-to-energy and
# resource recovery.
# Data: data/household_waste_survey_summary.csv (anonymised summary counts)

library(readr)
library(dplyr)
library(ggplot2)

# 1. Import the summary data
data <- read_csv(
  "data/household_waste_survey_summary.csv",
  show_col_types = FALSE
)

# 2. Keep the awareness answers and calculate percentages
awareness_data <- data %>%
  filter(Section == "Awareness") %>%
  mutate(
    Percentage = round(Count / Total * 100, 1),
    Label = paste0(Count, " (", Percentage, "%)")
  )

# 3. Put the topics and answers in a logical order
awareness_data <- awareness_data %>%
  mutate(
    Indicator = factor(
      Indicator,
      levels = c("Circular economy", "Waste-to-energy", "Resource recovery")
    ),
    Response = factor(
      Response,
      levels = c(
        "Yes, I understand it well",
        "Yes, but I don\u2019t fully understand it",
        "No, I have never heard of it",
        "Yes",
        "No",
        "Not sure"
      )
    )
  ) %>%
  arrange(Indicator, Response)

# Check the calculated results
print(awareness_data %>% select(Indicator, Response, Count, Total, Percentage))

# 4. Create the chart (one panel per topic)
awareness_chart <- ggplot(
  awareness_data,
  aes(x = Response, y = Count, fill = Response)
) +
  geom_col(width = 0.65) +

  # Add counts and percentages above the bars
  geom_text(
    aes(label = Label),
    vjust = -0.4,
    size = 3.2,
    colour = "black"
  ) +

  facet_wrap(~ Indicator, scales = "free_x") +

  scale_fill_manual(values = c(
    "Yes, I understand it well" = "#1B9E77",
    "Yes, but I don\u2019t fully understand it" = "#D95F02",
    "No, I have never heard of it" = "#7570B3",
    "Yes" = "#1B9E77",
    "No" = "#7570B3",
    "Not sure" = "#D95F02"
  )) +

  scale_y_continuous(
    limits = c(0, 400),
    breaks = seq(0, 400, 50),
    expand = expansion(mult = c(0, 0))
  ) +

  labs(
    title = "Awareness of Circular Economy Concepts",
    subtitle = "n = 352 respondents per topic",
    x = "Response",
    y = "Respondents"
  ) +

  theme_minimal(base_size = 12) +

  theme(
    plot.title = element_text(size = 13, face = "bold", colour = "black", hjust = 0.5),
    plot.subtitle = element_text(size = 9, colour = "grey30", hjust = 0.5),
    axis.title.x = element_text(size = 10, colour = "black", margin = margin(t = 15)),
    axis.title.y = element_text(size = 10, colour = "black", margin = margin(r = 15)),
    axis.text = element_text(size = 9, colour = "black"),
    axis.text.x = element_text(angle = 25, hjust = 1),
    strip.text = element_text(size = 10, face = "bold"),
    legend.position = "none",
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.margin = margin(10, 15, 10, 10)
  )

# 5. Show the chart
print(awareness_chart)

# 6. Save the chart to the outputs folder
ggsave("outputs/02_awareness.png", awareness_chart,
       width = 11, height = 6, dpi = 300, bg = "white")
