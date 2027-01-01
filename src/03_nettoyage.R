unique(pisa$CNT)

pisa_fr <- pisa |> 
  filter(CNT == "FRA")

saveRDS(pisa_fr, "pisa_fr.rds")

pisa_perf <- pisa_fr |> 
  select(starts_with("PV"))
pisa_wb <- pisa_fr |> 
  select(starts_with("WB")) |> 
  select(where(~ !all(is.na(.x))))
pisa_belong <- pisa_fr |> 
  select(starts_with("ST034"), BELONG)

pisa_wb1 <-pisa_wb |> 
  select(starts_with(c("WB165","WB166","WB167","WB168","WB171","WB176","WB177")))