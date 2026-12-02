# Clean raw ED observations
# Miriam's comment 
#Nearly Christmas!
library(dplyr)
library(readr)

ed_raw <- read_csv("data/raw/ed_obs.csv", show_col_types = FALSE)

ed_clean <- ed_raw %>%
  distinct() %>%                          # drop duplicate rows
  filter(news2 >= 0, news2 <= 10) %>%     # NEWS2 can only be 0-20
  mutate(sex = factor(sex))
  distinct() %>%                          # remove duplicate rows
  filter(news2 >= 0, news2 <= 18) %>%     # NEWS2 can only be 0-20
  mutate(sex = factor(sex)) # convert sex to a fact

tom <- do_something 