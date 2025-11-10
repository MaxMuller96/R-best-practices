library(here)
library(tidyverse)

some_flights_raw<-read_csv(here("exercises","data","flight_subset_2013.csv")) #use read_csv in readr to read a file for more flexibility
# Use tidyverse with piping ####
some_flights <- some_flights_raw |> 
  mutate(across(where(is.character),as.factor)) |> #Take all columns where the column is a character and change it to factors
  select(where(is.factor)) # select the columns that are a factor
some_flights |> 
  mutate(month_name=month.name[month]) |> 
  select(month_name,month)
# Loops in tidyverse ####
some_flights |> 
  mutate(dep_delay_cat=ifelse(is.na(dep_delay),NA,"We have a value")) |> 
  slice_sample(n=5,by=dep_delay_cat) |> # only show 5 values
  select(starts_with("dep_delay"))
# Multiple loops ####
some_flights |> 
  mutate(dep_delay_cat=case_when( #use case_when for loops
    is.na(dep_delay) ~ NA,
    dep_delay < -30 ~ "Early",
    dep_delay < 30 ~ "Kind of on time",
    TRUE~"Late"
    ) |> as.factor()
  )
# Another way to do this with across function ####
some_flights |> 
  mutate(
    across(ends_with("delay"),
    ~case_when( #use case_when for loops
    is.na(.x) ~ NA, #.x is the return from across
    .x < -30 ~ "Early",
    .x < 30 ~ "Kind of on time",
    TRUE~"Late"
  ) |> as.factor(levels = c("Early","Kind of on time", "Late")),
  .names="{.col}_cat"
  ))
some_flights |> 
  select(month, month_name, dep_delay, dep_delay_cat)
write.csv(some_flights,file="output")
# Input/Output ####
# saveRDS()/loadRDS() can save a single object that you can name if you open it (recommended)
# Literate programming: rmarkdown, bookdown, Quarto --> easily to read, but takes a long time to render if you have a long code
