library(tidyverse)

obitos <- read_rds('data/processed/obitos_tratados.rds')

head(obitos)

obitos |>
  group_by(ano) |>
  count(ano, sort = TRUE)
