#install.packages('here')
#install.packages('janitor')
library(dplyr)
library(here)
library(janitor)
library(forcats)
?here

#apenas testando a biblioteca here

# Verificando a base de dados Obitos 
obitos <- read.csv(here('data', 'raw', 'obitos_gerais_yanomami.csv'))

glimpse(obitos)
#muitas colunas, talvez seja melhor reduzir 

#verificando nas 

colSums(is.na(obitos))


# reduzindo colunas 

df_redu <- obitos |>
 select(
  where(~sum(is.na(.x)) < 8000 )
)


#verificando mais nAs
colSums(is.na(df_redu))


str(df_redu)

#reduzindo mais colunas. Removendo informações burocráticas do sistema datasus
df_redu <- df_redu |>
  select(
    -(NUMEROLOTE:ATESTADO), 
    -ORIGEM,
    -DIFDATA,
    -munResStatus,
    -munResTipo,
    -ATESTADO,
    -ATESTANTE
  )

#Tratando colunas 

##Convertendo 
df1 <- clean_names(df_redu)

glimpse(df1)


df1 |>
  mutate(s = factor(esc)) |>
  count(s)


#convertendo em factores
df1 <- df1 |>
  mutate(
    sexo = factor(sexo),
    mun_res_nome = factor(mun_res_nome), 
    mun_res_uf = factor(mun_res_uf),
    assistmed = factor(assistmed),
    lococor = factor(lococor),
    esc = factor(esc)

  ) |>
  glimpse()


#Exportando o csv
write.csv(
  df1,
  here('data', 'processed', 'obitos_tratados.csv'),row.names = FALSE)

#exportando rds 
saveRDS(df1, "data/processed/obitos_tratados.rds")