### Purpose: create survival data set for main risk analysis for AS
###          Any of those with 10 FBIs vs. pure unexposed individuals (no FBI and no potential exposures)
### Author: Bryn Crandles
### R version: 4.0.5
### Date: August 2023


library(dplyr)
library(tidyr)
library(survival)
rm(list = ls())
setwd("R:/bcrandles-15-180/Rheumatological/")

### Load data
panorama <- read.csv("R:/bcrandles-15-180/Data-Transfers/Panorama/panorama_final.csv")
panorama <- panorama[-which(panorama$SURV_CONDITION == "Botulism"), ]
panorama$onset_data_estimate <- as.Date(panorama$onset_data_estimate, tryFormats = c("%m/%d/%y"))
# CCI data
CCI.data <- readr::read_csv("R:/working/zchen-15-180/DATA/cci_full.csv")
colnames(CCI.data)[1] <- "studyid"
CCI.data$date <- as.Date(CCI.data$date)

# AS data
AS <- read.csv("Data/09-08-2023 11h43m12s AS Cohort V4.csv")

# Old AS data - exclude these people
AS.old <- AS %>% filter(wash_out == 0)


AS <- AS %>% filter(wash_out==0 & wash_in == 0) %>% filter(AS_date >= reg_start_date_starting_2005)

AS.exclude.studyid <- AS.old$studyid[-which(AS.old$studyid %in% AS$studyid)]

### calculate CCI before AS events
# Function to attach accumulated CCI and income band
source("R:/bcrandles-15-180/Gastro/Events_with_CCI_IB.R")


# only want people with one of 13 FBIs vs. purely unexposed people

# registry data - birth dates
reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv") 
reg$birth_date <- as.Date(reg$birth_date, tryFormats = c("%m/%d/%Y"))


potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")[ ,-1]

unexposed.studyid <- reg$studyid[-which(reg$studyid %in% unique(panorama$studyid) | reg$studyid %in% unique(potexp$studyid))]

panorama.est.or.possible <- panorama %>% filter(SURV_CONDITION != "Listeria Infection (invasive)" & SURV_CONDITION != "Vibrio parahaemolyticus" & SURV_CONDITION != "Hepatitis A")

### people with AS that are in panorama or unexposed.
AS.2 <- AS[which(AS$studyid %in% unique(panorama.est.or.possible$studyid) | AS$studyid %in% unexposed.studyid), ]



# registry start dates, starting from 2005
all.reg <- readr::read_csv("Data/reg_start_end_date_for_rheum_2023-05-19.csv")


# join reg start and end to birth dates
all.reg <- left_join(all.reg, reg[ ,c(1, 4)], by = "studyid")
### calculate registry start and end ages
all.reg$start_age <- as.numeric(as.Date(all.reg$reg_start_date_starting_2005) - as.Date(all.reg$birth_date))/365
all.reg$end_age <- as.numeric(as.Date(all.reg$reg_end_date) - as.Date(all.reg$birth_date))/365
### only get those with one of 10 infections or pure unexposed 
all.reg.2 <- all.reg[which(all.reg$studyid %in% panorama.est.or.possible$studyid | all.reg$studyid %in% unexposed.studyid), ]
### remove those that had prevalent AS from analysis
all.reg.3 <- all.reg.2[-which(all.reg.2$studyid %in% AS.exclude.studyid), ]

# length(which(all.reg$studyid %in% panorama$studyid))
# length(which(all.reg$studyid %in% unexposed.studyid))

start.age.all.2 <- all.reg.3 %>% select(studyid, start_age)
end.age.all.2 <- all.reg.3 %>% select(studyid, end_age)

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
death <- death[which(death$studyid %in% panorama.est.or.possible$studyid | death$studyid %in% unexposed.studyid), ]
### remove those who had prevalent AS from analysis
death <- death[-which(death$studyid %in% AS.exclude.studyid),]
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
### For people with AS, end age is AS age

### start age for people with AS
AS.2 <- left_join(AS.2, start.age.all.2, by = "studyid")
study.start.and.stop.df <- AS.2 %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date_starting_2005, tstop = AS_age, tstop_date = AS_date)
any(is.na(study.start.and.stop.df$tstart))
length(which(is.na(study.start.and.stop.df$tstart)))


### who is in panorama
### who has 
na.reg.studyid <- study.start.and.stop.df$studyid[which(is.na(study.start.and.stop.df$tstart))]
length(which(na.reg.studyid %in% unique(panorama$studyid)))
length(which(study.start.and.stop.df$tstart < 0))

colnames(study.start.and.stop.df)
### add event variable
study.start.and.stop.df$event <- 1

sum(study.start.and.stop.df$event)




