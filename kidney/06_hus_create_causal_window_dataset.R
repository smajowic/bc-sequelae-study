### Purpose Identify all individuals that have HUS in the causal window 1-45 days post-infection and save dataset -- UPDATED JAN 2023
### New CKD definition: >= 1 hospitalization with code N18.1, N18.2, N18.3, N18.4, or N18.9 or >= 1 physician visit with code 585.1, 585.2, 585.3, 585.4, OR 585.
### The only thing that changes is the kidney timeline data set used with updated CKD and dialysis definitions
### Author: Bryn Crandles
### R version: 4.0.5
### Date: Jan 2023

rm(list = ls())
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")
pano.with.HUS.timeline <- read.csv("Data/pano_with_HUS_kidney_timeline_jan_2023.csv")[ , -1] ### (from R code "Describe_Panorama_Kidney_Outcomes.R")

### does anyone have more than one FBI
num.FBI <- apply(pano.with.HUS.timeline[ , 2:15], 1, function(x){sum(grepl("FBI", x))})
any(num.FBI > 1) ### no.

### type of FBI for people with HUS 
pano.with.HUS.FBI <- as.data.frame(table(pano.with.HUS.timeline$FBI1))
colnames(pano.with.HUS.FBI) <- c("Pathogen", "Frequency")

# pano.with.HUS <- pano.with.HUS[order(pano.with.HUS$studyid), ]
pano.with.HUS.timeline <- pano.with.HUS.timeline[order(pano.with.HUS.timeline$studyid), ]

### when do FBI occur
FBI.date.col <- apply(pano.with.HUS.timeline, 1, function(x){which(grepl("FBI", x)) + 14})
HUS.date.col <- apply(pano.with.HUS.timeline, 1, function(x){which(grepl("HUS", x)) + 14})
# colnames(pano.with.HUS.timeline)[apply(pano.with.HUS.timeline, 1, function(x){which(grepl("FBI", x)) + 14})]
pano.with.HUS.timeline$time_from_FBI_to_HUS <- rep(NA, length(FBI.date.col))

for(i in 1:nrow(pano.with.HUS.timeline)){
  pano.with.HUS.timeline$time_from_FBI_to_HUS[i] <- as.Date(pano.with.HUS.timeline[i, HUS.date.col[i]]) - as.Date(pano.with.HUS.timeline[i, FBI.date.col[i]])
}


### divide into different FBI 
pano.with.HUS.timeline.STEC <- pano.with.HUS.timeline[which(pano.with.HUS.timeline$FBI1 == "Escherichia coli Infection (shiga-toxigenic)"), ]


### does anyone have CKD, ESKD, or KT?
any(apply(pano.with.HUS.timeline.STEC, 1, function(x){any(grepl("CKD",x)) | any(grepl("ESKD",x)) | any(grepl("KT", x))}))
### no! - same as previously

FBI.date.col <- apply(pano.with.HUS.timeline.STEC, 1, function(x){which(grepl("FBI", x)) + 14})

AKI.date.col <- apply(pano.with.HUS.timeline.STEC, 1, function(x){which(grepl("AKI", x)) + 14})
DIA.date.col <- apply(pano.with.HUS.timeline.STEC, 1, function(x){which(grepl("DIA", x)) + 14})
pano.with.HUS.timeline.STEC$time_from_FBI_to_AKI <- NA
pano.with.HUS.timeline.STEC$time_from_FBI_to_DIA <- NA

for(i in 1:nrow(pano.with.HUS.timeline.STEC)){
  pano.with.HUS.timeline.STEC$time_from_FBI_to_AKI[i] <- ifelse(length(AKI.date.col[[i]]) == 0, NA, as.Date(pano.with.HUS.timeline.STEC[i, AKI.date.col[[i]]]) - as.Date(pano.with.HUS.timeline.STEC[i, FBI.date.col[[i]]]) )  
  pano.with.HUS.timeline.STEC$time_from_FBI_to_DIA[i] <- ifelse(length(DIA.date.col[[i]]) == 0, NA, as.Date(pano.with.HUS.timeline.STEC[i, DIA.date.col[[i]]]) - as.Date(pano.with.HUS.timeline.STEC[i, FBI.date.col[[i]]]) )  
}

