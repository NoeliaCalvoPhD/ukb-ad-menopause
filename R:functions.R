library(tidyverse)
library(logistf)
library(car)

run_anova <- function(data, var){
  
  formula <- as.formula(paste(var, "~ group_by_ad_icd"))
  
  model <- aov(formula, data=data)
  
  list(
    anova = Anova(model, type="III"),
    tukey = TukeyHSD(model)
  )
}

run_chisq <- function(data, var){
  
  tab <- table(data$group_by_ad_icd, data[[var]])
  
  test <- chisq.test(tab, correct=FALSE)
  
  list(
    test = test,
    residuals = round(test$residuals,3)
  )
}

fit_combined_model <- function(data){
  
  logistf(
    ad_icd ~ group_dummy + e4 + ht_ever +
      edu_years + age_at_recruitment + meno_age,
    data = data,
    firth = TRUE
  )
  
}

fit_bo_model <- function(data){
  
  logistf(
    ad_icd ~ e4 + ht_ever +
      edu_years + age_at_recruitment + meno_age,
    data = data %>% filter(group == "BO"),
    firth = TRUE
  )
  
}

fit_sm_model <- function(data){
  
  logistf(
    ad_icd ~ e4 + ht_ever +
      edu_years + age_at_recruitment + meno_age,
    data = data %>% filter(group == "SM"),
    firth = TRUE
  )
  
}

plot_or <- function(model, labels, title){
  
  df <- data.frame(
    odds = exp(coef(model)),
    exp(confint(model))
  )
  
  df <- df[-1,]
  
  colnames(df) <- c("odds","lower","upper")
  
  df$labels <- labels
  
  ggplot(df, aes(x = odds, y = labels)) +
    geom_vline(xintercept = 1, linetype="dashed") +
    geom_errorbarh(aes(xmin=lower, xmax=upper), height=.2) +
    geom_point(size=3) +
    coord_trans(x="log10") +
    theme_minimal() +
    xlab("Odds ratios (log scale)") +
    ylab("") +
    ggtitle(title)
}