# people without AS who die
study.start.and.stop.df.2 <- distinct(death2) %>% filter(!(studyid %in% study.start.and.stop.df$studyid)) %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date_starting_2005, tstop = death_age, tstop_date = death_date)
study.start.and.stop.df.2$event <- 0


length(which(is.na(study.start.and.stop.df.2$tstart)))
length(which(is.na(study.start.and.stop.df.2$tstart_date)))


# people without AS and who do not die
# add sex variable
all.reg.3 <- left_join(all.reg.3, reg[ , c(1, 3)],by = "studyid")
study.start.and.stop.df.3 <- all.reg.3 %>% filter(!(studyid %in% study.start.and.stop.df$studyid)) %>% filter(!(studyid %in% study.start.and.stop.df.2$studyid)) %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date_starting_2005, tstop = end_age, tstop_date = reg_end_date)
study.start.and.stop.df.3$event <- 0

str(study.start.and.stop.df)
study.start.and.stop.df$tstop_date <- as.Date(study.start.and.stop.df$tstop_date)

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
panorama.est.or.possible$onset_data_estimate <- as.Date(panorama.est.or.possible$onset_data_estimate, tryFormats = c("%m/%d/%y"))
panorama$onset_data_estimate
panorama.est.or.possible.reg <- left_join(panorama.est.or.possible, all.reg.3, by = c("studyid"))
panorama.est.or.possible.before <- panorama.est.or.possible.reg[which(panorama.est.or.possible.reg$onset_data_estimate < panorama.est.or.possible.reg$reg_start_date_starting_2005), ]

panorama.est.or.possible.before.studyid <- unique(panorama.est.or.possible.before$studyid)

study.start.and.stop.df.all.3 <- study.start.and.stop.df.all.2[-which(study.start.and.stop.df.all.2$studyid %in% panorama.est.or.possible.before.studyid), ]

sum(study.start.and.stop.df.all.3$event)



length(which(study.start.and.stop.df.3$tstart >= study.start.and.stop.df.3$tstop))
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


### DATA SET 2: START AND STOP OF FBI RISK PERIODS
s <- 0 # exposure period starts 0 days after
e <- 84 # and ends 84 days after


panorama.est.or.possible <- panorama.est.or.possible[order(panorama.est.or.possible$studyid, panorama.est.or.possible$onset_data_estimate), ]
#panorama.est.or.possible <- panorama[-which(duplicated(panorama$studyid)), ]



start.date <- as.Date(panorama.est.or.possible$onset_data_estimate) + s
end.date <- as.Date(panorama.est.or.possible$onset_data_estimate) + e


## for those with AS occurring on the same date as infections, let AS date = AS date - 1 day

panorama.AS <- left_join(panorama.est.or.possible, AS.2, by = "studyid") %>% mutate(time_from_FBI_to_AS = as.Date(AS_date) - as.Date(onset_data_estimate))
panorama.AS.2 <- panorama.AS %>% filter(time_from_FBI_to_AS == 0)
### none have on same day.

#panorama.AS.3 <- panorama.AS %>% filter(time_from_FBI_to_AS >= 0 & time_from_FBI_to_AS <= 84)

### double check that no potential exposure is duplicated
# potexp.AS.2$flag <- 0
# potexp.AS.2 <- potexp.AS.2[order(potexp.AS.2$studyid, potexp.AS.2$date),]
# 
# for(i in 2:nrow(potexp.AS.2)){
#   if(potexp.AS.2$studyid[i] == potexp.AS.2$studyid[i - 1] & (potexp.AS.2$date[i] == potexp.AS.2$date[i - 1])){
#     potexp.AS.2$flag[i] <- 1
#   }
# }
# 
# any(potexp.AS.2$flag == 1)
# 
# ## redefine potential exposure date for those who have AS and potexp on the same date
# potexp.AS.2$new_date <- (as.Date(potexp.AS.2$date) - 1)
# potexp.AS.3 <- potexp.AS.2 %>% select(studyid, date, new_date)
# 
# potexp.new <- left_join(potexp, potexp.AS.3, by = c("studyid", "date"))
# potexp.new$date <- as.Date(potexp.new$date)
# potexp.new <- potexp.new %>% mutate(new_date_2 = ifelse(is.na(new_date), date, new_date))
# potexp.new$new_date_2 <- as.Date(potexp.new$new_date_2, origin = "1970-01-01")
# all(potexp.new$new_date_2 == potexp.new$new_date | potexp.new$new_date_2 == potexp.new$date)


# new.surv.df <- tmerge(surv.df, AS, id = studyid, AS_event = event(AS_age))
# new.surv.df.date <- tmerge(surv.df.date, AS, id = studyid, AS_event = event(AS_date))



