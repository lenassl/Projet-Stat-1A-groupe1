#regarder ce qu'il se passe côté bien-être 

#on va essayer de garder que les variables qui concernent le bien-être *à l'école*. 

#sous-titres des colonnes :
#pour une colonne : 
attr(pisa_wb$WB156Q01HA, which = "label")

#pour l'ensemble des colonnes : 
# mes trucs fonctionnent pas sobsob
exhib_attr <- function(dataframe, i){
  result <- attr(dataframe[i])
}

sapply(pisa_wb, attr(pisa_wb, which = "label"))
summary(pisa_wb$WB156Q01HA)

#tester des trucs
pisa_wb$WB156Q01HA
class(pisa_wb$WB156Q01HA)

test = pisa_wb[,1]
class(test)

