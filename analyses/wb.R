#regarder ce qu'il se passe côté bien-être 

#on va essayer de garder que les variables qui concernent le bien-être *à l'école*. 

#sous-titres des colonnes :
#pour une colonne :


attr(pisa_wb$WB156Q01HA, which = "label")

#pour l'ensemble des colonnes : (attention: la fonction utilisée a été définie dans outils donc bien penser à l'avoir
#mise dans l'environnement pour que ça tourne )
print(vec_question(pisa_wb))

