### Purpose: Identify all individuals that have an AKI episode in the causal window 0-90 days post-infection and save data set -- UPDATED JAN 2023
### New CKD definition: >= 1 hospitalization with code N18.1, N18.2, N18.3, N18.4, or N18.9 or >= 1 physician visit with code 585.1, 585.2, 585.3, 585.4, OR 585.
### The only thing that changes is the kidney timeline data set used with updated CKD and dialysis definitions
### Author: Bryn Crandles
### R version: 4.0.5
### Date: Jan 2023

rm(list = ls())
library(dplyr)
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")

### read in kidney timeline
kidney.timeline <- read.csv("Data/kidney_timeline_new_definitions_jan_2023.csv")[ , -1]


### Data set containing all physician and hospital visits for enteric infections
### Old data set to recreate old numbers from June 2022 clinician presentation
#pot.exp <- read.csv("/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/test_potexp_new_visits.csv")
### New data set of all potential exposed visits with added ICD codes 009.1, 009.2, 009.3 
pot.exp <- read.csv("/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")
#pot.exp <- read.csv("Data/potexp_data_for_FBI_manu.csv")


### who has AKI in the wash-in and/or study periods
sum(apply(kidney.timeline, 1, function(x){any(grepl("AKI", x))}))
pano.with.AKI.timeline <- kidney.timeline[which(apply(kidney.timeline, 1, function(x){any(grepl("AKI", x))})), ]
### who has only AKI
sum(apply(pano.with.AKI.timeline, 1, function(x) {!any(grepl("CKD|HUS|DIA|ESKD|KT", x))}))

## how many people with AKI have multiple FBI
num.FBI <- apply(pano.with.AKI.timeline, 1, function(x){sum(grepl("FBI", x))})
table(num.FBI)


### deal with the ones with only one FBI first
pano.with.AKI.timeline.one.FBI <- pano.with.AKI.timeline[which(num.FBI == 1), ]


### number of AKI
num.AKI <- apply(pano.with.AKI.timeline.one.FBI, 1, function(x){sum(grepl("AKI", x))})
table(num.AKI)


### of these, time from FBI to AKI
FBI.date.col <- apply(pano.with.AKI.timeline.one.FBI, 1, function(x){which(grepl("FBI", x)) + 14})
AKI1.date.col <- apply(pano.with.AKI.timeline.one.FBI, 1, function(x){which(grepl("AKI1", x)) + 14})
AKI2.date.col <- apply(pano.with.AKI.timeline.one.FBI, 1, function(x){which(grepl("AKI2", x)) + 14})
AKI3.date.col <- apply(pano.with.AKI.timeline.one.FBI, 1, function(x){which(grepl("AKI3", x)) + 14})
AKI4.date.col <- apply(pano.with.AKI.timeline.one.FBI, 1, function(x){which(grepl("AKI4", x)) + 14})
pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 <- rep(NA, length(FBI.date.col))
pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 <- rep(NA, length(FBI.date.col))
pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 <- rep(NA, length(FBI.date.col))
pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 <- rep(NA, length(FBI.date.col))


### calculate time from FBI to each AKI episode
for(i in 1:nrow(pano.with.AKI.timeline.one.FBI)){
  pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1[i] <- as.Date(pano.with.AKI.timeline.one.FBI[i, AKI1.date.col[i]]) - as.Date(pano.with.AKI.timeline.one.FBI[i, FBI.date.col[i]])
  pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2[i] <- ifelse(length(AKI2.date.col[[i]]) == 0, NA, as.Date(pano.with.AKI.timeline.one.FBI[i, AKI2.date.col[[i]]]) - as.Date(pano.with.AKI.timeline.one.FBI[i, FBI.date.col[i]]))
  pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3[i] <- ifelse(length(AKI3.date.col[[i]]) == 0, NA, as.Date(pano.with.AKI.timeline.one.FBI[i, AKI3.date.col[[i]]]) - as.Date(pano.with.AKI.timeline.one.FBI[i, FBI.date.col[i]]))
  pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4[i] <- ifelse(length(AKI4.date.col[[i]]) == 0, NA, as.Date(pano.with.AKI.timeline.one.FBI[i, AKI4.date.col[[i]]]) - as.Date(pano.with.AKI.timeline.one.FBI[i, FBI.date.col[i]]))
}


