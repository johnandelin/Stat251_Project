library(tidyverse)

tbl <- read_csv("data/NCMO_data.csv")

# cleans names for the col names and adds a unique id for each observation. 
clean_tbl <- tbl |>
  set_names(c("date_time", "class", "why", "age", "r_status", "sex"))|>
  mutate(id = seq(from = 1, to = nrow(tbl)))|>
  select(-date_time)


# creates a csv for manual coding. 
set.seed(0) 

slice_sample(clean_tbl, prop = 1)|> # shuffles the data
  select(id, why)|> # id is used to easily match the data after manual coding. 
  mutate(
    connection = NA,
    romantic_intent = NA,
    planning = NA,
    physical_focus = NA
  )|> # binary columns for each code
  write_csv(file = "../sentiment_codes_empty.csv")

filled_codes <- read_csv("data/sentiment_codes_filled.csv")

# joins the manually filled codes with the clean tbl and writes a csv
filled_codes|>
  select(-why)|>
  left_join(clean_tbl, by = "id")|>
  select(id,class,why,everything())|>
  write_csv(file = "../clean_NCMO_data.csv")
  

data <- read_csv("../clean_NCMO_data.csv")

data|>
  str()

data|>
  head(n = 10)

















