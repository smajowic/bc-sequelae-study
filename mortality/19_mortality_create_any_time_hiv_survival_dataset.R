### Purpose: create survival dataset for risk analysis at any time after FBI with HIV variable S
### Any of those with 13 FBIs vs. pure unexposed individuals (no FBI and no potential exposures)
### Author: Bryn Crandles
### R version: 4.0.5
### Date: January 2024


library(dplyr)
library(tidyr)
library(survival)
rm(list = ls())
setwd("R:/bcrandles-15-180/Mortality/")

### Load data
panorama <- read.csv("R:/bcrandles-15-180/Data-Transfers/Panorama/panorama_final.csv")
panorama <- panorama[-which(panorama$SURV_CONDITION == "Botulism"), ]
panorama$onset_data_estimate <- as.Date(panorama$onset_data_estimate, tryFormats = c("%m/%d/%y"))
# CCI data
CCI.data <- readr::read_csv("R:/working/zchen-15-180/DATA/cci_full.csv")
colnames(CCI.data)[1] <- "studyid"
CCI.data$date <- as.Date(CCI.data$date)

# HIV data
HIV <- readr::read_csv("Data/11-01-2024 08h17m24s HIV Data.csv")


### calculate CCI before events
# Function to attach accumulated CCI and income band
source("R:/bcrandles-15-180/Gastro/Events_with_CCI_IB.R")


# only want people with one of 13 FBIs vs. purely unexposed people

# registry data - birth dates
reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv") 
reg$birth_date <- as.Date(reg$birth_date, tryFormats = c("%m/%d/%Y"))


potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")[ ,-1]

unexposed.studyid <- reg$studyid[-which(reg$studyid %in% unique(panorama$studyid) | reg$studyid %in% unique(potexp$studyid))]



# registry start dates, starting from 2005
all.reg <- readr::read_csv("R:/bcrandles-15-180/Rheumatological/Data/reg_start_end_date_for_rheum_2023-05-19.csv")


# join reg start and end to birth dates
all.reg <- left_join(all.reg, reg[ ,c(1, 4)], by = "studyid")
### calculate registry start and end ages
all.reg$start_age <- as.numeric(as.Date(all.reg$reg_start_date_starting_2005) - as.Date(all.reg$birth_date))/365
all.reg$end_age <- as.numeric(as.Date(all.reg$reg_end_date) - as.Date(all.reg$birth_date))/365
### only get those with one of 10 infections or pure unexposed 
all.reg.2 <- all.reg[which(all.reg$studyid %in% panorama$studyid | all.reg$studyid %in% unexposed.studyid), ]

# length(which(all.reg$studyid %in% panorama$studyid))
# length(which(all.reg$studyid %in% unexposed.studyid))

start.age.all.2 <- all.reg.2 %>% select(studyid, start_age)
end.age.all.2 <- all.reg.2 %>% select(studyid, end_age)

# income band data
ib <- readr::read_csv("R:/working/zchen-15-180/DATA/ib_coh1_coh3_quintile.csv")[,-1]


### people who died
death1 <- read.csv("R:/working/zchen-15-180/DATA/death_coh1.csv")
death3 <- read.csv("R:/working/zchen-15-180/DATA/death_coh3.csv")
death <- rbind(death1, death3)
death <- death[order(death$studyid, death$deathdtccyy, death$deathdtmm, death$deathdtdd), ]
death$date <- paste(death$deathdtccyy,"-", death$deathdtmm, "-", death$deathdtdd, sep = "")
death$death_date <- as.Date(death$date)

death <- death %>% select(studyid, death_date)
### only get those who had one of 10 est or possible infections or who were unexposed
death <- death[which(death$studyid %in% panorama$studyid | death$studyid %in% unexposed.studyid), ]

#death <- left_join(death, reg.new, by = "studyid")
### join to registry data
death <- left_join(death, all.reg.2, by = "studyid")
### add sex variable
death <- left_join(death, reg[ , c(1,3)], by = "studyid")
death$death_age <- (as.Date(death$death_date) - as.Date(death$birth_date))/365
death$death_year <- substr(death$death_date, 1, 4)


### get those who died before registry end 
death2 <- death %>% filter(death_date <= as.Date("2014-12-31")) %>% filter(death_date <= reg_end_date | is.na(reg_end_date))

death.new <- distinct(death2)

#### DATA SET 1: TIME INDEPENDENT COVARIATES
### sex, start age, end age
### For people who died

### start age for people who died
study.start.and.stop.df <- death.new %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date_starting_2005, tstop = death_age, tstop_date = death_date)
study.start.and.stop.df$event <- 1
any(is.na(study.start.and.stop.df$tstart))
length(which(is.na(study.start.and.stop.df$tstart)))


### who is in panorama
### who has 
na.reg.studyid <- study.start.and.stop.df$studyid[which(is.na(study.start.and.stop.df$tstart))]
length(which(na.reg.studyid %in% unique(panorama$studyid)))
length(which(study.start.and.stop.df$tstart < 0))


