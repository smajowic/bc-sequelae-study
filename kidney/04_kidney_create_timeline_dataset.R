### Purpose: Create data set of "kidney timeline" for each person in panorama with one of 8 established FBI -- UPDATED JAN 2023
### Updates include changing CKD and dialysis definitions
### New CKD definition: >= 1 hospitalization with code N18.1, N18.2, N18.3, N18.4, or N18.9 or >= 1 physician visit with code 585.1, 585.2, 585.3, 585.4, OR 585.9
### Author: Bryn Crandles
### R version: 4.0.5
### Date: January 2023

rm(list = ls())
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")
library(dplyr)

### Load and clean AKI and HUS datasets from Ben 
aki <- read.csv("Data/aki2.csv") 
hus <- read.csv("Data/hus2.csv")

### AKI data cleaning
### select only cohort 1
aki <- aki[which(aki$cohort == 1), ]
aki <- select(aki, "STUDYID", "aki_date", "sequela")
#aki <- aki[ , c(1,4,5)]  ### Bryn - study ID, date of AKI, sequelae variable indicating AKI
colnames(aki) <- c("studyid","date","sequela")
aki$date <- as.Date(aki$date)
### Bryn - Order in ascending order in terms of study id, and then arrange rows of each study id by date
aki <- aki[order(aki$studyid, aki$date), ]
aki$source <- 1 ### Indicate that the AKI diagnosis comes from hospital records

### HUS data cleaning
### select only cohort 1
hus <- hus[which(hus$cohort == 1), ]
hus <- select(hus, "studyid", "Hus_date", "sequela", "source")
colnames(hus) <- c("studyid","date","sequela","source")
hus$date <- paste("20", hus$date, sep = "")
hus$date <- as.Date(hus$date)
hus <- hus[order(hus$studyid, hus$date), ] ### Order in the same way as AKI
hus$source <- ifelse(hus$source == "hos", 1, 2) ### If the source was hospital record, then set source = 1, else set source = 2


### AKI - keep only events that occur more than 365 days after
aki$flag <- 0
for (i in 2:nrow(aki)){
  #flag if aki happen within 0 to 365 days from the previous aki for the same person
  if (aki$studyid[i] == aki$studyid[i - 1] & aki$date[i] - aki$date[i - 1] <= 365){
    aki$flag[i] <- 1
  }
}
#drop the flagged events
aki <- aki[which(aki$flag == 0),]


### HUS - keep only first events
#Keep incidence HUS events
### HUS cannot reoccur
hus <- hus[order(hus$studyid, hus$date),]
hus$flag <- 0
for (i in 2:nrow(hus)){
  #flag if hus happens to the same person 
  if (hus$studyid[i] == hus$studyid[i - 1]){
    hus$flag[i] <- 1
  }
}
#drop the flagged events
hus <- hus[which(hus$flag == 0),]

## maximum number of AKI events and HUS events
max(table(aki$studyid))
max(table(hus$studyid))


#ckd_unique <- read.csv("Data/coh1_hosp_ckd.csv") #### Previous CKD definition
### New CKD definition as of Jan 2023: at least one hospitalization with code N18.1, N18.2, N18.3, N18.4 or N18.9, or at least one physician visit with ICD code 585.1, 585.2, 585.3, 585.4, or 585.9
ckd_unique <- read.csv("Data/coh1_ckd_jan_2023.csv")
### old ESKD definitions 
#esrd_unique <- read.csv("Data/esrd.csv") ### Ben's data set
#esrd_unique <- read.csv("Data/coh1_hosp_eskd.csv") ### My data set (will lead to the same as above)
### New ESKD definition:
eskd_unique <- read.csv("Data/coh1_eskd_jan_2023.csv")
### Kidney transplant definition hasn't changed - use Ben's data set
kt_unique <- read.csv("Data/kt.csv")
ckd <- select(ckd_unique, "ADDATE", "studyid")
eskd <- select(eskd_unique, "ADDATE", "studyid")
kt <- select(kt_unique, "ADDATE", "STUDYID")
#Format dates
ckd$ADDATE <- as.Date(ckd$ADDATE)
eskd$ADDATE <- as.Date(eskd$ADDATE)
kt$ADDATE <- as.Date(kt$ADDATE)
ckd$CKD <- 1
colnames(ckd) <- c("ckd_date","studyid","CKD")
eskd$disease <- 1
colnames(eskd) <- c("eskd_date","studyid","ESKD")
kt$KT <- 1
colnames(kt) <- c("kt_date","studyid","KT")

