clean_data <- function(data){
  
  data %>%
    mutate(
      
      e4_f = factor(e4,
                    levels=c(0,1),
                    labels=c("No E4","E4")),
      
      ever_smoked_f = factor(ever_smoked,
                             levels=c(0,1),
                             labels=c("Never Smoked","Smoked")),
      
      hypertension_f = factor(diag_hypertension,
                              levels=c(0,1),
                              labels=c("No Hypertension","Hypertension")),
      
      diabetes_f = factor(diag_diabetes,
                          levels=c(0,1),
                          labels=c("No Diabetes","Diabetes")),
      
      cancer_f = factor(cancer_ever,
                        levels=c(0,1),
                        labels=c("No Cancer","Cancer")),
      
      ht_f = factor(ht_ever,
                    levels=c(0,1),
                    labels=c("Never HT","HT Ever")),
      
      depression_f = factor(diag_depression,
                            levels=c(0,1),
                            labels=c("No Depression","Depression")),
      
      anxiety_f = factor(diag_anxiety,
                         levels=c(0,1),
                         labels=c("No Anxiety","Anxiety"))
    )
}