### anyone who had dialysis
studyid <- pano.with.HUS.timeline.STEC$studyid
#HUS.STEC.dialysis <- pano.with.HUS.timeline.STEC[which(apply(pano.with.HUS.timeline.STEC, 1, function(x){any(grepl("DIA", x))})), ]
#HUS.STEC.dialysis.studyid <- HUS.STEC.dialysis$studyid

### load dialysis data - find all the dialysis visits
dialysis <- read.csv("Data/coh1_dia_jan_2023.csv")
dialysis <- dialysis[order(dialysis$studyid, dialysis$ADDATE), ]

pano.with.HUS.timeline.STEC$time_on_dialysis <- NA

for(i in 1:length(studyid)){
  temp <- dialysis[which(dialysis$studyid == studyid[i]), ]
  pano.with.HUS.timeline.STEC$time_on_dialysis[i] <- ifelse(nrow(temp) == 0, NA, ifelse(nrow(temp) == 1, 0, diff(range(as.Date(temp$ADDATE)))))
}

pano.with.HUS.timeline.STEC$time_on_dialysis <- pano.with.HUS.timeline.STEC$time_on_dialysis + 1

pano.with.HUS.timeline.STEC$time_on_dialysis

pano.with.HUS.timeline.STEC.causal <- pano.with.HUS.timeline.STEC[which(pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS >= 1 & pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS <= 45), ]
filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss Causal HUS with STEC.csv")
write.csv(pano.with.HUS.timeline.STEC.causal, filename)
pano.with.HUS.timeline.STEC.causal.only <- pano.with.HUS.timeline.STEC.causal[which(apply(pano.with.HUS.timeline.STEC.causal, 1, function(x){!any(grepl("DIA",x)) & !any(grepl("AKI",x))})), ]
pano.with.HUS.timeline.STEC.causal.AKI.only <- pano.with.HUS.timeline.STEC.causal[which(apply(pano.with.HUS.timeline.STEC.causal, 1, function(x){!any(grepl("DIA",x)) & any(grepl("AKI",x))})), ]
pano.with.HUS.timeline.STEC.causal.DIA.only <- pano.with.HUS.timeline.STEC.causal[which(apply(pano.with.HUS.timeline.STEC.causal, 1, function(x){any(grepl("DIA",x)) & !any(grepl("AKI",x))})), ]
pano.with.HUS.timeline.STEC.causal.AKI.DIA <- pano.with.HUS.timeline.STEC.causal[which(apply(pano.with.HUS.timeline.STEC.causal, 1, function(x){any(grepl("DIA",x)) & any(grepl("AKI",x))})), ]


length(which(pano.with.HUS.timeline.STEC.causal$time_from_FBI_to_AKI >= 0 & pano.with.HUS.timeline.STEC.causal$time_from_FBI_to_AKI <= 90))

pano.with.HUS.timeline.STEC.causal.DIA <- pano.with.HUS.timeline.STEC.causal[which(apply(pano.with.HUS.timeline.STEC.causal, 1, function(x){any(grepl("DIA",x))})), ]

pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_AKI
pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_DIA

# number of people that have short-term dialysis in the 30 days after FBI, and also have causal AKI
length(which(pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_AKI >= 0 & pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_AKI <= 90 & pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_DIA >= 0 & pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_DIA <= 30 & pano.with.HUS.timeline.STEC.causal.DIA$time_on_dialysis <= 30))

# number of people that don't have any AKI, but have short-term dialysis in the 30 days after FBI
length(which(is.na(pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_AKI) & pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_DIA >= 0 & pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_DIA <= 30 & pano.with.HUS.timeline.STEC.causal.DIA$time_on_dialysis <= 30))

# number of people that have AKI in the week prior to FBI, and short-term dialysis in the 30 days after FBI
length(which((pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_AKI < 0 & pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_AKI >= -7) & pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_DIA >= 0 & pano.with.HUS.timeline.STEC.causal.DIA$time_from_FBI_to_DIA <= 30 & pano.with.HUS.timeline.STEC.causal.DIA$time_on_dialysis <= 30))


length(which(pano.with.HUS.timeline.STEC.causal.AKI.only$time_from_FBI_to_AKI >= 0 & pano.with.HUS.timeline.STEC.causal.AKI.only$time_from_FBI_to_AKI <= 90))


pano.with.HUS.timeline.STEC.not.causal <- pano.with.HUS.timeline.STEC[which(pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS < 1 | pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS > 45), ]

