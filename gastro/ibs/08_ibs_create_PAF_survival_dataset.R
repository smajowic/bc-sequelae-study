### Purpose: create survival data set for adjusted PAFs for IBS
###           Divide into 13 exposures + potential exposures
###           REVISED JULY -  STRICT STUDY PERIOD 2008-2014
###           REVISION AUGUST - REMOVE SERVUNITS < 0 IN MSP 
### Author: Bryn Crandles
### R version: 4.0.5
### Date: August 2023


library(dplyr)
library(tidyr)
library(survival)
rm(list = ls())
setwd("R:/bcrandles-15-180/Gastro/Gastro-V2/")

### Load data
panorama <- read.csv("R:/bcrandles-15-180/Data-Transfers/Panorama/panorama_final.csv")
panorama <- panorama[-which(panorama$SURV_CONDITION == "Botulism"), ]
panorama$onset_data_estimate <- as.Date(panorama$onset_data_estimate, tryFormats = c("%m/%d/%y"))
# CCI data
CCI.data <- readr::read_csv("R:/working/zchen-15-180/DATA/cci_full.csv")
colnames(CCI.data)[1] <- "studyid"
CCI.data$date <- as.Date(CCI.data$date)

# IBS data
IBS <- read.csv("Data/19-08-2023 17h13m43s IBS Revised Wash In Years 2008-2014 V3.csv")# Old IBS data - exclude these people

IBS.old <- read.csv("R:/bcrandles-15-180/Gastro/Gastro-V2/Data/19-08-2023 17h02m21s IBS All Data (with people with exclusions) 2003 to 2014 V2.csv")
IBS.exclude.studyid <-IBS.old$studyid[-which(IBS.old$studyid %in%IBS$studyid)]
### calculate CCI before IBS events
# Function to attach accumulated CCI and income band
source("R:/bcrandles-15-180/Gastro/Events_with_CCI_IB.R")


# only want people with one of 13 FBIs vs. purely unexposed people

# registry data - birth dates
reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv") 
reg$birth_date <- as.Date(reg$birth_date, tryFormats = c("%m/%d/%Y"))


# load potential exposures
# potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")[ ,-1]
potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_2023-06-14.csv")[ ,-1]
# remove people who have causal FBI before IBS from potential exposures
IBS.causal <- read.csv("Data/20-08-2023 18h43m20s Causal IBS Timeline.csv")
potexp <- potexp %>% filter(!(studyid %in% IBS.causal$studyid))

# registry start dates, starting from 2003
all.reg <- readr::read_csv("Data/allreg_with_reg_start_and_end_date_May3.csv")[ ,-1]


# join reg start and end to birth dates
all.reg <- left_join(all.reg, reg[ ,c(1, 4)], by = "studyid")
### calculate registry start and end ages
all.reg$start_age <- as.numeric(as.Date(all.reg$reg_start_date) - as.Date(all.reg$birth_date))/365
all.reg$end_age <- as.numeric(as.Date(all.reg$reg_end_date) - as.Date(all.reg$birth_date))/365
### only get those with infection or pure unexposed 
#all.reg.2 <- all.reg[which(all.reg$studyid %in% panorama$studyid | all.reg$studyid %in% unexposed.studyid), ]
all.reg.2 <- all.reg
### remove those that had prevalent IBS from analysis
all.reg.3 <- all.reg.2[-which(all.reg.2$studyid %in%IBS.exclude.studyid), ]

# length(which(all.reg$studyid %in% panorama$studyid))
# length(which(all.reg$studyid %in% unexposed.studyid))

start.age.all.2 <- all.reg.3 %>% select(studyid, start_age)
end.age.all.2 <- all.reg.3 %>% select(studyid, end_age)

# income band data
ib <- readr::read_csv("R:/working/zchen-15-180/DATA/ib_coh1_coh3_quintile.csv")[,-1]


