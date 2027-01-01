#  un script qui permet d'afficher les questions associées aux colonnes d'un dataframe 

# fonctions pour créer un vecteur qui contient toutes les questions : 
# comment l'utiliser ? 
# 1) Exécuter la fonction label pour qu'elle apparaisse dans l'environnement
# 2) Idem avec la fonction vec_question
# 3) et voilà, mtn on peut faire dans la console par exemple la commande : 
#     "print(vec_question(<mondataframe>))" et le résultat s'affihce : youpi ! 
#en morceaux : 
label <- function(df, x){
  result <- attr(df[[x]], which = "label")
  return(result)
}

vec_question <- function(df){
  x <- ncol(df)
  replacement<-seq(1,x, 1)
  prev_names <- colnames(df)
  colnames(df)<-replacement
  questions <- c()
  for (i in 1:x){
    questions[i] <-  paste(label(df, i), prev_names[i], sep = "_")
  }
  return(questions)
}


#juste imprimer le label 
print_label <- function(df, x){
  result <- attr(df[[x]], which = "label")
  print(result)
}
#attention, quand on appelle cette fonction il faut mettre des guillements. Exemple : 
print_label(pisa_wb, '2')