pano.with.HUS.timeline.STEC.not.causal$time_from_FBI_to_HUS
pano.with.HUS.timeline.STEC.not.causal$time_from_FBI_to_AKI
pano.with.HUS.timeline.STEC.not.causal$time_from_FBI_to_DIA
pano.with.HUS.timeline.STEC.not.causal$time_on_dialysis



pano.with.HUS.timeline.salmonella <- pano.with.HUS.timeline[which(pano.with.HUS.timeline$FBI1 == "Salmonella Infection"), ]
pano.with.HUS.timeline.shigella <- pano.with.HUS.timeline[which(pano.with.HUS.timeline$FBI1 == "Shigella Infection"), ]
pano.with.HUS.timeline.yersinia <- pano.with.HUS.timeline[which(pano.with.HUS.timeline$FBI1 == "Yersinia infection"), ]

length(which(apply(pano.with.HUS.timeline.STEC, 1, function(x){any(grepl("AKI", x))})))
pano.with.HUS.timeline.STEC[which(apply(pano.with.HUS.timeline.STEC, 1, function(x){any(grepl("AKI", x))})), c(1:6, 30:36)]


### does anyone with STEC have CKD, ESKD, KT?
any(apply(pano.with.HUS.timeline.STEC, 1, function(x){any(grepl("CKD|ESKD|KT",x))}))

pano.with.HUS.timeline.STEC[ ,c(1:6, 30:36)]
pano.with.HUS.timeline.salmonella$time_from_FBI_to_HUS
pano.with.HUS.timeline.shigella$time_from_FBI_to_HUS
pano.with.HUS.timeline.yersinia$time_from_FBI_to_HUS

### when do FBI occur for people with STEC?
### how many have FBI occurring before any kidney outcomes
length(which(apply(pano.with.HUS.timeline.STEC[ , 2:15], 1, function(x){which(grepl("FBI", x)) == 1})))

## who had only HUS
HUS.STEC.kidney.outcomes.after.FBI <- pano.with.HUS.timeline.STEC[which(apply(pano.with.HUS.timeline.STEC[ , 2:ncol(pano.with.HUS.timeline.STEC)], 1, function(x){which(grepl("FBI", x)) == 1})), ]

sum(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){!any(grepl("AKI|CKD|ESKD|DIA|KT", x))}))
STEC.HUS.only <- HUS.STEC.kidney.outcomes.after.FBI[which(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){!any(grepl("AKI|CKD|ESKD|DIA|KT", x))})), ]
STEC.HUS.only$t1t2
### how many have HUS in the causal window
length(which(STEC.HUS.only$t1t2 >= 1 & STEC.HUS.only$t1t2 <= 45))
### the other has HUS at the same time as FBI 
STEC.HUS.only$t1t2

## who had HUS + AKI only
sum(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("AKI", x)) & !any(grepl("CKD|ESKD|DIA|KT", x))}))
STEC.HUS.AKI.only <- HUS.STEC.kidney.outcomes.after.FBI[which(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("AKI", x)) & !any(grepl("CKD|ESKD|DIA|KT", x))})), ]
STEC.HUS.AKI.only[ , c(1:4, 30:31)]
length(which(STEC.HUS.AKI.only$t1t2 >= 1 & STEC.HUS.AKI.only$t1t2 <= 45))
length(which(STEC.HUS.AKI.only$t2t3 == 0))
STEC.HUS.AKI.only[which(STEC.HUS.AKI.only$t2t3 != 0), c(1:4, 31)]

STEC.HUS.AKI.only[ , c(1:4, 30:35)]
### who had HUS + AKI + CKD
sum(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("AKI", x)) & any(grepl("CKD", x))})) ### none

### who had HUS + AKI + ESKD 
sum(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("AKI", x)) & any(grepl("ESKD", x))})) ### none

### who had HUS + AKI + DIA only 
sum(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("AKI", x)) & any(grepl("DIA", x)) & !any(grepl("CKD|ESKD|KT", x))}))
STEC.HUS.AKI.DIA <- HUS.STEC.kidney.outcomes.after.FBI[which(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("AKI", x)) & any(grepl("DIA", x))} & !any(grepl("CKD|ESKD|KT", x)))), ]
STEC.HUS.AKI.DIA[ , c(1:5, 30:32)]