# people who do not die
# add sex variable
all.reg.2 <- left_join(all.reg.2, reg[ , c(1, 3)],by = "studyid")
study.start.and.stop.df.2 <- all.reg.2 %>% filter(!(studyid %in% study.start.and.stop.df$studyid)) %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date_starting_2005, tstop = end_age, tstop_date = reg_end_date)
study.start.and.stop.df.2$event <- 0

str(study.start.and.stop.df)
study.start.and.stop.df$tstop_date <- as.Date(study.start.and.stop.df$tstop_date)

str(study.start.and.stop.df.2)

### make sure all dates are in date format before combining
study.start.and.stop.df$tstart_date <- as.Date(study.start.and.stop.df$tstart_date)
study.start.and.stop.df$tstop_date <- as.Date(study.start.and.stop.df$tstop_date)

study.start.and.stop.df.2$tstart_date <- as.Date(study.start.and.stop.df.2$tstart_date)
study.start.and.stop.df.2$tstop_date <- as.Date(study.start.and.stop.df.2$tstop_date)



study.start.and.stop.df.all <- rbind(study.start.and.stop.df, study.start.and.stop.df.2)

# remove people with no registry information
study.start.and.stop.df.all.2 <- study.start.and.stop.df.all[-which(is.na(study.start.and.stop.df.all$tstart)), ]


# remove people with panorama who had onset date before any registry data 
panorama$onset_data_estimate <- as.Date(panorama$onset_data_estimate, tryFormats = c("%m/%d/%y"))
panorama$onset_data_estimate
panorama.reg <- left_join(panorama, all.reg.2, by = c("studyid"))
panorama.before <- panorama.reg[which(panorama.reg$onset_data_estimate < panorama.reg$reg_start_date_starting_2005), ]

panorama.before.studyid <- unique(panorama.before$studyid)

study.start.and.stop.df.all.3 <- study.start.and.stop.df.all.2[-which(study.start.and.stop.df.all.2$studyid %in% panorama.before.studyid), ]

sum(study.start.and.stop.df.all.3$event)



greater <- study.start.and.stop.df.all.3[which(study.start.and.stop.df.all.3$tstart >= study.start.and.stop.df.all.3$tstop), ]
# length(which(study.start.and.stop.df.all.2$tstart >= study.start.and.stop.df.all.2$tstop))
# sum(greater$event)
# study.start.and.stop.df.all.2 <- study.start.and.stop.df.all.2[which(study.start.and.stop.df.all.2$tstart < study.start.and.stop.df.all.2$tstop), ]
# sum(study.start.and.stop.df.all.2$event)

### remove ppl with tstart = tstop
study.start.and.stop.df.all.4 <- study.start.and.stop.df.all.3[-which(study.start.and.stop.df.all.3$tstart >= study.start.and.stop.df.all.3$tstop), ]

surv.df <- tmerge(study.start.and.stop.df.all.4, study.start.and.stop.df.all.4, id = studyid, tstart = tstart, tstop = tstop, status = event(tstop, event))

sum(surv.df$event)
sum(surv.df$status)


### ensure in date format
study.start.and.stop.df.all.4$tstart_date <- as.Date(study.start.and.stop.df.all.4$tstart_date)
study.start.and.stop.df.all.4$tstop_date <- as.Date(study.start.and.stop.df.all.4$tstop_date)


surv.df.date <- tmerge(study.start.and.stop.df.all.4, study.start.and.stop.df.all.4, id = studyid, tstart = tstart_date, tstop = tstop_date, status = event(tstop_date, event))


sum(surv.df.date$event)
sum(surv.df.date$status)


### DATA SET 2: START AND STOP OF FBI RISK PERIODS - CONSIDERING MORTALITY UP TO 1 YEAR LEATER
### SO DEFINE EXPOSURE UP TO 20 YEARS AFTER
s <- 0 # exposure period starts 0 days after
e <- 365*20 # and ends at end of study period


panorama <- panorama[order(panorama$studyid, panorama$onset_data_estimate), ]
#panorama.est.or.possible <- panorama[-which(duplicated(panorama$studyid)), ]



start.date <- as.Date(panorama$onset_data_estimate) + s
end.date <- as.Date(panorama$onset_data_estimate) + e
all(end.date >= as.Date("2014-12-31"))

## for those with death occurring on the same date as infections, let death date = AS date - 1 day

panorama.death <- left_join(panorama, death.new, by = "studyid") %>% mutate(time_from_FBI_to_death = as.Date(death_date) - as.Date(onset_data_estimate))
panorama.death.2 <- panorama.death %>% filter(time_from_FBI_to_death == 0)
### none have on same day.


panorama$start_date <- start.date
panorama$end_date <- end.date

birth.date <- reg %>% select(studyid, sex, birth_date)
panorama <- left_join(panorama, birth.date, by = "studyid")



panorama.2 <- panorama %>% select(studyid, FBI_date = onset_data_estimate, start_date, end_date, birth_date = birth_date.y)
panorama.long <-  pivot_longer(panorama.2, cols = c("start_date", "end_date"), names_to = "event", values_to = "event_date")
panorama.long$event_age <- (as.Date(panorama.long$event_date) - as.Date(panorama.long$birth_date))/365
panorama.long$exp <- 0
panorama.long$exp[which(panorama.long$event == "start_date")] <- 1
panorama.long$event_year <- substr(panorama.long$event_date, 1, 4)


