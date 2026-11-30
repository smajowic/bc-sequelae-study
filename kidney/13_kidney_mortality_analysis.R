### Calculate the number of individuals with FBI who died with kidney-related reasons
### Author: Bryn Crandles (adapted from Ben Chang)
### R version: 4.0.5
### Date: Nov 2022

rm(list = ls())
library(dplyr)
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")

### read in kidney timeline
kidney.timeline <- read.csv("Data/kidney_timeline_new_definitions.csv")[ , -1]
### attach time of first FBI to calculate time from first FBI to death
FBI1.date.col <- apply(kidney.timeline, 1, function(x){which(grepl("FBI1", x)) + 14})

for(i in 1:nrow(kidney.timeline)){
  kidney.timeline$FBI1_date[i] <- kidney.timeline[i, FBI1.date.col[i]]
}

##Death with codes of AKI, HUS, CKD , ESRD, Kidney Transplant, and any
death <- unique(read.csv("R:/working/zchen-15-180/DATA/death_coh1.csv"))
death <- death[order(death$studyid, death$deathdtccy, death$deathdtmm, death$deathdtdd),]
death$date <- paste(death$deathdtccyy, "-", death$deathdtmm,"-", death$deathdtdd, sep = "")
death$date <- as.Date(death$date)
death <- death[which(death$date<="2014-12-31"), ]

### select only the people who have one of 8 FBIs
death.established <- death[which(death$studyid %in% kidney.timeline$studyid), ]



death.established.with.kidney.timeline <- left_join(death.established, kidney.timeline, by = "studyid")
death.established.with.kidney.timeline$time_from_first_FBI_to_death <- as.Date(death.established.with.kidney.timeline$date) - as.Date(death.established.with.kidney.timeline$FBI1_date)
death.established.with.kidney.timeline$death_age <- death.established.with.kidney.timeline$FBI1_age + death.established.with.kidney.timeline$time_from_first_FBI_to_death/365


death.aki <- unique(rbind(death.established.with.kidney.timeline[grep("n170", death.established.with.kidney.timeline$axis_codes,ignore.case = TRUE),],
                          death.established.with.kidney.timeline[grep("n178", death.established.with.kidney.timeline$axis_codes,ignore.case = TRUE),],
                          death.established.with.kidney.timeline[grep("n179", death.established.with.kidney.timeline$axis_codes,ignore.case = TRUE),]))


death.aki2 <- unique(death.established.with.kidney.timeline[grep("n170|n178|n179", death.established.with.kidney.timeline$axis_codes, ignore.case =  TRUE), ])

death.hus <- unique(rbind(death.established.with.kidney.timeline[grep("d593", death.established.with.kidney.timeline$axis_codes, ignore.case = TRUE), ]))


### new codes for CKD
length(which(grepl("5851", death.established$axis_codes, ignore.case = TRUE)))
length(which(grepl("5852", death.established$axis_codes, ignore.case = TRUE)))
length(which(grepl("5853", death.established$axis_codes, ignore.case = TRUE)))
length(which(grepl("5854", death.established$axis_codes, ignore.case = TRUE)))
length(which(grepl("5859", death.established$axis_codes, ignore.case = TRUE)))
length(which(grepl("585", death.established$axis_codes, ignore.case = TRUE)))

### no one has ICD codes in new definition of CKD

death.ckd <- unique(rbind(death.established.with.kidney.timeline[grep("n189", death.established.with.kidney.timeline$axis_codes, ignore.case = TRUE),]))



### new code for ESKD
length(which(grepl("5855", death.established$axis_codes, ignore.case = TRUE)))
### no one has new ICD code for ESKD



### because ICD version used is 10 for everyone
table(death.established$icd_versn)

death.eskd <- unique(rbind(death.established.with.kidney.timeline[grep("n185", death.established.with.kidney.timeline$axis_codes, ignore.case = TRUE),]))
death.kt <- unique(rbind(death.established.with.kidney.timeline[grep("z94", death.established.with.kidney.timeline$axis_codes, ignore.case = TRUE),]))


### AKI stats
nrow(death.aki)
### percent male
table(death.aki$sex.x)
table(death.aki$sex.x)/nrow(death.aki)
median(death.aki$death_age)
range(death.aki$death_age)
median(death.aki$time_from_first_FBI_to_death)
range(death.aki$time_from_first_FBI_to_death)



### HUS stats
nrow(death.hus)



### CKD stats
nrow(death.ckd)
table(death.ckd$sex.x)
table(death.ckd$sex.x)/nrow(death.ckd)
median(death.ckd$death_age)
range(death.ckd$death_age)
median(death.ckd$time_from_first_FBI_to_death)
range(death.ckd$time_from_first_FBI_to_death)


### ESKD stats
nrow(death.eskd)
table(death.eskd$sex.x)/nrow(death.eskd)
median(death.eskd$death_age)
range(death.eskd$death_age)
median(death.eskd$time_from_first_FBI_to_death)
range(death.eskd$time_from_first_FBI_to_death)


### put them all together
death.any.kidney.outcome <- rbind(death.aki, death.hus, death.ckd, death.eskd)
death.any.kidney.outcome <- death.any.kidney.outcome[-which(duplicated(death.any.kidney.outcome$studyid)), ]


### stats
nrow(death.any.kidney.outcome)
table(death.any.kidney.outcome$sex.x)/nrow(death.any.kidney.outcome)
median(death.any.kidney.outcome$death_age)
range(death.any.kidney.outcome$death_age)
median(death.any.kidney.outcome$time_from_first_FBI_to_death)
range(death.any.kidney.outcome$time_from_first_FBI_to_death)

