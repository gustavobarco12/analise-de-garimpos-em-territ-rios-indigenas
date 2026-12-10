library(tidyverse)
library(janitor)

options(scipen = 999, digits = 6) 

mineracao <- read.csv('data/raw/mineracao_area.csv')


head(mineracao, 5)

glimpse(mineracao)


# removendo a letra y dos anos 
mineracao <- mineracao %>%
  rename_with(~ str_remove(., "^y"), starts_with("y"))

#filtrando para municipios dos Yanomamis 

municipios <- c('Alto Alegre', 'Amajari','Caracaraí','Iracema','Mucajaí', 
'Barcelos','Santa Isabel do Rio Negro','São Gabriel da Cachoeira')
df_filtro <- mineracao |>
  filter(MUNICIPALITY %in% municipios)


#a base de dados não cobre dois municipios do Amazonas  : 
# Barcelo e Santa Isabel do Rio Negro 


# O fato dos municipios se repetirem é porque a base vem organizada por tipo de substancia coletada
glimpse(df_filtro)



# Tratando colunas

# Colocando os anos como linhas. Assim ficará mais facil para fazer os graficos
# Trocando o a virgula por ponto 

df_teste <- df_filtro |>
  pivot_longer(
    cols = 13:53,
    names_to = "ano",
    values_to = "area_em_hectares"
  ) |>
  mutate(
    ano = as.integer(ano),
     area_em_hectares = parse_number(area_em_hectares, locale = locale(decimal_mark = ","))
  ) 


glimpse(df_teste)

df_teste >
    mutate(s = factor(MUNICIPALITY)) |>
  count(s)


df_limpo <- df_teste |>
  mutate(
    MUNICIPALITY = factor(MUNICIPALITY),
    CLASS_NAME = factor(CLASS_NAME),
    CLASS_LEVEL_1 = factor(CLASS_LEVEL_1),
    CLASS_LEVEL_2 = factor(CLASS_LEVEL_2)
  )



df_limpo <- clean_names(df_limpo)

df_limpo <- df_limpo |>
  rename(
    substancia_minerada = 'class_name',
    estado_superficie = 'class_level_2',
    tipo_mineracao = 'class_level_1') 

write.csv(df_limpo, 'mineracao_yanomami.csv' )
saveRDS(df_limpo, "data/processed/mineracao_yanomami.rds")
