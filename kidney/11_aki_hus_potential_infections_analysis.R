### Purpose: This code calculates the number of "potential enteric infections" (and the number of individuals) in the 0-90 days prior to AKI, and
### in the 1-45 days prior to HUS, both for those with 1 of 8 established FBI in the causal windows, and for those without any FBI (est. or other)
### in the causal windows
### Author: Bryn Crandles
### R version: 4.0.5
### Date: Nov 2022


rm(list = ls())
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")
library(dplyr)

### Load potential exposure visits
### Old data set to recreate numbers from June 2022 presentation
#pot.exp <- read.csv("/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/test_potexp_new_visits.csv")[, -1]
### New data set
pot.exp <- read.csv("/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")[ , -1]
pot.exp.2 <- read.csv("/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_2023-06-14.csv")[ ,-1]

### Load AKI and HUS, format HUS date, select necessary variables
aki <- read.csv("Data/aki2.csv") 
colnames(aki)[which(colnames(aki) == "STUDYID")] <- "studyid"
pano.est.aki.causal <- read.csv("Data/pano_AKI_causal_window.csv")
hus <- read.csv("Data/hus2.csv")
hus$Hus_date <- paste("20", hus$Hus_date, sep = "")
hus$Hus_date <- as.Date(hus$Hus_date)
aki <- select(aki, studyid, aki_date)
hus <- select(hus, studyid, Hus_date)

### Load panorama data, format date, select necessary variables
pano <- read.csv("R:/bcrandles-15-180/Data-Transfers/Panorama/panorama_final.csv")
pano$onset_data_estimate <- as.Date(pano$onset_data_estimate, tryFormats = "%m/%d/%y")
pano <- select(pano, studyid, sex, cohort, onset_data_estimate, onset_age, SURV_CONDITION)

### Join panorama data to AKI and HUS
pano.aki <- left_join(aki, pano, by = "studyid")
pano.hus <- left_join(hus, pano, by = "studyid")

### Calculate times from FBI to sequelae
pano.aki$time_from_FBI_to_AKI <- as.Date(pano.aki$aki_date) - as.Date(pano.aki$onset_data_estimate)
pano.hus$time_from_FBI_to_HUS <- as.Date(pano.hus$Hus_date) - as.Date(pano.hus$onset_data_estimate)

### Those with AKI in causal window
pano.aki.causal <- pano.aki[which(pano.aki$time_from_FBI_to_AKI >= 0 & pano.aki$time_from_FBI_to_AKI <= 90), ]
length(unique(pano.aki.causal$studyid))
### Remove duplicated AKI 
pano.aki.causal <- pano.aki.causal[-which(duplicated(pano.aki.causal$studyid)) , ]

### Those with HUS in causal window
pano.hus.causal <- pano.hus[which(pano.hus$time_from_FBI_to_HUS >= 1 & pano.hus$time_from_FBI_to_HUS <= 45), ]

### remove AKI cases that have FBI in the 0-90 days prior
ind <- numeric(nrow(pano.aki.causal))
for(i in 1:nrow(pano.aki.causal)){
  ind[i] <- which(aki$studyid == pano.aki.causal$studyid[i] & aki$aki_date == pano.aki.causal$aki_date[i])
  
}
aki.1 <- aki[-ind, ]

### Join potential FBIs to AKI data
pot.exp.aki <- left_join(aki.1, pot.exp, by = "studyid")
### Calculate time to AKI
pot.exp.aki$time_from_visit_to_AKI <-  as.Date(pot.exp.aki$aki_date) - as.Date(pot.exp.aki$date)

pot.exp.aki.2 <- left_join(aki.1, pot.exp.2, by = "studyid")
pot.exp.aki.2$time_from_visit_to_AKI <- as.Date(pot.exp.aki.2$aki_date) - as.Date(pot.exp.aki.2$date)


### AKI visits with potential FBI in the 0-90 days prior
length(which(pot.exp.aki$time_from_visit_to_AKI >= 0 & pot.exp.aki$time_from_visit_to_AKI <= 90))
pot.exp.aki.causal <- pot.exp.aki[which(pot.exp.aki$time_from_visit_to_AKI >= 0 & pot.exp.aki$time_from_visit_to_AKI <= 90), ]

length(which(pot.exp.aki.2$time_from_visit_to_AKI >=0 & pot.exp.aki.2$time_from_visit_to_AKI <= 90))

### double check that no AKI visits are counted twice

pot.exp.aki.causal$flag <- 0
for(i in 2:nrow(pot.exp.aki.causal)){
  if(pot.exp.aki.causal$studyid[i] == pot.exp.aki.causal$studyid[i - 1] & pot.exp.aki.causal$aki_date[i] == pot.exp.aki.causal$aki_date[i - 1]){
    pot.exp.aki.causal$flag[i] <- 1
    pot.exp.aki.causal$aki_date[i] <- pot.exp.aki.causal$aki_date[i - 1]
  }
}
any(pot.exp.aki.causal$flag == 1)

### Who has established FBI with AKI in causal window, and also has another potential exposure with AKI in causal window
pot.exp.aki.causal$studyid[which(pot.exp.aki.causal$studyid %in% pano.est.aki.causal$studyid)]
length(pot.exp.aki.causal$studyid[which(pot.exp.aki.causal$studyid %in% pano.est.aki.causal$studyid)])

### Number of individuals with potential exposures and AKI following in the 0-90 days after
length(unique(pot.exp.aki.causal$studyid))

### How many are hospital visits for enteric infections, and how many are physician visits
table(pot.exp.aki.causal$source)

### How many of the hospital visits are the same visit as for AKI
pot.exp.aki.causal.hosp <- pot.exp.aki.causal %>% filter(source == 1)
length(which(pot.exp.aki.causal.hosp$aki_date == pot.exp.aki.causal.hosp$date))


### Do the same thing for HUS

### remove HUS cases that have FBI in the 1-45 days prior
ind <- numeric(nrow(pano.hus.causal))
for(i in 1:nrow(pano.hus.causal)){
  ind[i] <- which(hus$studyid == pano.hus.causal$studyid[i] & hus$Hus_date == pano.hus.causal$Hus_date[i])
  
}
hus.1 <- hus[-ind, ]

### Join potential FBIs to HUS data
pot.exp.hus <- left_join(hus.1, pot.exp, by = "studyid")
### Calculate time to HUS
pot.exp.hus$time_from_visit_to_HUS <-  as.Date(pot.exp.hus$Hus_date) - as.Date(pot.exp.hus$date)

### HUS visits with potential FBI in the 1-45 days prior
length(which(pot.exp.hus$time_from_visit_to_HUS >= 1 & pot.exp.hus$time_from_visit_to_HUS <= 45))
pot.exp.hus.causal <- pot.exp.hus[which(pot.exp.hus$time_from_visit_to_HUS >= 1 & pot.exp.hus$time_from_visit_to_HUS <= 45), ]

### Who has established FBI with HUS in causal window, and also has another potential exposure with HUS in causal window
pot.exp.hus.causal$studyid[which(pot.exp.hus.causal$studyid %in% pano.hus.causal$studyid)]

### Number of individuals with potential exposures and HUS following in the 1-45 days after
length(unique(pot.exp.hus.causal$studyid))

### How many are hospital visits for enteric infections, and how many are physician visits
table(pot.exp.hus.causal$source)