### people who died
death1 <- read.csv("R:/working/zchen-15-180/DATA/death_coh1.csv")
death3 <- readr::read_csv("R:/working/zchen-15-180/DATA/death_coh3.csv")
death <- rbind(death1, death3)
death <- death[order(death$studyid, death$deathdtccyy, death$deathdtmm, death$deathdtdd), ]
death$date <- paste(death$deathdtccyy,"-", death$deathdtmm, "-", death$deathdtdd, sep = "")
death$death_date <- as.Date(death$date)

death <- death %>% select(studyid, death_date)
### remove those who had prevalent IBS from analysis
death <- death[-which(death$studyid %in% IBS.exclude.studyid),]
#death <- left_join(death, reg.new, by = "studyid")
### join to registry data
death <- left_join(death, all.reg.3, by = "studyid")
### add sex variable
death <- left_join(death, reg[ , c(1,3)], by = "studyid")
death$death_age <- (as.Date(death$death_date) - as.Date(death$birth_date))/365
death$death_year <- substr(death$death_date, 1, 4)

### get those who died before registry end 
death2 <- death %>% filter(death_date <= as.Date("2014-12-31")) %>% filter(death_date <= reg_end_date | is.na(reg_end_date))


death.new <- distinct(death2)

#### DATA SET 1: TIME INDEPENDENT COVARIATES
### sex, start age, end age
### For people with IBS, end age is IBS age

### start age for people with IBS
IBS.2 <- IBS
IBS.2 <- left_join(IBS.2, start.age.all.2, by = "studyid")
study.start.and.stop.df <- IBS.2 %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date, tstop =IBS_age, tstop_date =IBS_date)
any(is.na(study.start.and.stop.df$tstart))
length(which(is.na(study.start.and.stop.df$tstart)))


### who is in panorama
### who has 
na.reg.studyid <- study.start.and.stop.df$studyid[which(is.na(study.start.and.stop.df$tstart))]

length(which(na.reg.studyid %in% unique(panorama$studyid)))
length(which(study.start.and.stop.df$tstart < 0))

colnames(study.start.and.stop.df)
study.start.and.stop.df$event <- 1

sum(study.start.and.stop.df$event)




# people without IBS who die
study.start.and.stop.df.2 <- distinct(death2) %>% filter(!(studyid %in% study.start.and.stop.df$studyid)) %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date, tstop = death_age, tstop_date = death_date)
study.start.and.stop.df.2$event <- 0


length(which(is.na(study.start.and.stop.df.2$tstart)))
length(which(is.na(study.start.and.stop.df.2$tstart_date)))


# people without IBS and who do not die
# add sex variable
all.reg.3 <- left_join(all.reg.3, reg[ , c(1, 3)],by = "studyid")
study.start.and.stop.df.3 <- all.reg.3 %>% filter(!(studyid %in% study.start.and.stop.df$studyid)) %>% filter(!(studyid %in% study.start.and.stop.df.2$studyid)) %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date, tstop = end_age, tstop_date = reg_end_date)
study.start.and.stop.df.3$event <- 0

str(study.start.and.stop.df)
str(study.start.and.stop.df.2)
str(study.start.and.stop.df.3)


### make sure all dates are in date format before combining
study.start.and.stop.df$tstart_date <- as.Date(study.start.and.stop.df$tstart_date)
study.start.and.stop.df$tstop_date <- as.Date(study.start.and.stop.df$tstop_date)

study.start.and.stop.df.2$tstart_date <- as.Date(study.start.and.stop.df.2$tstart_date)
study.start.and.stop.df.2$tstop_date <- as.Date(study.start.and.stop.df.2$tstop_date)

study.start.and.stop.df.3$tstart_date <- as.Date(study.start.and.stop.df.3$tstart_date)
study.start.and.stop.df.3$tstop_date <- as.Date(study.start.and.stop.df.3$tstop_date)


