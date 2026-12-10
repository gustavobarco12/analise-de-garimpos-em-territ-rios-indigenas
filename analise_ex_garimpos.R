library(tidyverse)

garimpos <- read_rds("data/processed/mineracao_yanomami.rds") #importando em rds para garantir que as colunas estão no formato certo

head(garimpos, 5)
view(garimpos)


summary(garimpos)


garimpos |>
  group_by(ano, area_em_hectares) |>
  count(municipality)


#anos que tiveram mais mineração

garimpos |>
  group_by(ano) |>
  summarise(area_max = sum(area_em_hectares)) |> ungroup() |>
  arrange(desc(area_max))


# não há muitos registros da amazonia 