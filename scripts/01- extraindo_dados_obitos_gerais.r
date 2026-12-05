# install.packages('microdatasus')
library(microdatasus)
library(tidyverse)


?microdatasus
#Puxando dados de obitos do datasus




# Selecionando os municipios dos Yanomamis 
municipios <- c("140005", "140002", "140020", "140028", "140030", "130040", "130360", "130380") 


# baixand os dados de 1996 até 2025

df <- fetch_datasus(
  year_start = 1996, 
  year_end = 2025,
  uf = c("RR", "AM"), information_system = "SIM-DO"
) |> 
  process_sim()


#Filtrando para os dados que interessam 

df_filtro <- df |>
  filter(RACACOR == "Indígena", CODMUNRES %in% municipios) |>
  mutate(ANO = format(as.Date(DTOBITO), "%Y"))


write.csv(df_filtro, "obitos_gerais_yanomami.csv", row.names = FALSE)