### Create variable that indicates which AKI episode is in the causal window after FBI
pano.with.AKI.timeline.one.FBI$AKI_causal <- NA
pano.with.AKI.timeline.one.FBI$AKI_causal[which(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 <= 90)] <- "AKI1"
pano.with.AKI.timeline.one.FBI$AKI_causal[which(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 <= 90)] <- "AKI2"
pano.with.AKI.timeline.one.FBI$AKI_causal[which(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 <= 90)] <- "AKI3"
pano.with.AKI.timeline.one.FBI$AKI_causal[which(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 <= 90)] <- "AKI4"

pano.with.AKI.timeline.one.FBI$FBI_causal <- NA
pano.with.AKI.timeline.one.FBI$FBI_causal[which(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 <= 90)] <- "FBI1"
pano.with.AKI.timeline.one.FBI$FBI_causal[which(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 <= 90)] <- "FBI1"
pano.with.AKI.timeline.one.FBI$FBI_causal[which(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 <= 90)] <- "FBI1"
pano.with.AKI.timeline.one.FBI$FBI_causal[which(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 <= 90)] <- "FBI1"

### people with AKI in the causal window
AKI.causal.window <- pano.with.AKI.timeline.one.FBI[which((pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 <= 90) | (pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 <= 90) | (pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 <= 90) | (pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 <= 90)), ]
AKI1.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("AKI1", x))[1] + 14})
AKI2.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("AKI2", x))[1] + 14})
AKI3.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("AKI3", x))[1] + 14})
AKI4.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("AKI4", x))[1] + 14})
FBI.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("FBI1", x))[1] + 14})
AKI.causal.window$AKI_date <- NA
AKI.causal.window$FBI_date <- NA

for(i in 1:nrow(AKI.causal.window)){
  if(AKI.causal.window$AKI_causal[i] == "AKI1"){
    AKI.causal.window$AKI_date[i] <- AKI.causal.window[i, AKI1.date.col[i]]
  }
  if(AKI.causal.window$AKI_causal[i] == "AKI2"){
    AKI.causal.window$AKI_date[i] <- AKI.causal.window[i, AKI2.date.col[i]] 
  }
  if(AKI.causal.window$AKI_causal[i] == "AKI3"){
    AKI.causal.window$AKI_date[i] <- AKI.causal.window[i, AKI3.date.col[i]] 
  }
  if(AKI.causal.window$AKI_causal[i] == "AKI4"){
    AKI.causal.window$AKI_date[i] <- AKI.causal.window[i, AKI4.date.col[i]] 
  }
  AKI.causal.window$FBI_date[i] <- AKI.causal.window[i, FBI.date.col[i]]
}
### Of these, who also has visits for potential infections in the causal window prior to AKI

### FBI date column for these people 
FBI.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("FBI", x))[1] + 14})
AKI1.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("AKI1", x))[1] + 14})
AKI2.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("AKI2", x))[1] + 14})
AKI3.date.col <- apply(AKI.causal.window, 1, function(x){which(grepl("AKI3", x))[1] + 14})