study.start.and.stop.df.all <- rbind(study.start.and.stop.df, study.start.and.stop.df.2, study.start.and.stop.df.3)

# remove people with no registry information
study.start.and.stop.df.all.2 <- study.start.and.stop.df.all[-which(is.na(study.start.and.stop.df.all$tstart)), ]


# remove people with panorama who had onset date before any registry data 
panorama$onset_data_estimate <- as.Date(panorama$onset_data_estimate, tryFormats = c("%m/%d/%y"))
#panorama$onset_data_estimate

panorama.reg <- left_join(panorama, all.reg.3, by = c("studyid"))

panorama.before <- panorama.reg[which(panorama.reg$onset_data_estimate < panorama.reg$reg_start_date), ]
### get rid of ppl before
panorama.reg <- panorama.reg[which(panorama.reg$onset_data_estimate >= panorama.reg$reg_start_date), ]

# ## divide into different pathogens
# campy <- panorama.reg %>% filter(SURV_CONDITION == "Campylobacter Infection")
# salmonella <- panorama.reg %>% filter(SURV_CONDITION == "Salmonella Infection")
# s.paratyphi <- panorama.reg %>% filter(SURV_CONDITION == "Paratyphoid Fever")
# s.typhi <- panorama.reg %>% filter(SURV_CONDITION == "Typhoid Fever")
# yersinia <- panorama.reg %>% filter(SURV_CONDITION == "Yersinia infection")
# shigella <- panorama.reg %>% filter(SURV_CONDITION == "Shigella Infection")
# crypto <- panorama.reg %>% filter(SURV_CONDITION == "Cryptosporidium Infection")
# cyclospora <- panorama.reg %>% filter(SURV_CONDITION == "Cyclospora Infection")
# hepA <- panorama.reg %>% filter(SURV_CONDITION == "Hepatitis A") 
# giardia <- panorama.reg %>% filter(SURV_CONDITION == "Giardia Infection")
# listeria <- panorama.reg %>% filter(SURV_CONDITION == "Listeria Infection (invasive)")
# STEC <- panorama.reg %>% filter(SURV_CONDITION == "Escherichia coli Infection (shiga-toxigenic)")

panorama.before.studyid <- unique(panorama.before$studyid)

study.start.and.stop.df.all.3 <- study.start.and.stop.df.all.2[-which(study.start.and.stop.df.all.2$studyid %in% panorama.before.studyid), ]

# remove people with potential exposures who had onset date before any registry data 
potexp <- left_join(potexp, all.reg.3, by = "studyid")
length(which(potexp$date < potexp$reg_start_date))

potexp.before <- potexp[which(potexp$date < potexp$reg_start_date), ]
potexp.before.studyid <- unique(potexp.before$studyid)

potexp2 <- potexp %>% filter(date >= reg_start_date)


# for cleanliness, remove people who have potential exposures before registry start 
study.start.and.stop.df.all.3 <- study.start.and.stop.df.all.3[-which(study.start.and.stop.df.all.3$studyid %in% potexp.before.studyid), ]
sum(study.start.and.stop.df.all.3$event)


### remove ppl with tstart = tstop
study.start.and.stop.df.all.4 <- study.start.and.stop.df.all.3[-which(study.start.and.stop.df.all.3$tstart >= study.start.and.stop.df.all.3$tstop), ]

surv.df <- tmerge(study.start.and.stop.df.all.4, study.start.and.stop.df.all.4, id = studyid, tstart = tstart, tstop = tstop, status = event(tstop, event))




### ensure in date format
study.start.and.stop.df.all.4$tstart_date <- as.Date(study.start.and.stop.df.all.4$tstart_date)
study.start.and.stop.df.all.4$tstop_date <- as.Date(study.start.and.stop.df.all.4$tstop_date)


surv.df.date <- tmerge(study.start.and.stop.df.all.4, study.start.and.stop.df.all.4, id = studyid, tstart = tstart_date, tstop = tstop_date, status = event(tstop_date, event))