### who had HUS + AKI + KT
sum(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("AKI", x)) & any(grepl("KT", x))}))

### do any have CKD or ESKD or KT?
sum(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("CKD|ESKD|KT", x))})) ### no

### who had HUS + DIA only
sum(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("DIA", x)) & !any(grepl("CKD|ESKD|AKI|KT", x))}))
STEC.HUS.DIA <- HUS.STEC.kidney.outcomes.after.FBI[which(apply(HUS.STEC.kidney.outcomes.after.FBI, 1, function(x){any(grepl("DIA", x)) & !any(grepl("CKD|ESKD|AKI|KT", x))})), ]
STEC.HUS.DIA[ , c(1:4, 30:33)]


STEC.kidney.outcomes.before.FBI <- pano.with.HUS.timeline.STEC[which(apply(pano.with.HUS.timeline.STEC[ , 2:ncol(pano.with.HUS.timeline.STEC)], 1, function(x){which(grepl("FBI", x)) != 1})), ]
STEC.kidney.outcomes.before.FBI[, c(1:5, 30:35)]


### anyone who had dialysis
HUS.STEC.dialysis <- pano.with.HUS.timeline.STEC[which(apply(pano.with.HUS.timeline.STEC, 1, function(x){any(grepl("DIA", x))})), ]
HUS.STEC.dialysis.studyid <- HUS.STEC.dialysis$studyid

### load dialysis data - find all the dialysis visits
dialysis <- read.csv("Data/coh1_dia.csv")
dialysis <- dialysis[order(dialysis$studyid, dialysis$ADDATE), ]

HUS.STEC.all.dialysis <- dialysis[which(dialysis$studyid %in% HUS.STEC.dialysis.studyid), ]
time.on.dialysis <- numeric(length(HUS.STEC.dialysis.studyid))

for(i in 1:length(HUS.STEC.dialysis.studyid)){
  temp <- HUS.STEC.all.dialysis[which(HUS.STEC.all.dialysis$studyid == HUS.STEC.dialysis.studyid[i]), ]
  time.on.dialysis[i] <- diff(range(as.Date(temp$ADDATE)))
}

time.on.dialysis+1

HUS.STEC.dialysis[ , c(1:5, 30:32)]

### when does first dialysis occur in relation to FBI
DIA.date.col <- apply(HUS.STEC.dialysis, 1, function(x){which(grepl("DIA", x)) + 14})
colnames(HUS.STEC.dialysis)[apply(HUS.STEC.dialysis, 1, function(x){which(grepl("DIA", x)) + 14})]
FBI.date.col <- apply(HUS.STEC.dialysis, 1, function(x){which(grepl("FBI", x)) + 14})

for(i in 1:nrow(HUS.STEC.dialysis)){
  HUS.STEC.dialysis$time_from_FBI_to_DIA[i] <- as.Date(HUS.STEC.dialysis[i, DIA.date.col[i]]) - as.Date(HUS.STEC.dialysis[i, FBI.date.col[i]])
}

HUS.STEC.dialysis[which(apply(HUS.STEC.dialysis, 1, function(x){any(grepl("AKI", x))})), c(1:6, 30:32, 49)]
time.on.dialysis[which(apply(HUS.STEC.dialysis, 1, function(x){any(grepl("AKI", x))}))]
HUS.STEC.dialysis[, c(1:6, 30:32, 49)]



### ALL PEPOLE WITH HUS in 1-45 days after FBI
length(which(pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS >= 1 & pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS <= 45))
causal.pano.with.HUS.timeline.STEC <- pano.with.HUS.timeline.STEC[which(pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS >= 1 & pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS <= 45), ]


#### ALL PEOPLE WITH HUS + AKI in causal window 
all.HUS.and.AKI <- causal.pano.with.HUS.timeline.STEC[which(apply(causal.pano.with.HUS.timeline.STEC, 1, function(x){any(grepl("AKI", x))})), ]
all.HUS.and.AKI$time_from_FBI_to_AKI <- NA
AKI.date.col <- apply(all.HUS.and.AKI, 1, function(x){which(grepl("AKI", x)) + 14})
FBI.date.col <-  apply(all.HUS.and.AKI, 1, function(x){which(grepl("FBI", x)) + 14})