AKI.causal.window$visit_flag <- 0
AKI.causal.window$visit_source <- NA
AKI.causal.window$visit_date <- NA
### Flag those who have visits, and indicate the source of the visit and the date
for(i in 1:nrow(AKI.causal.window)){
  studyid <- AKI.causal.window$studyid[i]
  visits <- pot.exp[which(pot.exp$studyid == studyid), ]
  ### if the first AKI is in the causal window, calculate the time from potential viists to this AKI
  if(AKI.causal.window$AKI_causal[i] == "AKI1"){
    if(any(as.Date(AKI.causal.window[i, AKI1.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90)){
      AKI.causal.window$visit_flag[i] <- 1
      AKI.causal.window$visit_date[i] <- visits$date[which(as.Date(AKI.causal.window[i, AKI1.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90)]
      source <- visits$source[which(as.Date(AKI.causal.window[i, AKI1.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90)]
      if(all(source == 1)){
        AKI.causal.window$visit_source[i] <- "hosp"
      } else if(all(source == 2)){
        AKI.causal.window$visit_source[i] <- "phys"
      }
      else {
        AKI.causal.window$visit_source[i] <- "both"
      }
    }
  }
  ### if the second AKI is in the causal window, calculate the time from potential visits to this AKI
  if(AKI.causal.window$AKI_causal[i] == "AKI2"){
    if(any(as.Date(AKI.causal.window[i, AKI2.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI2.date.col[i]]) - as.Date(visits$date) <= 90)){
      AKI.causal.window$visit_flag[i] <- 1
      AKI.causal.window$visit_date[i] <- visits$date[which(as.Date(AKI.causal.window[i, AKI2.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI2.date.col[i]]) - as.Date(visits$date) <= 90)]
      source <- visits$source[which(as.Date(AKI.causal.window[i, AKI2.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI2.date.col[i]]) - as.Date(visits$date) <= 90)]
      if(all(source == 1)){
        AKI.causal.window$visit_source[i] <- "hosp"
      } else if(all(source == 2)){
        AKI.causal.window$visit_source[i] <- "phys"
      }
      else {
        AKI.causal.window$visit_source[i] <- "both"
      }
    }
  }
  ### if the third AKI is in the causal window, calculate the time from potential visits to this AKI 
  if(AKI.causal.window$AKI_causal[i] == "AKI3"){
    if(any(as.Date(AKI.causal.window[i, AKI3.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI3.date.col[i]]) - as.Date(visits$date) <= 90)){
      AKI.causal.window$visit_flag[i] <- 1
      AKI.causal.window$visit_date[i] <- visits$date[which(as.Date(AKI.causal.window[i, AKI3.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI3.date.col[i]]) - as.Date(visits$date) <= 90)]
      source <- visits$source[which(as.Date(AKI.causal.window[i, AKI3.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window[i, AKI3.date.col[i]]) - as.Date(visits$date) <= 90)]
      if(all(source == 1)){
        AKI.causal.window$visit_source[i] <- "hosp"
      } else if(all(source == 2)){
        AKI.causal.window$visit_source[i] <- "phys"
      }
      else {
        AKI.causal.window$visit_source[i] <- "both"
      }
    }
  }
}

### how many have visits
sum(AKI.causal.window$visit_flag)
sum(AKI.causal.window$visit_source == "hosp", na.rm = TRUE)
sum(AKI.causal.window$visit_source == "phys", na.rm = TRUE)

# sum((pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 <= 90) | (pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 <= 90) | (pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 <= 90) | (pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 <= 90), na.rm = TRUE)
# sum(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI1 <= 90)
# sum(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI2 <= 90, na.rm = TRUE)
# sum(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI3 <= 90, na.rm = TRUE)
# sum(pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 >= 0 & pano.with.AKI.timeline.one.FBI$time_from_FBI1_to_AKI4 <= 90, na.rm = TRUE)


### people with two FBI 
pano.with.AKI.timeline.two.FBI <- pano.with.AKI.timeline[which(num.FBI == 2), ]
### max number of AKI for these people 
num.AKI <- apply(pano.with.AKI.timeline.two.FBI, 1, function(x){sum(grepl("AKI", x))})
table(num.AKI)

## when do FBI occur
FBI1.date.col <- apply(pano.with.AKI.timeline.two.FBI, 1, function(x){which(grepl("FBI1", x)) + 14})
FBI2.date.col <- apply(pano.with.AKI.timeline.two.FBI, 1, function(x){which(grepl("FBI2", x)) + 14})
AKI1.date.col <- apply(pano.with.AKI.timeline.two.FBI, 1, function(x){which(grepl("AKI1", x)) + 14})
AKI2.date.col <- apply(pano.with.AKI.timeline.two.FBI, 1, function(x){which(grepl("AKI2", x)) + 14})
pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI2 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI2 <- rep(NA, length(FBI1.date.col))

### Calculate time from both FBI to both AKI for each person
for(i in 1:nrow(pano.with.AKI.timeline.two.FBI)){
  pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1[i] <- as.Date(pano.with.AKI.timeline.two.FBI[i, AKI1.date.col[i]]) - as.Date(pano.with.AKI.timeline.two.FBI[i, FBI1.date.col[i]])
  pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI2[i] <- ifelse(length(AKI2.date.col[[i]]) == 0, NA,  as.Date(pano.with.AKI.timeline.two.FBI[i, AKI2.date.col[[i]]]) - as.Date(pano.with.AKI.timeline.two.FBI[i, FBI1.date.col[i]]))
  pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1[i] <- as.Date(pano.with.AKI.timeline.two.FBI[i, AKI1.date.col[i]]) - as.Date(pano.with.AKI.timeline.two.FBI[i, FBI2.date.col[i]])
  pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI2[i] <- ifelse(length(AKI2.date.col[[i]]) == 0, NA,  as.Date(pano.with.AKI.timeline.two.FBI[i, AKI2.date.col[[i]]]) - as.Date(pano.with.AKI.timeline.two.FBI[i, FBI2.date.col[i]]))
}

sum(pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 <=90 )
sum(pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 <=90 , na.rm =TRUE)
sum(pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI2 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI2 <=90 , na.rm = TRUE)
sum(pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI2 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI2 <=90 , na.rm = TRUE)

which(pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 <=90)

### Create variable that indicates which AKI episode is in the causal window after FBI
pano.with.AKI.timeline.two.FBI$AKI_causal <- NA
pano.with.AKI.timeline.two.FBI$AKI_causal[which(pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 <=90)] <- "AKI1"
pano.with.AKI.timeline.two.FBI$AKI_causal[which(pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 <=90)] <- "AKI1"

which(pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 <=90)
which(pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 <=90)
which(pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI2 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI2 <=90)
which(pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI2 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI2 <=90)

pano.with.AKI.timeline.two.FBI$FBI_causal <- NA
pano.with.AKI.timeline.two.FBI$FBI_causal[which(pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 <=90)] <- "FBI1"
pano.with.AKI.timeline.two.FBI$FBI_causal[which(pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 <=90)[-6]] <- "FBI2"


AKI.causal.window.2 <- pano.with.AKI.timeline.two.FBI[which((pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI1_to_AKI1 <=90) | (pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.two.FBI$time_from_FBI2_to_AKI1 <=90)), ]
FBI1.date.col <- apply(AKI.causal.window.2,  1, function(x){which(grepl("FBI1", x))[1] + 14})
FBI2.date.col <- apply(AKI.causal.window.2,  1, function(x){which(grepl("FBI2", x))[1] + 14})
AKI1.date.col <- apply(AKI.causal.window.2,  1, function(x){which(grepl("AKI1", x))[1] + 14}) ### get the first instance of AKI (not the AKI_causal column)

### Flag those with visits in causal window
AKI.causal.window.2$AKI_date <- NA
AKI.causal.window.2$FBI_date <- NA
AKI.causal.window.2$visit_flag <- 0
AKI.causal.window.2$visit_date <- NA
AKI.causal.window.2$visit_source <- NA
for(i in 1:nrow(AKI.causal.window.2)){
  AKI.causal.window.2$AKI_date[i] <- AKI.causal.window.2[i, AKI1.date.col[[i]]]
  AKI.causal.window.2$FBI_date[i] <- ifelse(AKI.causal.window.2$FBI_causal[i] == "FBI1", AKI.causal.window.2[i, FBI1.date.col[i]], AKI.causal.window.2[i, FBI2.date.col[i]])
  studyid <- AKI.causal.window.2$studyid[i]
  visits <- pot.exp[which(pot.exp$studyid == studyid), ]
  if(AKI.causal.window.2$AKI_causal[i] == "AKI1"){
    if(any(as.Date(AKI.causal.window.2[i, AKI1.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window.2[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90)){
      AKI.causal.window.2$visit_flag[i] <- 1
      AKI.causal.window.2$visit_date[i] <- visits$date[which((as.Date(AKI.causal.window.2[i, AKI1.date.col[i]]) - as.Date(visits$date)) >= 0 & (as.Date(AKI.causal.window.2[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90))]
      source <- visits$source[which(as.Date(AKI.causal.window.2[i, AKI1.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window.2[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90)]
      if(all(source == 1)){
        AKI.causal.window.2$visit_source[i] <- "hosp"
      } else if(all(source == 2)){
        AKI.causal.window.2$visit_source[i] <- "phys"
      }
      else {
        AKI.causal.window.2$visit_source[i] <- "both"
      }
    }
  }
}

sum(AKI.causal.window.2$visit_flag)
AKI.causal.window.2$visit_source

### people with three FBI 
pano.with.AKI.timeline.three.FBI <- pano.with.AKI.timeline[which(num.FBI == 3), ]

### how many AKI
num.AKI <- apply(pano.with.AKI.timeline.three.FBI, 1, function(x){sum(grepl("AKI", x))})
table(num.AKI)

## when do FBI occur
FBI1.date.col <- apply(pano.with.AKI.timeline.three.FBI, 1, function(x){which(grepl("FBI1", x)) + 14})
FBI2.date.col <- apply(pano.with.AKI.timeline.three.FBI, 1, function(x){which(grepl("FBI2", x)) + 14})
FBI3.date.col <- apply(pano.with.AKI.timeline.three.FBI, 1, function(x){which(grepl("FBI3", x)) + 14})
AKI1.date.col <- apply(pano.with.AKI.timeline.three.FBI, 1, function(x){which(grepl("AKI1", x)) + 14})
AKI2.date.col <- apply(pano.with.AKI.timeline.three.FBI, 1, function(x){which(grepl("AKI2", x)) + 14})
pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI1 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI2 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI3 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI4 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI2 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 <- rep(NA, length(FBI1.date.col))
pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI2 <- rep(NA, length(FBI1.date.col))


for(i in 1:nrow(pano.with.AKI.timeline.three.FBI)){
  pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI1[i] <- as.Date(pano.with.AKI.timeline.three.FBI[i, AKI1.date.col[i]]) - as.Date(pano.with.AKI.timeline.three.FBI[i, FBI1.date.col[i]])
  pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI2[i] <- ifelse(length(AKI2.date.col[[i]]) == 0, NA,  as.Date(pano.with.AKI.timeline.three.FBI[i, AKI2.date.col[[i]]]) - as.Date(pano.with.AKI.timeline.three.FBI[i, FBI1.date.col[i]]))
  pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1[i] <- as.Date(pano.with.AKI.timeline.three.FBI[i, AKI1.date.col[i]]) - as.Date(pano.with.AKI.timeline.three.FBI[i, FBI2.date.col[i]])
  pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI2[i] <- ifelse(length(AKI2.date.col[[i]]) == 0, NA,  as.Date(pano.with.AKI.timeline.three.FBI[i, AKI2.date.col[[i]]]) - as.Date(pano.with.AKI.timeline.three.FBI[i, FBI2.date.col[i]]))
  pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1[i] <- as.Date(pano.with.AKI.timeline.three.FBI[i, AKI1.date.col[i]]) - as.Date(pano.with.AKI.timeline.three.FBI[i, FBI3.date.col[i]])
  pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI2[i] <- ifelse(length(AKI2.date.col[[i]]) == 0, NA,  as.Date(pano.with.AKI.timeline.three.FBI[i, AKI2.date.col[[i]]]) - as.Date(pano.with.AKI.timeline.three.FBI[i, FBI3.date.col[i]]))
}

sum(pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI1 <=90 )
sum(pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 <=90 , na.rm =TRUE)
sum(pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI2 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI1_to_AKI2 <=90 , na.rm = TRUE)
sum(pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI2 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI2 <=90 , na.rm = TRUE)

sum(pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 <=90 , na.rm = TRUE)
sum(pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI2 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI2 <=90 , na.rm = TRUE)
### only first AKI occurs in causal window

### Create variable that indicates which AKI episode is in the causal window after FBI
pano.with.AKI.timeline.three.FBI$AKI_causal <- NA
pano.with.AKI.timeline.three.FBI$AKI_causal[which(pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 <=90)] <- "AKI1"
pano.with.AKI.timeline.three.FBI$AKI_causal[which(pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 <=90)] <- "AKI1"

pano.with.AKI.timeline.three.FBI$FBI_causal <- NA
pano.with.AKI.timeline.three.FBI$FBI_causal[which(pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 <=90)] <- "FBI2"
pano.with.AKI.timeline.three.FBI$FBI_causal[which(pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 <=90)] <- "FBI3"
AKI.causal.window.3 <- pano.with.AKI.timeline.three.FBI[which((pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI2_to_AKI1 <=90) | (pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 >=0 & pano.with.AKI.timeline.three.FBI$time_from_FBI3_to_AKI1 <=90)), ]
AKI.causal.window.3$AKI_date <- NA
AKI.causal.window.3$FBI_date <- NA
### Calculate time from visits to AKI (only first AKI)
AKI1.date.col <- apply(AKI.causal.window.3, 1, function(x){which(grepl("AKI1",x ))[1] + 14}) ### select first AKI1 column (not AKI_causal column)
FBI2.date.col <- apply(AKI.causal.window.3, 1, function(x){which(grepl("FBI2",x ))[1] + 14})
FBI3.date.col <- apply(AKI.causal.window.3, 1, function(x){which(grepl("FBI3", x))[1]+ 14})
AKI.causal.window.3$visit_flag <- 0
AKI.causal.window.3$visit_source <- NA
for(i in 1:nrow(AKI.causal.window.3)){
  AKI.causal.window.3$AKI_date[i] <- AKI.causal.window.3[i, AKI1.date.col[i]]
  AKI.causal.window.3$FBI_date[i] <- ifelse(AKI.causal.window.3$FBI_causal[i] == "FBI2", AKI.causal.window.3[i, FBI2.date.col[i]], AKI.causal.window.3[i, FBI3.date.col[i]])
  studyid <- AKI.causal.window.3$studyid[i]
  visits <- pot.exp[which(pot.exp$studyid == studyid), ]
  if(AKI.causal.window.3$AKI_causal[i] == "AKI1"){
    if(any(as.Date(AKI.causal.window.3[i, AKI1.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window.3[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90)){
      AKI.causal.window.3$visit_flag[i] <- 1
      AKI.causal.window.3$visit_date[i] <- visits$date[which((as.Date(AKI.causal.window.3[i, AKI1.date.col[i]]) - as.Date(visits$date)) >= 0 & (as.Date(AKI.causal.window.3[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90))]
      source <- visits$source[which(as.Date(AKI.causal.window.3[i, AKI1.date.col[i]]) - as.Date(visits$date) >= 0 & as.Date(AKI.causal.window.3[i, AKI1.date.col[i]]) - as.Date(visits$date) <= 90)]
      if(all(source == 1)){
        AKI.causal.window.3$visit_source[i] <- "hosp"
      } else if(all(source == 2)){
        AKI.causal.window.3$visit_source[i] <- "phys"
      }
      else {
        AKI.causal.window.3$visit_source[i] <- "both"
      }
    }
  }
}

sum(AKI.causal.window.3$visit_flag)
AKI.causal.window.3$visit_source
AKI.causal.window.3$visit_date
AKI.causal.window.3$AKI_date

pano.with.AKI.timeline.four.FBI <- pano.with.AKI.timeline[which(num.FBI == 4), ]
## when do FBI occur
FBI1.date.col <- apply(pano.with.AKI.timeline.four.FBI, 1, function(x){which(grepl("FBI1", x)) + 14})
FBI2.date.col <- apply(pano.with.AKI.timeline.four.FBI, 1, function(x){which(grepl("FBI2", x)) + 14})
FBI3.date.col <- apply(pano.with.AKI.timeline.four.FBI, 1, function(x){which(grepl("FBI3", x)) + 14})
FBI4.date.col <- apply(pano.with.AKI.timeline.four.FBI, 1, function(x){which(grepl("FBI4", x)) + 14})
AKI1.date.col <- apply(pano.with.AKI.timeline.four.FBI, 1, function(x){which(grepl("AKI1", x)) + 14})


pano.with.AKI.timeline.four.FBI$time_from_FBI1_to_AKI1 <- as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col]) - as.Date(pano.with.AKI.timeline.four.FBI[1, FBI1.date.col])
pano.with.AKI.timeline.four.FBI$time_from_FBI2_to_AKI1 <- as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col]) - as.Date(pano.with.AKI.timeline.four.FBI[1, FBI2.date.col])
pano.with.AKI.timeline.four.FBI$time_from_FBI3_to_AKI1 <- as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col]) - as.Date(pano.with.AKI.timeline.four.FBI[1, FBI3.date.col])
pano.with.AKI.timeline.four.FBI$time_from_FBI4_to_AKI1 <- as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col]) - as.Date(pano.with.AKI.timeline.four.FBI[1, FBI4.date.col])

pano.with.AKI.timeline.four.FBI$time_from_FBI1_to_AKI1 >= 0 & pano.with.AKI.timeline.four.FBI$time_from_FBI1_to_AKI1 <= 90
pano.with.AKI.timeline.four.FBI$time_from_FBI2_to_AKI1 >= 0 & pano.with.AKI.timeline.four.FBI$time_from_FBI2_to_AKI1 <= 90
pano.with.AKI.timeline.four.FBI$time_from_FBI3_to_AKI1 >= 0 & pano.with.AKI.timeline.four.FBI$time_from_FBI3_to_AKI1 <= 90
pano.with.AKI.timeline.four.FBI$time_from_FBI4_to_AKI1 >= 0 & pano.with.AKI.timeline.four.FBI$time_from_FBI4_to_AKI1 <= 90

### first AKI is in the causal window
pano.with.AKI.timeline.four.FBI$AKI_causal <- "AKI1"
pano.with.AKI.timeline.four.FBI$FBI_causal <- "FBI2"
pano.with.AKI.timeline.four.FBI$AKI_date <- pano.with.AKI.timeline.four.FBI[1, AKI1.date.col]
pano.with.AKI.timeline.four.FBI$FBI_date <- pano.with.AKI.timeline.four.FBI[1, FBI2.date.col]
as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col])

studyid <- pano.with.AKI.timeline.four.FBI$studyid
visits <- pot.exp[which(pot.exp$studyid == studyid), ]
visits$date
visits$source

### which visit is in the causal window
any((as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col[1]]) - as.Date(visits$date)>= 0) & (as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col[1]]) - as.Date(visits$date) <= 90))
which((as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col[1]]) - as.Date(visits$date)>= 0) & (as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col[1]]) - as.Date(visits$date) <= 90))

AKI.causal.window.4 <- pano.with.AKI.timeline.four.FBI
AKI.causal.window.4$visit_flag <- 1
AKI.causal.window.4$visit_date <- visits$date[which((as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col[1]]) - as.Date(visits$date)>= 0) & (as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col[1]]) - as.Date(visits$date) <= 90))]

