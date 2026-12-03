library(tidyverse)

df <- read_csv2('data/raw/desmatamento_amazonia legal.csv')

glimpse(df)

df|>
  group_by(uf) |>
  summarize(`area km²` = sum(`area km²`)) |>
  ggplot(aes(
    x = uf,
    y = `area km²`
)) +
  geom_col()

#desmatamento ao passar dos anos (areas acumuladas)


df |>
  group_by(year) |>
  summarise(`area km²` = sum(`area km²`)) |> 
  ggplot(aes(
    x = year, y = `area km²`
  )) +
  geom_line() +
  theme_linedraw()