for(i in 1:nrow(all.HUS.and.AKI)){
  all.HUS.and.AKI$time_from_FBI_to_AKI[i] <- as.Date(all.HUS.and.AKI[i, AKI.date.col[i]]) - as.Date(all.HUS.and.AKI[i, FBI.date.col[i]])
}
all.HUS.and.AKI$time_from_FBI_to_AKI


### median time from FBI to 1st event (HUS), median age, % male

panorama <- read.csv("R:/bcrandles-15-180/Data-Transfers/Panorama/panorama_final.csv")
panorama.causal.HUS <- panorama[which(panorama$studyid %in% causal.pano.with.HUS.timeline.STEC$studyid), ]
panorama.causal.HUS <- panorama.causal.HUS[order(panorama.causal.HUS$studyid), ]

causal.pano.with.HUS.timeline.STEC <- causal.pano.with.HUS.timeline.STEC[order(causal.pano.with.HUS.timeline.STEC$studyid), ]

panorama.causal.HUS$studyid == causal.pano.with.HUS.timeline.STEC$studyid

causal.pano.with.HUS.timeline.STEC$FBI_age <- panorama.causal.HUS$onset_age
causal.pano.with.HUS.timeline.STEC$sex <- panorama.causal.HUS$sex

causal.pano.with.HUS.timeline.STEC$HUS_age <- causal.pano.with.HUS.timeline.STEC$FBI_age + causal.pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS/365

median(causal.pano.with.HUS.timeline.STEC$HUS_age)
causal.pano.with.HUS.timeline.STEC$HUS_age

median(causal.pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS)
range(causal.pano.with.HUS.timeline.STEC$time_from_FBI_to_HUS)

table(causal.pano.with.HUS.timeline.STEC$sex)
table(causal.pano.with.HUS.timeline.STEC$sex)/48
### 33.33 % male


### potential exposed visits - who has visits for potential exposures in the same 1-45 day window prior to HUS

pot.exp <- read.csv("/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/test_potexp_new_visits.csv")
pot.exp <- read.csv("/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")

HUS.date.col <- apply(causal.pano.with.HUS.timeline.STEC, 1, function(x){which(grepl("HUS", x)) + 14})

causal.pano.with.HUS.timeline.STEC$visit_flag <- 0
causal.pano.with.HUS.timeline.STEC$visit_source <- NA
for(i in 1:nrow(causal.pano.with.HUS.timeline.STEC)){
  visits <- pot.exp[which(pot.exp$studyid == causal.pano.with.HUS.timeline.STEC$studyid[i]), ]
  if(any(as.Date(causal.pano.with.HUS.timeline.STEC[i, HUS.date.col[i]]) - as.Date(visits$date) >= 1 & as.Date(causal.pano.with.HUS.timeline.STEC[i, HUS.date.col[i]]) - as.Date(visits$date) <= 45)){
    causal.pano.with.HUS.timeline.STEC$visit_flag[i] <- 1
    causal.pano.with.HUS.timeline.STEC$visit_date[i] <- visits$date[which(as.Date(causal.pano.with.HUS.timeline.STEC[i, HUS.date.col[i]]) - as.Date(visits$date) >= 1 & as.Date(causal.pano.with.HUS.timeline.STEC[i, HUS.date.col[i]]) - as.Date(visits$date) <= 45)]
    source <- visits$source[which(as.Date(causal.pano.with.HUS.timeline.STEC[i, HUS.date.col[i]]) - as.Date(visits$date) >= 1 & as.Date(causal.pano.with.HUS.timeline.STEC[i, HUS.date.col[i]]) - as.Date(visits$date) <= 45)]
    if(all(source == 1)){
      causal.pano.with.HUS.timeline.STEC$visit_source[i] <- "hosp"
    } else if(all(source == 2)){
      causal.pano.with.HUS.timeline.STEC$visit_source[i] <- "phys"
    }
    else {
      causal.pano.with.HUS.timeline.STEC$visit_source[i] <- "both"
    }
  }
}

sum(causal.pano.with.HUS.timeline.STEC$visit_flag)

table(causal.pano.with.HUS.timeline.STEC$visit_source)


pano.with.HUS.timeline.shigella
visits <- pot.exp[which(pot.exp$studyid == pano.with.HUS.timeline.shigella$studyid), ]
visits$date
pano.with.HUS.timeline.shigella$t2
as.Date(pano.with.HUS.timeline.shigella$t2) - as.Date(visits$date)