panorama.long$event_date <- as.Date(panorama.long$event_date)
# convert to data frame to use in function - right now it is a tibble
panorama.long <- as.data.frame(panorama.long) 
panorama.long <- panorama.long %>% filter(event == "start_date")

### only get study ids that are in our first data set
panorama.long.2 <- panorama.long[which(panorama.long$studyid %in% surv.df$studyid), ]


# colnames(study.start.and.stop.df.all.4)
# exposure.study.start <- study.start.and.stop.df.all.4 %>% select(studyid, event_age = tstart, event_date = tstart_date)
# exposure.study.start$exp <- 0
# str(exposure.study.start)
# 
# colnames(panorama.est.or.possible.long.2)
# 
# exposure.risk.start <- panorama.est.or.possible.long.2 %>% select(studyid, event_age, event_date, exp)
# 
# exposure.df <- rbind(exposure.study.start, exposure.risk.start)


surv.df.2 <- tmerge(surv.df, panorama.long.2, exp = tdc(event_age, exp), id = studyid)

#surv.df.2.new <- tmerge(surv.df, exposure.df, exp = tdc(event_age, exp), id = studyid)


length(which(surv.df.2$exp == 1 & surv.df.2$status == 1))

surv.df.2.date <- tmerge(surv.df.date, panorama.long.2, exp = tdc(event_date, exp), id = studyid)


### ADD HIV VARIABLE
head(HIV, 10)
str(HIV$HIV_dx_date)
### add registry dates and birth dates
HIV <- left_join(HIV, all.reg.2, by = "studyid")
### only those exposed or pure unexposed
HIV <- HIV %>% filter(studyid %in% panorama.long.2$studyid | studyid %in% unexposed.studyid)
length(which(is.na(HIV$reg_start_date_starting_2005)))
HIV <- HIV %>% filter(!is.na(reg_start_date_starting_2005))
### those diagnosed before 2005 registry start date?
length(which(HIV$HIV_dx_date < HIV$reg_start_date_starting_2005))

HIV <- HIV %>% mutate(HIV_new_dx_date = ifelse(HIV_dx_date < reg_start_date_starting_2005, 
                                               as.Date(reg_start_date_starting_2005, origin = "1970-01-01"), as.Date(HIV_dx_date, origin = "1970-01-01")))
HIV$HIV_new_dx_date <- as.Date(HIV$HIV_new_dx_date, origin = "1970-01-01")
all(HIV$HIV_new_dx_date == HIV$HIV_dx_date | HIV$HIV_new_dx_date == HIV$reg_start_date_starting_2005)

HIV <- HIV %>% mutate(HIV_age = (as.Date(HIV_new_dx_date) - as.Date(birth_date))/365)
HIV.2 <- HIV %>% select(studyid, HIV_new_dx_date, HIV_age)
HIV.2$HIV = 1
surv.df.2 = tmerge(surv.df.2, HIV.2, HIV = tdc(HIV_age, HIV), id = studyid)
surv.df.2.date = tmerge(surv.df.2.date, HIV.2, HIV = tdc(HIV_new_dx_date, HIV), id = studyid)



surv.df.2 <- surv.df.2 %>% mutate(exp = coalesce(exp, 0))
surv.df.2.date <- surv.df.2.date %>% mutate(exp = coalesce(exp, 0))

surv.df.2 <- surv.df.2 %>% mutate(HIV = coalesce(HIV, 0))
surv.df.2.date <- surv.df.2.date %>% mutate(HIV = coalesce(HIV, 0))


surv.df.2.date.2 <- select(surv.df.2.date, studyid, sex, tstart, tstop, HIV, exp, status)

length(which(surv.df.2$exp == 1 & surv.df.2$status == 1))


surv.df.2.date.2$year <- substr(surv.df.2.date.2$tstop, 1, 4)

surv.df.2.date.2.with.CCI.and.IB <- Events_with_CCI_IB(surv.df.2.date.2, "tstop", "year", CCI.data, ib, "studyid")

all(surv.df.2$studyid == surv.df.2.date.2$studyid)


surv.df.2.date.2.with.CCI.and.IB$exp[which(is.na(surv.df.2.date.2.with.CCI.and.IB$exp))] <- 0



all(surv.df.2$studyid == surv.df.2.date.2.with.CCI.and.IB$studyid)
all(surv.df.2$exp == surv.df.2.date.2.with.CCI.and.IB$exp)
all(surv.df.2$status == surv.df.2.date.2.with.CCI.and.IB$status)

colnames(surv.df.2)
surv.df.3 <- select(surv.df.2, studyid, sex, start = tstart, stop = tstop, HIV, exp, status)


surv.df.3$CCI <- surv.df.2.date.2.with.CCI.and.IB$CCI_cat
surv.df.3$income_band <- surv.df.2.date.2.with.CCI.and.IB$income_band

filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss Mortality HIV Ever After Survival Data.csv")


readr::write_csv(surv.df.3, filename)