### Keep only the events in the study and wash-in periods
ckd <- ckd[which(ckd$ckd_date <="2014-12-31" & ckd$ckd_date >= "2003-01-01"),] ### not including wash-out period 
eskd <- eskd[which(eskd$eskd_date <="2014-12-31" & eskd$eskd_date >= "2003-01-01"),]
kt <- kt[which(kt$kt_date <= "2014-12-31" & kt$kt_date >= "2003-01-01"),]

### order by study id then by date 
ckd <- ckd[order(ckd$studyid, ckd$ckd_date),]
eskd <- eskd[order(eskd$studyid,eskd$eskd_date),]
kt <- kt[order(kt$studyid,kt$kt_date),]

### CKD is chronic thus remove repeat study ids
ckd$flag <- 0
for(i in 2:nrow(ckd)){
  ckd$flag[i] <- ifelse(ckd$studyid[i] == ckd$studyid[i - 1],1,0)
}
ckd <- ckd[which(ckd$flag==0),]

### ESKD can only happen once
eskd$flag <- 0
for(i in 2:nrow(eskd)){
  eskd$flag[i] <- ifelse(eskd$studyid[i] == eskd$studyid[i - 1], 1, 0)
}
eskd <- eskd[which(eskd$flag == 0), ]

### Kidney transplant - take the first visit only
kt$flag <- 0
for(i in 2:nrow(kt)){
  kt$flag[i] <- ifelse(kt$studyid[i] == kt$studyid[i - 1],1,0)
}
kt <- kt[which(kt$flag == 0),]
ckd <- select(ckd, - contains("flag"))
eskd <- select(eskd, - contains("flag"))
kt <- select(kt, - contains("flag"))

max(table(kt$studyid))

# FBI + AKI + HUS + CKD + ESKD + DIA + KT


#prepare the dialysis data, reformat the date, drop the duplicates
# dialysis <- read.csv("R:/working/zchen-15-180/Data/dia_msp_coh1_coh3.csv")
# dia <- dialysis %>% select("studyid", "cohort", "servdate","feeitem","dia1_flag","dia2_flag")
# dia$servdate <- as.Date(as.character(dia$servdate), "%Y%m%d")
# dia <- unique(dia)

# dia.cohort1 <- dia[which(dia$cohort == 1), ]
# length(unique(dia.cohort1$studyid))

dialysis <- read.csv("Data/coh1_dia_jan_2023.csv")
length(unique(dialysis$studyid))

### keep only first event for now 
dialysis <- dialysis[order(dialysis$studyid, dialysis$ADDATE), ]
dialysis <- dialysis[-which(duplicated(dialysis$studyid)), ]

### put AKI events into one row for each person
aki.timeline <- data.frame(studyid = unique(aki$studyid), AKI1 = numeric(length(unique(aki$studyid))), AKI2 = numeric(length(unique(aki$studyid))), 
                           AKI3 = numeric(length(unique(aki$studyid))), AKI4 = numeric(length(unique(aki$studyid))))

aki.studyid <- unique(aki$studyid)
for(i in 1:length(unique(aki$studyid))){
  aki.timeline[i, 1] <- aki.studyid[i]
  temp <- aki$date[which(aki$studyid == aki.studyid[i])]
  if(length(temp) == 1){
    aki.timeline[i, 2:5] <- c(as.character(temp), rep(NA, 3))
  } else if(length(temp) == 2){
    aki.timeline[i, 2:5] <- c(as.character(temp), rep(NA, 2))
  } else if(length(temp) == 3){
    aki.timeline[i, 2:5] <- c(as.character(temp), NA)
  } else {
    aki.timeline[i, 2:5] <- as.character(temp)
  }
}