panorama.est.or.possible$start_date <- start.date
panorama.est.or.possible$end_date <- end.date

birth.date <- reg %>% select(studyid, sex, birth_date)
panorama.est.or.possible <- left_join(panorama.est.or.possible, birth.date, by = "studyid")



panorama.est.or.possible.2 <- panorama.est.or.possible %>% select(studyid, FBI_date = onset_data_estimate, start_date, end_date, birth_date = birth_date.y)
panorama.est.or.possible.long <-  pivot_longer(panorama.est.or.possible.2, cols = c("start_date", "end_date"), names_to = "event", values_to = "event_date")
panorama.est.or.possible.long$event_age <- (as.Date(panorama.est.or.possible.long$event_date) - as.Date(panorama.est.or.possible.long$birth_date))/365
panorama.est.or.possible.long$exp <- 0
panorama.est.or.possible.long$exp[which(panorama.est.or.possible.long$event == "start_date")] <- 1
panorama.est.or.possible.long$event_year <- substr(panorama.est.or.possible.long$event_date, 1, 4)


panorama.est.or.possible.long$event_date <- as.Date(panorama.est.or.possible.long$event_date)
# convert to data frame to use in function - right now it is a tibble
panorama.est.or.possible.long <- as.data.frame(panorama.est.or.possible.long) 
#panorama.est.or.possible.long.with.CCI <- Events_with_CCI_IB(panorama.est.or.possible.long, "event_date", "event_age", "event_year", CCI.data, ib, "studyid")


### only get study ids that are in our first data set
panorama.est.or.possible.long.2 <- panorama.est.or.possible.long[which(panorama.est.or.possible.long$studyid %in% surv.df$studyid), ]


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


surv.df.2 <- tmerge(surv.df, panorama.est.or.possible.long.2, exp = tdc(event_age, exp), id = studyid)


#surv.df.2.new <- tmerge(surv.df, exposure.df, exp = tdc(event_age, exp), id = studyid)


length(which(surv.df.2$exp == 1 & surv.df.2$status == 1))

surv.df.2.date <- tmerge(surv.df.date, panorama.est.or.possible.long.2, exp = tdc(event_date, exp), id = studyid)

surv.df.2 <- surv.df.2 %>% mutate(exp = coalesce(exp, 0))
surv.df.2.date <- surv.df.2.date %>% mutate(exp = coalesce(exp, 0))


surv.df.2.date.2 <- select(surv.df.2.date, studyid, sex, tstart, tstop, exp, status)

length(which(surv.df.2$exp == 1 & surv.df.2$status == 1))

#surv.df.2.date.2$CCI_start <- as.Date(as.Date(surv.df.2.date.2$tstop) - 365*2)

surv.df.2.date.2$year <- substr(surv.df.2.date.2$tstop, 1, 4)

surv.df.2.date.2.with.CCI.and.IB <- Events_with_CCI_IB(surv.df.2.date.2, "tstop", "year", CCI.data, ib, "studyid")

#surv.df.2.date.2.with.CCI.and.IB$exp[which(is.na(surv.df.2.date.2.with.CCI.and.IB$exp))] <- 0

#write.csv(surv.df.2.date.2.with.CCI.and.IB, "AS_main_surv_data_with_date_March_30.csv")


#write.csv(surv.df.2, "AS_main_surv_data_with_age_and_without_CCI_IB_March_30.csv")
all(surv.df.2$studyid == surv.df.2.date.2$studyid)


#surv.df.2 <- read.csv("AS_main_surv_data_with_age_and_without_CCI_IB_March_30.csv")[ ,-1]

#surv.df.2.date.2.with.CCI.and.IB <- read.csv("AS_main_surv_data_with_date_March_30.csv")[ ,-1]

#surv.df.2$exp[which(is.na(surv.df.2$exp))] <- 0

surv.df.2.date.2.with.CCI.and.IB$exp[which(is.na(surv.df.2.date.2.with.CCI.and.IB$exp))] <- 0



all(surv.df.2$studyid == surv.df.2.date.2.with.CCI.and.IB$studyid)
all(surv.df.2$exp == surv.df.2.date.2.with.CCI.and.IB$exp)
all(surv.df.2$status == surv.df.2.date.2.with.CCI.and.IB$status)

colnames(surv.df.2)
surv.df.3 <- select(surv.df.2, studyid, sex, start = tstart, stop = tstop, exp, status)


surv.df.3$CCI <- surv.df.2.date.2.with.CCI.and.IB$CCI_cat
surv.df.3$income_band <- surv.df.2.date.2.with.CCI.and.IB$income_band

filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AS Main Survival Data.csv")


readr::write_csv(surv.df.3, filename)
