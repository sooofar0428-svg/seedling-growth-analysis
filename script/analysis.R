library(dplyr)

seedlings <- read.csv("data/seedling_growth.csv")

seedlings_clean <- seedlings %>%
  group_by(treatment) %>%
  mutate(height_cm = ifelse(is.na(height_cm), mean(height_cm, na.rm = TRUE), height_cm)) %>%
  ungroup()

seedlings_clean <- seedlings_clean %>%
  group_by(treatment) %>%
  mutate(chlorophyll_index= ifelse(is.na(chlorophyll_index),mean(chlorophyll_index,na.rm = TRUE),chlorophyll_index)) %>%
  ungroup()

result <- seedlings_clean %>%
  group_by(treatment) %>%
  summarise(
    height_mean = mean(height_cm),
    leaf_count_mean = mean(leaf_count),
    chlorophyll_index_mean= mean(chlorophyll_index)
    )

print(result)