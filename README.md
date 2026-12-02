# Ghana Household Waste Analysis

An R analysis of a 2025 public survey on household waste management in Ghana. It looks at how households dispose of their waste, how aware they are of circular economy ideas, and how willing they are to recycle and sort their waste.

## Key findings

- **Informal collectors lead.** 42.4% of households use informal waste collectors (Aboboyaa) and 37.2% use waste collection companies. More than a quarter (26.7%) burn their waste.
- **Collection is mostly weekly.** 49.9% of households have their waste collected weekly. Only 14.6% get daily collection.
- **Awareness is mixed.** 60.5% say they understand the circular economy well, but only 43.5% have heard of waste-to-energy.
- **Willing to sort, not to use recycling systems.** 99.1% are willing to separate waste at source, yet only 9.1% would use a recycling system. Today, just 15.2% always sort their waste.

## Charts

![Waste disposal methods](outputs/01_disposal_methods.png)
![Waste collection frequency](outputs/01_collection_frequency.png)
![Awareness](outputs/02_awareness.png)
![Willingness to recycle and separate waste](outputs/03_willingness.png)
![Current waste-sorting behaviour](outputs/03_sorting_behaviour.png)

## Project structure

```
Ghana_Household_Waste_Analysis/
├── data/
│   └── household_waste_survey_summary.csv   # anonymised summary counts
├── scripts/
│   ├── 01_waste_disposal.R                  # disposal methods and collection frequency
│   ├── 02_awareness.R                       # circular economy awareness
│   └── 03_willingness_and_participation.R   # willingness and sorting behaviour
└── outputs/                                 # charts saved by the scripts
```

## Data

`data/household_waste_survey_summary.csv` holds only aggregated counts, with no individual responses. Each row gives a survey section, the question (Indicator), an answer (Response), how many people gave it (Count), and how many answered the question (Total). Percentages are Count divided by Total.

Respondents could choose more than one disposal method, so those percentages don't add up to 100%. The disposal and sorting questions have 363 answers, and the awareness and willingness questions have 352.

## How to run

1. Install R and RStudio.
2. Install the packages:
   ```r
   install.packages(c("readr", "dplyr", "ggplot2"))
   ```
3. Clone or download this repository and open the project folder in RStudio.
4. Run each script:
   ```r
   source("scripts/01_waste_disposal.R")
   source("scripts/02_awareness.R")
   source("scripts/03_willingness_and_participation.R")
   ```
   Each script prints its summary table, shows its charts in the Plots pane, and saves them to `outputs/`.

## Tools

R, readr, dplyr, and ggplot2.