sum(surv.df.date$event)
sum(surv.df.date$status)




### DATA SET 2: START AND STOP OF FBI RISK PERIODS
s <- 365.25/2 # exposure period starts 6 months after 
e <- 365.25*10 # and ends 10 years after


panorama.reg <- panorama.reg[order(panorama.reg$studyid, panorama.reg$onset_data_estimate), ]
#panorama <- panorama[-which(panorama$SURV_CONDITION == "Botulism"), ]
#panorama.first.FBI <- panorama[-which(duplicated(panorama$studyid)), ]



# start.date <- as.Date(panorama.first.FBI$onset_data_estimate) + s
# end.date <- as.Date(panorama.first.FBI$onset_data_estimate) + e

start.date <- as.Date(panorama.reg$onset_data_estimate) + s
end.date <- as.Date(panorama.reg$onset_data_estimate) + e
all(end.date > as.Date("2014-12-31"))

which(end.date <= as.Date("2014-12-31"))
# panorama.first.FBI$start_date <- start.date
# panorama.first.FBI$end_date <- end.date
# all(panorama.first.FBI$end_date > as.Date("2014-12-31")) 
# 
# birth.date <- reg %>% select(studyid, sex, birth_date)
# panorama.first.FBI <- left_join(panorama.first.FBI, birth.date, by = "studyid")

panorama.reg$start_date <- start.date
panorama.reg$end_date <- end.date
all(panorama.reg$end_date > as.Date("2014-12-31")) 

birth.date <- reg %>% select(studyid, sex, birth_date)
panorama.reg <- left_join(panorama.reg, birth.date, by = "studyid")

## divide into different pathogens
# campy <- panorama.reg %>% filter(SURV_CONDITION == "Campylobacter Infection")
# salmonella <- panorama.reg %>% filter(SURV_CONDITION == "Salmonella Infection")
# s.paratyphi <- panorama.reg %>% filter(SURV_CONDITION == "Paratyphoid Fever")
# s.typhi <- panorama.reg %>% filter(SURV_CONDITION == "Typhoid Fever")
# yersinia <- panorama.reg %>% filter(SURV_CONDITION == "Yersinia infection")
# shigella <- panorama.reg %>% filter(SURV_CONDITION == "Shigella Infection")
# crypto <- panorama.reg %>% filter(SURV_CONDITION == "Cryptosporidium Infection")
# cyclospora <- panorama.reg %>% filter(SURV_CONDITION == "Cyclospora Infection")
# hepA <- panorama.reg %>% filter(SURV_CONDITION == "Hepatitis A") 
# giardia <- panorama.reg %>% filter(SURV_CONDITION == "Giardia Infection")
# listeria <- panorama.reg %>% filter(SURV_CONDITION == "Listeria Infection (invasive)")
# STEC <- panorama.reg %>% filter(SURV_CONDITION == "Escherichia coli Infection (shiga-toxigenic)")

panorama.long <- pivot_longer(panorama.reg, cols = c("start_date", "end_date"), names_to = "FBI_event", values_to = "FBI_event_date")
## divide into different pathogens

panorama.long <- panorama.long %>% filter(studyid %in% surv.df$studyid) %>% filter(FBI_event == "start_date")
panorama.long$FBI_event_age <- (as.Date(panorama.long$FBI_event_date) - as.Date(panorama.long$birth_date))/365
panorama.long$exp <- 0
panorama.long$exp[which(panorama.long$FBI_event == "start_date")] <- 1