AKI.causal.window.4$visit_source <- ifelse(visits$source[which((as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col[1]]) - as.Date(visits$date)>= 0) & (as.Date(pano.with.AKI.timeline.four.FBI[1, AKI1.date.col[1]]) - as.Date(visits$date) <= 90))] == 1, "hosp", "phys")

### combine all data sets that have AKI in the causal window
AKI.causal.window <- select(AKI.causal.window, studyid, sex, contains("event"), t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, FBI1, FBI2, FBI3, FBI4, FBI5, FBI1_age, FBI2_age, FBI3_age, FBI4_age, FBI5_age, visit_flag, visit_date, visit_source, AKI_causal, AKI_date, FBI_causal, FBI_date)
AKI.causal.window.2 <- select(AKI.causal.window.2, studyid, sex, contains("event"), t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, FBI1, FBI2, FBI3, FBI4, FBI5, FBI1_age, FBI2_age, FBI3_age, FBI4_age, FBI5_age, visit_flag, visit_date, visit_source, AKI_causal, AKI_date, FBI_causal, FBI_date)
AKI.causal.window.3 <- select(AKI.causal.window.3, studyid, sex, contains("event"), t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, FBI1, FBI2, FBI3, FBI4, FBI5, FBI1_age, FBI2_age, FBI3_age, FBI4_age, FBI5_age, visit_flag, visit_date, visit_source, AKI_causal, AKI_date, FBI_causal, FBI_date)
AKI.causal.window.4 <- select(AKI.causal.window.4, studyid, sex, contains("event"), t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, FBI1, FBI2, FBI3, FBI4, FBI5, FBI1_age, FBI2_age, FBI3_age, FBI4_age, FBI5_age, visit_flag, visit_date, visit_source, AKI_causal, AKI_date, FBI_causal, FBI_date)
AKI.causal.window.all <- rbind(AKI.causal.window, AKI.causal.window.2, AKI.causal.window.3, AKI.causal.window.4)


