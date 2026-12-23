unique(pisa$CNT)

pisa_fr <- pisa %>%
  filter(CNT == "FRA")

saveRDS(pisa_fr, "pisa_fr.rds")