### Test
aki.test <- logical(nrow(aki.timeline))
for(i in 1:nrow(aki.timeline)){
  temp <- aki$date[which(aki$studyid == aki.studyid[i])]
  aki.test[i] <- all(aki.timeline[i, which(!is.na(aki.timeline[i, ]))] == c(aki.studyid[i], as.character(temp)))
}
all(aki.test)


### Load panorama data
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
### Maximum number of FBI
max(table(pano.kidney.FBI$studyid))
### Format dates
pano.kidney.FBI$onset_data_estimate <- as.Date(pano.kidney.FBI$onset_data_estimate, tryFormats = c("%m/%d/%y"))

### Put FBI events into one row for each person 
pano.kidney.FBI.studyid <- unique(pano.kidney.FBI$studyid)
pano.kidney.timeline <- data.frame(studyid = pano.kidney.FBI.studyid, FBI1 = character(length(pano.kidney.FBI.studyid)), 
                                   FBI2 = character(length(pano.kidney.FBI.studyid)), FBI3 = character(length(pano.kidney.FBI.studyid)),
                                   FBI4 = character(length(pano.kidney.FBI.studyid)), FBI5 = character(length(pano.kidney.FBI.studyid)))

### Find all FBI events for each person
for(i in 1:length(pano.kidney.FBI.studyid)){
  pano.kidney.timeline[i, 1] <- pano.kidney.FBI.studyid[i]
  temp <- pano.kidney.FBI$onset_data_estimate[which(pano.kidney.FBI$studyid == pano.kidney.FBI.studyid[i])]
  if(length(temp) == 1){
    pano.kidney.timeline[i, 2:6] <- c(as.character(temp), rep(NA, 4))
  } else if(length(temp) == 2){
    pano.kidney.timeline[i, 2:6] <- c(as.character(temp), rep(NA, 3))
  } else if(length(temp) == 3){
    pano.kidney.timeline[i, 2:6] <- c(as.character(temp), rep(NA, 2))
  } else if (length(temp) == 4){
    pano.kidney.timeline[i, 2:6] <- c(as.character(temp), NA)
  } else {
    pano.kidney.timeline[i, 2:6] <- as.character(temp)
  }
}

### Test
fbi.test <- logical(nrow(pano.kidney.timeline))
for(i in 1:nrow(pano.kidney.timeline)){
  temp <- pano.kidney.FBI$onset_data_estimate[which(pano.kidney.FBI$studyid == pano.kidney.FBI.studyid[i])]
  fbi.test[i] <- all(pano.kidney.timeline[i, which(!is.na(pano.kidney.timeline[i, ]))] == c(pano.kidney.FBI.studyid[i], as.character(temp)))
}
all(fbi.test)

### Join FBI timeline to AKI timeline
kidney.timeline <- left_join(pano.kidney.timeline, aki.timeline, by = "studyid")
### Join HUS, CKD, ESKD, dialysis, and KT
hus <- select(hus, studyid, date)
colnames(hus) <- c("studyid", "HUS")
ckd <- select(ckd, studyid, ckd_date)
colnames(ckd) <- c("studyid", "CKD")
eskd <- select(eskd, studyid, eskd_date)
colnames(eskd) <- c("studyid", "ESKD")
dialysis <- select(dialysis, studyid, ADDATE)
colnames(dialysis) <- c("studyid", "DIA")
kt <- select(kt, studyid, kt_date)
colnames(kt) <- c("studyid", "KT")

kidney.timeline <- left_join(kidney.timeline, hus, by = "studyid")
kidney.timeline <- left_join(kidney.timeline, ckd, by = "studyid")
kidney.timeline <- left_join(kidney.timeline, eskd, by = "studyid")
kidney.timeline <- left_join(kidney.timeline, dialysis, by = "studyid")
kidney.timeline <- left_join(kidney.timeline, kt, by = "studyid")

