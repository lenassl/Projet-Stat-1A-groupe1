unique(pisa$CNT)

pisa_fr <- pisa %>%
  filter(CNT == "FRA")