campy <- panorama.long %>% filter(SURV_CONDITION == "Campylobacter Infection") 
salmonella <- panorama.long %>% filter(SURV_CONDITION == "Salmonella Infection")
s.paratyphi <- panorama.long %>% filter(SURV_CONDITION == "Paratyphoid Fever")
s.typhi <- panorama.long %>% filter(SURV_CONDITION == "Typhoid Fever")
yersinia <- panorama.long %>% filter(SURV_CONDITION == "Yersinia infection")
shigella <- panorama.long %>% filter(SURV_CONDITION == "Shigella Infection")
crypto <- panorama.long %>% filter(SURV_CONDITION == "Cryptosporidium Infection")
cyclospora <- panorama.long %>% filter(SURV_CONDITION == "Cyclospora Infection")
hepA <- panorama.long %>% filter(SURV_CONDITION == "Hepatitis A") 
giardia <- panorama.long %>% filter(SURV_CONDITION == "Giardia Infection")
listeria <- panorama.long %>% filter(SURV_CONDITION == "Listeria Infection (invasive)")
STEC <- panorama.long %>% filter(SURV_CONDITION == "Escherichia coli Infection (shiga-toxigenic)")
vibrio <- panorama.long %>% filter(SURV_CONDITION == "Vibrio parahaemolyticus")