kidney.timeline1 <- data.frame(studyid = kidney.timeline$studyid, event1 = character(nrow(kidney.timeline)), event2 = character(nrow(kidney.timeline)), event3 = character(nrow(kidney.timeline)), 
                               event4 = character(nrow(kidney.timeline)), event5 = character(nrow(kidney.timeline)), event6 = character(nrow(kidney.timeline)), event7 = character(nrow(kidney.timeline)), 
                               event8 = character(nrow(kidney.timeline)), event9 = character(nrow(kidney.timeline)), event10 = character(nrow(kidney.timeline)), event11 = character(nrow(kidney.timeline)), 
                               event12 = character(nrow(kidney.timeline)), event13 = character(nrow(kidney.timeline)), event14 = character(nrow(kidney.timeline)), t1 = character(nrow(kidney.timeline)), 
                               t2 = character(nrow(kidney.timeline)), t3 = character(nrow(kidney.timeline)), t4 = character(nrow(kidney.timeline)), t5 = character(nrow(kidney.timeline)), t6 = character(nrow(kidney.timeline)),
                               t7 = character(nrow(kidney.timeline)), t8 = character(nrow(kidney.timeline)), t9 = character(nrow(kidney.timeline)), t10 = character(nrow(kidney.timeline)), t11 = character(nrow(kidney.timeline)),
                               t12 = character(nrow(kidney.timeline)), t13 = character(nrow(kidney.timeline)), t14 = character(nrow(kidney.timeline)))

for(i in 1:nrow(kidney.timeline)){
  kidney.timeline1[i, 1:15] <- c(kidney.timeline[i, 1], colnames(kidney.timeline)[2:ncol(kidney.timeline)][which(!is.na(kidney.timeline[i, 2:ncol(kidney.timeline)]))][order(kidney.timeline[i, 2:ncol(kidney.timeline)][which(!is.na(kidney.timeline[i, 2:ncol(kidney.timeline)]))])], rep(NA, length(which(is.na(kidney.timeline[i, 2:ncol(kidney.timeline)])))))
  kidney.timeline1[i, 16:29] <- c(as.character.Date(kidney.timeline[i, 2:ncol(kidney.timeline)][which(!is.na(kidney.timeline[i, 2:ncol(kidney.timeline)]))][order(kidney.timeline[i, 2:ncol(kidney.timeline)][which(!is.na(kidney.timeline[i, 2:ncol(kidney.timeline)]))])]), rep(NA, length(which(is.na(kidney.timeline[i, 2:ncol(kidney.timeline)])))))
}

### Test
kidney.test <- logical(nrow(kidney.timeline1))
for(i in 1:nrow(kidney.timeline1)){
  FBI.temp <- pano.kidney.FBI$onset_data_estimate[which(pano.kidney.FBI$studyid == kidney.timeline1$studyid[i])]
  AKI.temp <- aki$date[which(aki$studyid == kidney.timeline1$studyid[i])]
  HUS.temp <- hus$HUS[which(hus$studyid == kidney.timeline1$studyid[i])]
  CKD.temp <- ckd$CKD[which(ckd$studyid == kidney.timeline1$studyid[i])]
  ESKD.temp <- eskd$ESKD[which(eskd$studyid == kidney.timeline1$studyid[i])]
  DIA.temp <- dialysis$DIA[which(dialysis$studyid == kidney.timeline1$studyid[i])]
  KT.temp <- kt$KT[which(kt$studyid == kidney.timeline1$studyid[i])]
  temp <- as.character(c(FBI.temp, AKI.temp, HUS.temp, CKD.temp, ESKD.temp, DIA.temp, KT.temp))
  temp.order <- temp[order(temp)]
  kidney.test[i] <- all(kidney.timeline1[i , 16:ncol(kidney.timeline1)][which(!is.na(kidney.timeline1[i , 16:ncol(kidney.timeline1)]))] == temp.order)
  
}
all(kidney.test)

