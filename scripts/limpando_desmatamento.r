library(tidyverse)

#desliga a notacao cientifica (mostra os numeros por extenso)
options(scipen = 999)

#desmatamento em territorio indigena
#desmatamento por area, em hectares

desmat <- read.csv("data/raw/desmatamento_anual_territorio_indigena.csv")


glimpse(desmat)
colnames(desmat)


#limpando

desmat_limpo <- desmat |>
  select(16:54) |>
  # os numeros estao como chr com virgula decimal (ex: "13,4012")
  # -> troca "," por "." e converte para double
  mutate(across(where(is.character), ~ as.numeric(str_replace_all(.x, ",", ".")))) |>
glimpse()

#substituindo o df original pelas colunas convertidas

desmat_final <- desmat |>
  select(-all_of(names(desmat_limpo))) |>  # remove as colunas antigas (chr)
  bind_cols(desmat_limpo)                  # cola as versoes double no lugar

glimpse(desmat_final)


