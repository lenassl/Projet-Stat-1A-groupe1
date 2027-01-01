#  un script qui permet d'afficher les questions associées aux colonnes d'un dataframe 

# fonctions pour créer un vecteur qui contient toutes les questions 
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
  for (i in 1:38){
    questions[i] <-  label(df, i)
  }
  return(questions)
}

q_df <- vec_question(df)

print(q_df)

# créer un vecteur et renommer pisa_wb
replacement <- seq(01,38, 1) #vecteur de 1 à 38 
?colnames
colnames(pisa_wb) <- replacement

print_label <- function(df, x){
  result <- attr(df[[x]], which = "label")
  print(result)
}