### times between events for each person 
kidney.timeline1$t1t2 <- as.Date(kidney.timeline1$t2) - as.Date(kidney.timeline1$t1)
kidney.timeline1$t2t3 <- as.Date(kidney.timeline1$t3) - as.Date(kidney.timeline1$t2)
kidney.timeline1$t3t4 <- as.Date(kidney.timeline1$t4) - as.Date(kidney.timeline1$t3)
kidney.timeline1$t4t5 <- as.Date(kidney.timeline1$t5) - as.Date(kidney.timeline1$t4)
kidney.timeline1$t5t6 <- as.Date(kidney.timeline1$t6) - as.Date(kidney.timeline1$t5)
kidney.timeline1$t6t7 <- as.Date(kidney.timeline1$t7) - as.Date(kidney.timeline1$t6)
kidney.timeline1$t7t8 <- as.Date(kidney.timeline1$t8) - as.Date(kidney.timeline1$t7)
kidney.timeline1$t8t9 <- as.Date(kidney.timeline1$t9) - as.Date(kidney.timeline1$t8)
kidney.timeline1$t9t10 <- as.Date(kidney.timeline1$t10) - as.Date(kidney.timeline1$t9)
kidney.timeline1$t10t11 <- as.Date(kidney.timeline1$t11) - as.Date(kidney.timeline1$t10)
kidney.timeline1$t11t12 <- as.Date(kidney.timeline1$t12) - as.Date(kidney.timeline1$t11)
kidney.timeline1$t12t13 <- as.Date(kidney.timeline1$t13) - as.Date(kidney.timeline1$t12)
kidney.timeline1$t13t14 <- as.Date(kidney.timeline1$t14) - as.Date(kidney.timeline1$t13)

### attach FBIs and onset ages
kidney.timeline1$FBI1 <- NA
kidney.timeline1$FBI2 <- NA
kidney.timeline1$FBI3 <- NA
kidney.timeline1$FBI4 <- NA
kidney.timeline1$FBI5 <- NA
kidney.timeline1$FBI1_age <- NA
kidney.timeline1$FBI2_age <- NA
kidney.timeline1$FBI3_age <- NA
kidney.timeline1$FBI4_age <- NA
kidney.timeline1$FBI5_age <- NA

for(i in 1:length(pano.kidney.FBI.studyid)){
  temp1 <- pano.kidney.FBI$SURV_CONDITION[which(pano.kidney.FBI$studyid == pano.kidney.FBI.studyid[i])]
  temp2 <- pano.kidney.FBI$onset_age[which(pano.kidney.FBI$studyid == pano.kidney.FBI.studyid[i])]
  if (length(temp1) == 1){
    kidney.timeline1[i, 43:47] <- c(temp1, rep(NA, 4))
    kidney.timeline1[i, 48:52] <- c(temp2, rep(NA, 4))
  } else if(length(temp1) == 2){
    kidney.timeline1[i, 43:47] <- c(temp1, rep(NA, 3))
    kidney.timeline1[i, 48:52] <- c(temp2, rep(NA, 3))
  } else if (length(temp1) == 3){
    kidney.timeline1[i, 43:47] <- c(temp1, rep(NA, 2))
    kidney.timeline1[i, 48:52] <- c(temp2, rep(NA, 2))
  } else if (length(temp1) == 4){
    kidney.timeline1[i, 43:47] <- c(temp1, rep(NA, 1))
    kidney.timeline1[i, 48:52] <- c(temp2, rep(NA, 1))
  } else {
    kidney.timeline1[i, 43:47] <- temp1
    kidney.timeline1[i, 48:52] <- temp2
  }
}

### Test
fbi.test <- logical(nrow(kidney.timeline1))
for(i in 1:nrow(kidney.timeline1)){
  temp <- pano.kidney.FBI$SURV_CONDITION[which(pano.kidney.FBI$studyid == pano.kidney.FBI.studyid[i])]
  fbi.test[i] <- all(kidney.timeline1[i, which(!is.na(kidney.timeline1[i, 43:47]) + 42)] == c(as.character(temp)))
}
all(fbi.test)


# write.csv(kidney.timeline1, "Data//kidney_timeline_old_definitions.csv")
# kidney.timeline1 <- read.csv("Data/kidney_timeline_new_definitions.csv")[,-1]
# 
kidney.timeline1$sex <- NA
for(i in 1:nrow(kidney.timeline1)){
  kidney.timeline1$sex[i] <- pano$sex[which(pano$studyid == kidney.timeline1$studyid[i])[1]]
}

write.csv(kidney.timeline1, "Data//kidney_timeline_new_definitions_jan_2023.csv")


