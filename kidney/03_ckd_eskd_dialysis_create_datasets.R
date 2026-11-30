### Make new CKD and ESKD data sets with new definitions
### Author: Bryn Crandles
### R version: 4.0.5
### Date: Jan 2023


rm(list = ls())
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")
library(dplyr)

pano <- read.csv("R:/bcrandles-15-180/Data-Transfers/Panorama/panorama_final.csv")
### data set of reported FBI with pathogens related to kidney outcomes
pano.kidney.FBI <- pano[pano$SURV_CONDITION %in% c("Campylobacter Infection",
                                                   "Hepatitis A",
                                                   "Salmonella Infection",
                                                   "Paratyphoid Fever",
                                                   "Typhoid Fever",
                                                   "Escherichia coli Infection (shiga-toxigenic)",
                                                   "Yersinia infection",
                                                   "Shigella Infection"), ]

### Read in data sets with hospital and phys visits with codes for kidney outcomes
#hosp.kidney <- read.csv("R:/bcrandles-15-180/Revised-CKD-Analysis/Data/hosp_coh1_kidney_flag.csv")
#hosp.kidney.new <- read.csv("R:/bcrandles-15-180/Revised-CKD-Analysis/Data/hosp_coh1_kidney_flag_jan_2023.csv")
#hosp.kidney.new.1 <- read.csv("R:/bcrandles-15-180/Revised-CKD-Analysis/Data/hosp_coh1_kidney_flag_jan_2023_test_N18.csv")

hosp.kidney <- read.csv("R:/bcrandles-15-180/Revised-CKD-Analysis/Data/hosp_coh1_kidney_flag_jan_2023.csv")



length(which(!(hosp.kidney.new$STUDYID %in% hosp.kidney$STUDYID)))
length(which(!(hosp.kidney.new.1$STUDYID %in% hosp.kidney$STUDYID)))


#msp.kidney <- read.csv("R:/bcrandles-15-180/Revised-CKD-Analysis/Data/msp_coh1_kidney_flag.csv")
#msp.kidney.new <- read.csv("R:/bcrandles-15-180/Revised-CKD-Analysis/Data/msp_coh1_kidney_flag_jan_2023.csv")
msp.kidney <- read.csv("R:/bcrandles-15-180/Revised-CKD-Analysis/Data/msp_coh1_kidney_flag_jan_2023.csv")
msp.kidney.with.585 <- read.csv("R:/bcrandles-15-180/Revised-CKD-Analysis/Data/msp_coh1_kidney_flag_jan_2023_585.csv")

### duplicate for data sets with old CKD and ESKD definitions which only used hospitalizations 
hosp.kidney.1 <- hosp.kidney

### assign source variable 
hosp.kidney$source <- 1
msp.kidney$source <- 2
msp.kidney.with.585$source <- 2

### add flags to hosp data that are in MSP  for merging rows
hosp.kidney$dia_flag <- 0
hosp.kidney$pot_hus_flag <- 0
hosp.kidney$msp_eskd_flag <- 0

### Rename variables - hosp_eskd means at hospital visit with code N18.5, msp_eskd means physician visit with code 585.5
colnames(hosp.kidney)[which(colnames(hosp.kidney) == "STUDYID")] <- "studyid"
colnames(hosp.kidney)[which(colnames(hosp.kidney) == "eskd_flag")] <- "hosp_eskd_flag"
colnames(msp.kidney)[which(colnames(msp.kidney) == "eskd_flag")] <- "msp_eskd_flag"
colnames(msp.kidney.with.585)[which(colnames(msp.kidney.with.585) == "eskd_flag")] <- "msp_eskd_flag"

### add flags to MSP data that are in hosp for mergin rows
msp.kidney$trans_flag <- 0
msp.kidney$hus_flag <- 0
msp.kidney$hosp_eskd_flag <- 0

### add flags to MSP data that are in hosp for mergin rows
msp.kidney.with.585$trans_flag <- 0
msp.kidney.with.585$hus_flag <- 0
msp.kidney.with.585$hosp_eskd_flag <- 0


### select necessary variables: studyid,source, date, kidney flags
hosp.kidney <- select(hosp.kidney, studyid, source, ADDATE, aki_flag, hus_flag, pot_hus_flag, ckd_flag, hosp_eskd_flag, msp_eskd_flag, dia_flag, trans_flag)
msp.kidney <- select(msp.kidney, studyid, source, date, aki_flag, hus_flag, pot_hus_flag, ckd_flag, hosp_eskd_flag, msp_eskd_flag, dia_flag, trans_flag)
msp.kidney.with.585 <- select(msp.kidney.with.585, studyid, source, date, aki_flag, hus_flag, pot_hus_flag, ckd_flag, hosp_eskd_flag, msp_eskd_flag, dia_flag, trans_flag)

### change date name for MSP data to match hospital data 
# colnames(hosp.kidney)[which(colnames(hosp.kidney) == "ADDATE")] <- "date"
colnames(msp.kidney)[which(colnames(msp.kidney) == "date")] <- "ADDATE"
colnames(msp.kidney.with.585)[which(colnames(msp.kidney.with.585) == "date")] <- "ADDATE"

### combine hospital and msp data
hosp.msp.kidney <- rbind(hosp.kidney, msp.kidney)
# order by study id, then by date
hosp.msp.kidney <- hosp.msp.kidney[order(hosp.msp.kidney$studyid, hosp.msp.kidney$ADDATE), ]

### combine hospital and msp data
hosp.msp.kidney.with.585 <- rbind(hosp.kidney, msp.kidney.with.585)
# order by study id, then by date
hosp.msp.kidney.with.585 <- hosp.msp.kidney.with.585[order(hosp.msp.kidney.with.585$studyid, hosp.msp.kidney.with.585$ADDATE), ]


### find all visits with code for CKD
coh1.ckd <- hosp.msp.kidney[hosp.msp.kidney$ckd_flag == 1, ]


coh1.ckd.with.585 <- hosp.msp.kidney.with.585[hosp.msp.kidney.with.585$ckd_flag == 1, ]

### find all visits with code for ESKD
coh1.eskd <- hosp.msp.kidney[which(hosp.msp.kidney$msp_eskd_flag == 1 | hosp.msp.kidney$hosp_eskd_flag == 1), ]

### for old analysis and checking numbers - definitions of CKD and ESKD only used hospital data, CKD: hosp visit with code N18.9, ESKD: hosp visit with code N18.5
coh1.ckd.only.hosp <- hosp.kidney.1[hosp.kidney.1$ckd_flag == 1, ]
coh1.eskd.only.hosp <- hosp.kidney.1[hosp.kidney.1$eskd_flag == 1, ]

### find all visits with fee items for dialysis
coh1.dia <- msp.kidney[msp.kidney$dia_flag == 1, ]


### find all visits for kidney transplant
coh1.kt <- hosp.msp.kidney[hosp.msp.kidney$trans_flag == 1, ]


### save data sets
#write.csv(coh1.ckd.only.hosp, "Data//coh1_hosp_ckd_jan_2023.csv")
write.csv(coh1.ckd, "Data//coh1_ckd_jan_2023.csv")
#write.csv(coh1.eskd.only.hosp, "Data//coh1_hosp_eskd.csv")
write.csv(coh1.eskd, "Data//coh1_eskd_jan_2023.csv")
write.csv(coh1.dia, "Data//coh1_dia_jan_2023.csv")


write.csv(coh1.ckd.with.585, "Data//coh1_ckd_jan_2023_with_585.csv")


