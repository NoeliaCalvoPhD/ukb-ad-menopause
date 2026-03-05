library(targets)
library(tarchetypes)

source("R/functions.R")
source("R/data_cleaning.R")

tar_option_set(
  packages = c(
    "tidyverse",
    "data.table",
    "logistf",
    "car",
    "psych",
    "e1071",
    "ggpubr",
    "sjPlot",
    "table1",
    "Hmisc",
    "DescTools",
    "fastDummies",
    "chisq.posthoc.test"
  )
)

list(
  
  # LOAD DATA
  tar_target(
    raw_data,
    fread("data/raw/ukb_data_jun_04_2023.csv")
  ),
  
  # CLEAN DATA
  tar_target(
    ukb_data,
    clean_data(raw_data)
  ),
  
  # DESCRIPTIVE STATS
  tar_target(
    age_anova,
    run_anova(ukb_data, "age_at_recruitment")
  ),
  
  tar_target(
    edu_anova,
    run_anova(ukb_data, "edu_years")
  ),
  
  tar_target(
    meno_anova,
    run_anova(ukb_data, "meno_age")
  ),
  
  tar_target(
    bmi_anova,
    run_anova(ukb_data, "bmi")
  ),
  
  # CHI SQUARE TESTS
  tar_target(
    cancer_chisq,
    run_chisq(ukb_data, "cancer_ever")
  ),
  
  tar_target(
    ht_chisq,
    run_chisq(ukb_data, "ht_ever")
  ),
  
  tar_target(
    e4_chisq,
    run_chisq(ukb_data, "e4")
  ),
  
  tar_target(
    smoke_chisq,
    run_chisq(ukb_data, "ever_smoked")
  ),
  
  tar_target(
    diabetes_chisq,
    run_chisq(ukb_data, "diag_diabetes")
  ),
  
  tar_target(
    hypertension_chisq,
    run_chisq(ukb_data, "diag_hypertension")
  ),
  
  # MODELS
  tar_target(
    combined_model,
    fit_combined_model(ukb_data)
  ),
  
  tar_target(
    bo_model,
    fit_bo_model(ukb_data)
  ),
  
  tar_target(
    sm_model,
    fit_sm_model(ukb_data)
  ),
  
  # PLOTS
  tar_target(
    combined_plot,
    plot_or(
      combined_model,
      c("BO Group","APOE4","HT Ever","Years of Education","Age","Age at Menopause"),
      "AD risk for combined menopause types"
    )
  ),
  
  tar_target(
    bo_plot,
    plot_or(
      bo_model,
      c("APOE4","HT Ever","Years of Education","Age","Age at BO"),
      "AD risk for BO group"
    )
  ),
  
  tar_target(
    sm_plot,
    plot_or(
      sm_model,
      c("APOE4","HT Ever","Years of Education","Age","Age at SM"),
      "AD risk for SM group"
    )
  ),
  
  # FINAL FIGURE
  tar_target(
    figure1,
    ggarrange(combined_plot, bo_plot, sm_plot,
              labels = c("A","B","C"),
              ncol = 3)
  ),
  
  tar_target(
    save_figure,
    ggsave(
      "output/figures/figure1.png",
      figure1,
      width = 12,
      height = 4
    )
  )
  
)