### total number of people with AKI in the causal window
nrow(AKI.causal.window.all)
### number of poeple that have visits for potential infections in the same causal window
sum(AKI.causal.window.all$visit_flag)
sum(AKI.causal.window.all$visit_source == "hosp", na.rm = TRUE)
sum(AKI.causal.window.all$visit_source == "phys", na.rm = TRUE)
sum(AKI.causal.window.all$visit_source == "both", na.rm = TRUE)


AKI1.date.col <- apply(AKI.causal.window.all, 1, function(x){which(grepl("AKI1", x))[1] + 14})
AKI2.date.col <- apply(AKI.causal.window.all, 1, function(x){which(grepl("AKI2", x))[1] + 14})
AKI3.date.col <- apply(AKI.causal.window.all, 1, function(x){which(grepl("AKI3", x))[1] + 14})

### For how many people is this the same hospital visit as AKI?
AKI.causal.window.all$AKI_date <- NA
for(i in 1:nrow(AKI.causal.window.all)){
  which.AKI <- AKI.causal.window.all$AKI_causal[i]
  if(which.AKI == "AKI1"){
    AKI.causal.window.all$AKI_date[i] <- AKI.causal.window.all[i, AKI1.date.col[i]]
  } else if(which.AKI == "AKI2"){
    AKI.causal.window.all$AKI_date[i] <- AKI.causal.window.all[i, AKI2.date.col[i]]
  } else if(which.AKI == "AKI3"){
    AKI.causal.window.all$AKI_date[i] <- AKI.causal.window.all[i, AKI3.date.col[i]]
  }
  
}