### add time dependent covariates - FBI exposures
surv.df.2 <- tmerge(surv.df, campy, campy = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$campy[which(is.na(surv.df.2$campy))] <- 0

surv.df.2 <- tmerge(surv.df.2, salmonella, salmonella = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$salmonella[which(is.na(surv.df.2$salmonella))] <- 0

surv.df.2 <- tmerge(surv.df.2, s.paratyphi, paratyphi= tdc(FBI_event_age, exp), id = studyid)
surv.df.2$paratyphi[which(is.na(surv.df.2$paratyphi))] <- 0

surv.df.2 <- tmerge(surv.df.2, s.typhi, typhi= tdc(FBI_event_age, exp), id = studyid)
surv.df.2$typhi[which(is.na(surv.df.2$typhi))] <- 0

surv.df.2 <- tmerge(surv.df.2, yersinia, yersinia = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$yersinia[which(is.na(surv.df.2$yersinia))] <- 0

surv.df.2 <- tmerge(surv.df.2, shigella, shigella = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$shigella[which(is.na(surv.df.2$shigella))] <- 0

surv.df.2 <- tmerge(surv.df.2,crypto, crypto = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$crypto[which(is.na(surv.df.2$crypto))] <- 0

surv.df.2 <- tmerge(surv.df.2, cyclospora, cyclospora = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$cyclospora[which(is.na(surv.df.2$cyclospora))] <- 0

surv.df.2 <- tmerge(surv.df.2, hepA, hepA = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$hepA[which(is.na(surv.df.2$hepA))] <- 0


surv.df.2 <- tmerge(surv.df.2, giardia, giardia = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$giardia[which(is.na(surv.df.2$giardia))] <- 0


surv.df.2 <- tmerge(surv.df.2, listeria, listeria = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$listeria[which(is.na(surv.df.2$listeria))] <- 0


surv.df.2 <- tmerge(surv.df.2, STEC, STEC = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$STEC[which(is.na(surv.df.2$STEC))] <- 0

surv.df.2 <- tmerge(surv.df.2, vibrio, vibrio = tdc(FBI_event_age, exp), id = studyid)
surv.df.2$vibrio[which(is.na(surv.df.2$vibrio))] <- 0

### date
surv.df.date.2 <- tmerge(surv.df.date, campy, campy = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$campy[which(is.na(surv.df.date.2$campy))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, salmonella, salmonella = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$salmonella[which(is.na(surv.df.date.2$salmonella))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, s.paratyphi, paratyphi= tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$paratyphi[which(is.na(surv.df.date.2$paratyphi))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, s.typhi, typhi= tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$typhi[which(is.na(surv.df.date.2$typhi))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, yersinia, yersinia = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$yersinia[which(is.na(surv.df.date.2$yersinia))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, shigella, shigella = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$shigella[which(is.na(surv.df.date.2$shigella))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, crypto, crypto = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$crypto[which(is.na(surv.df.date.2$crypto))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, cyclospora, cyclospora = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$cyclospora[which(is.na(surv.df.date.2$cyclospora))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, hepA, hepA = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$hepA[which(is.na(surv.df.date.2$hepA))] <- 0


surv.df.date.2 <- tmerge(surv.df.date.2, giardia, giardia = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$giardia[which(is.na(surv.df.date.2$giardia))] <- 0


surv.df.date.2 <- tmerge(surv.df.date.2, listeria, listeria = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$listeria[which(is.na(surv.df.date.2$listeria))] <- 0


surv.df.date.2 <- tmerge(surv.df.date.2, STEC, STEC = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$STEC[which(is.na(surv.df.date.2$STEC))] <- 0

surv.df.date.2 <- tmerge(surv.df.date.2, vibrio, vibrio = tdc(FBI_event_date, exp), id = studyid)
surv.df.date.2$vibrio[which(is.na(surv.df.date.2$vibrio))] <- 0

### potential exposures - long format

potexp2 <- potexp2[order(potexp2$studyid, potexp2$date), ]
potexp.first <- potexp2[-which(duplicated(potexp2$studyid)), ]
start.date <- as.Date(potexp.first$date) + s
end.date <- as.Date(potexp.first$date) + e
all(end.date > as.Date("2014-12-31"))

potexp.first$start_date <- start.date
potexp.first$end_date <- end.date
all(potexp.first$end_date > as.Date("2014-12-31")) 


potexp.first.2  <- potexp.first %>% select(studyid, potexp_date = date, start_date, end_date, birth_date = birth_date)
potexp.first.long <-  pivot_longer(potexp.first.2, cols = c("start_date", "end_date"), names_to = "potexp_event", values_to = "potexp_event_date")
potexp.first.long$potexp_event_age <- (as.Date(potexp.first.long$potexp_event_date) - as.Date(potexp.first.long$birth_date))/365
potexp.first.long$exp <- 0
potexp.first.long$exp[which(potexp.first.long$potexp_event == "start_date")] <- 1
potexp.first.long$potexp_event_year <- substr(potexp.first.long$potexp_event_date, 1, 4)
potexp.first.long <- as.data.frame(potexp.first.long) %>% filter(potexp_event == "start_date")
potexp.first.long <- potexp.first.long[which(potexp.first.long$studyid %in% surv.df$studyid), ]

### add potential exposures.
surv.df.2 <- tmerge(surv.df.2, potexp.first.long, potexp = tdc(potexp_event_age, exp), id = studyid)
surv.df.2$potexp[which(is.na(surv.df.2$potexp))] <- 0
surv.df.date.2 <- tmerge(surv.df.date.2, potexp.first.long, potexp = tdc(potexp_event_date, exp), id = studyid)
surv.df.date.2$potexp[which(is.na(surv.df.date.2$potexp))] <- 0

surv.df.date.2$year <- substr(surv.df.date.2$tstop, 1, 4)

surv.df.date.2.with.CCI.and.IB <- Events_with_CCI_IB(surv.df.date.2, "tstop", "year", CCI.data, ib, "studyid")

surv.df.date.2.with.CCI.and.IB$campy[which(is.na(surv.df.date.2.with.CCI.and.IB$campy))] <- 0

all(surv.df.2$studyid == surv.df.date.2.with.CCI.and.IB$studyid)
all(surv.df.2$exp == surv.df.date.2.with.CCI.and.IB$exp)
all(surv.df.2$status == surv.df.date.2.with.CCI.and.IB$status)

colnames(surv.df.2)
surv.df.3 <- select(surv.df.2, -event, -tstart_date, -tstop_date)


surv.df.3$CCI <- surv.df.date.2.with.CCI.and.IB$CCI_cat
surv.df.3$income_band <- surv.df.date.2.with.CCI.and.IB$income_band


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss IBS Survival Data for PAFs V3.csv")

readr::write_csv(surv.df.3, filename)



