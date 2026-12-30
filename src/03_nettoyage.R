unique(pisa$CNT)

pisa_fr <- pisa %>%
  filter(CNT == "FRA")

saveRDS(pisa_fr, "pisa_fr.rds")

pisa_perf <-pisa_fr %>%
  select(starts_with("PV"))
pisa_wb <-pisa_fr %>%
  select(starts_with("WB")) %>%
  select(where(~ !all(is.na(.x))))
pisa_belong <- pisa_fr %>%
  select(starts_with("ST034"), BELONG)

plot(Lc(pisa_perf$PV1MATH)) # Courbe de Lorenz pour les résultats en maths
plot(Lc(pisa_wb$WB156Q01HA)) # Courbe de Lorenz pour le nombre d'amis proches
plot(Lc(pisa_belong$ST034Q03TA)) # Courbe de Lorenz pour le sentiment d'appartenance
# On remarque que la courbe de Lorenz est un outil inutile dans le cadre de l'éude du bien-être
# car il n'a aucune signification... (tristre)