sum(AKI.causal.window.all$visit_source == "hosp" & AKI.causal.window.all$visit_date == AKI.causal.window.all$AKI_date, na.rm = TRUE)
AKI.causal.window.hosp <- AKI.causal.window.all %>% filter(visit_source == "hosp")
sum(AKI.causal.window.hosp$visit_date == AKI.causal.window.hosp$AKI_date)
### for 211/242, this was the same hospital visit as AKI.

AKI.causal.window.phys <- AKI.causal.window.all %>% filter(visit_source == "phys")
nrow(AKI.causal.window.phys)
nrow(AKI.causal.window.hosp)
238 + 23
# 
write.csv(AKI.causal.window.all, "Data//pano_AKI_causal_window_new_jan_2023.csv")
# 
# 
# ### who has only AKI?
# length(which(apply(AKI.causal.window.all, 1, function(x){!any(grepl("CKD|HUS|ESKD|DIA|KT", x))})))
# AKI.only <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){!any(grepl("CKD|HUS|ESKD|DIA|KT", x))})), ]
# nrow(AKI.only)
# 
# ### who has AKI + CKD
# AKI.CKD <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("CKD", x)) & !any(grepl("HUS|ESKD|DIA|KT", x))})), ]
# nrow(AKI.CKD)
# 
# ### who has AKI + CKD + ESKD
# AKI.CKD.ESKD <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("CKD", x)) & any(grepl("ESKD", x)) & !any(grepl("HUS|DIA|KT", x))})), ]
# nrow(AKI.CKD.ESKD)
# 
# ### who has AKI + CKD + KT
# AKI.CKD.KT <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("CKD", x)) & any(grepl("KT", x)) & !any(grepl("HUS|DIA|ESKD", x))})), ]
# nrow(AKI.CKD.KT)
# 
# ### who has AKI + CKD + DIA
# AKI.CKD.DIA <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("CKD", x)) & any(grepl("DIA", x)) & !any(grepl("HUS|ESKD|KT", x))})), ]
# nrow(AKI.CKD.DIA)
# 
# ### who has AKI + CKD + ESKD + DIA
# AKI.CKD.ESKD.DIA <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("CKD", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("HUS|KT", x))})), ]
# nrow(AKI.CKD.ESKD.DIA)
# 
# ### who has AKI + CKD + DIA + KT
# AKI.CKD.DIA.KT <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("CKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x)) & !any(grepl("HUS|ESKD", x))})), ]
# nrow(AKI.CKD.DIA.KT)
# 
# 
# ### who has AKI + CKD + ESKD + DIA + KT
# AKI.CKD.ESKD.DIA.KT <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("CKD", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x)) & !any(grepl("HUS", x))})), ]
# nrow(AKI.CKD.ESKD.DIA.KT)
# 
# ### who has AKI + ESKD + DIA 
# AKI.ESKD.DIA <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("HUS|KT|CKD", x))})), ]
# nrow(AKI.ESKD.DIA)
# 
# ### who has AKI + DIA 
# AKI.DIA <- AKI.causal.window.all[which(apply(AKI.causal.window.all, 1, function(x){any(grepl("DIA", x)) & !any(grepl("ESKD|HUS|KT|CKD", x))})), ]
# nrow(AKI.DIA)
