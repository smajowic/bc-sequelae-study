### Purpose: create survival dataset for sensitivity risk analysis for IBS 
###          REVISION AUGUST 2023: REMOVE MSP CLAIMS WITH SERVUNITS <=0
### Any of those with 13 FBIs vs. pure unexposed inviduals (no FBI and no potential exposures)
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
CCI.data <- read.csv("R:/working/zchen-15-180/DATA/cci_full.csv")
colnames(CCI.data)[1] <- "studyid"
CCI.data$date <- as.Date(CCI.data$date)

#IBS data
IBS <- read.csv("Data/19-08-2023 17h13m43s IBS Revised Wash In Years 2008-2014 V3.csv")

#Old IBS data - exclude these people
IBS.old <- read.csv("R:/bcrandles-15-180/Gastro/Gastro-V2/Data/19-08-2023 17h02m21s IBS All Data (with people with exclusions) 2003 to 2014 V2.csv")

IBS.exclude.studyid <-IBS.old$studyid[-which(IBS.old$studyid %in%IBS$studyid)]

### calculate CCI before IBS events
# Function to attach accumulated CCI and income band
source("R:/bcrandles-15-180/Gastro/Events_with_CCI_IB.R")


# income band data
ib <- read.csv("R:/working/zchen-15-180/DATA/ib_coh1_coh3_quintile.csv")[,-1]

# registry data
reg <- read.csv("R:/working/zchen-15-180/DATA/reg.csv")
reg$birth_date <- as.Date(reg$birth_date, tryFormats = c("%m/%d/%Y"))


# only want people with a potential exposure vs. purely unexposed people

potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")[ ,-1]
unexposed.studyid <- reg$studyid[-which(reg$studyid %in% unique(panorama$studyid) | reg$studyid %in% unique(potexp$studyid))]


# remove people in panorama from potential exposures and from IBS data
potexp <- potexp[-which(potexp$studyid %in% panorama$studyid), ]
IBS.2 <- IBS[-which(IBS$studyid %in% unique(panorama$studyid)), ]

# remove people from potential exposures that had prevalent IBS
potexp <- potexp[-which(potexp$studyid %in% IBS.exclude.studyid), ]


all(IBS.2$studyid %in% unexposed.studyid | IBS.2$studyid %in% potexp$studyid)


# registry start dates, starting from 2003
all.reg <- readr::read_csv("Data/allreg_with_reg_start_and_end_date_May3.csv")[ ,-1]


# join reg start and end to birth dates
all.reg <- left_join(all.reg, reg[ ,c(1, 4)], by = "studyid")
### calculate registry start and end ages
all.reg$start_age <- as.numeric(as.Date(all.reg$reg_start_date) - as.Date(all.reg$birth_date))/365
all.reg$end_age <- as.numeric(as.Date(all.reg$reg_end_date) - as.Date(all.reg$birth_date))/365
### only get those with potential infection OR pure unexposed 
all.reg.2 <- all.reg[which(all.reg$studyid %in% potexp$studyid | all.reg$studyid %in% unexposed.studyid), ]
### remove those that had prevalent IBS from analysis
all.reg.3 <- all.reg.2[-which(all.reg.2$studyid %in% IBS.exclude.studyid), ]

# length(which(all.reg$studyid %in% panorama$studyid))
# length(which(all.reg$studyid %in% unexposed.studyid))

start.age.all.2 <- all.reg.3 %>% select(studyid, start_age)
end.age.all.2 <- all.reg.3 %>% select(studyid, end_age)

### people who died
death1 <- read.csv("R:/working/zchen-15-180/DATA/death_coh1.csv")
death3 <- read.csv("R:/working/zchen-15-180/DATA/death_coh3.csv")
death <- rbind(death1, death3)
death <- death[order(death$studyid, death$deathdtccyy, death$deathdtmm, death$deathdtdd), ]
death$date <- paste(death$deathdtccyy,"-", death$deathdtmm, "-", death$deathdtdd, sep = "")
death$death_date <- as.Date(death$date)

death <- death %>% select(studyid, death_date)
### only get those who had panorama or who were unexposed
death <- death[which(death$studyid %in% potexp$studyid | death$studyid %in% unexposed.studyid), ]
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
IBS.2 <- left_join(IBS.2, start.age.all.2, by = "studyid")
study.start.and.stop.df <- IBS.2 %>% select(studyid, sex, tstart = start_age, tstart_date = reg_start_date, tstop = IBS_age, tstop_date = IBS_date)
any(is.na(study.start.and.stop.df$tstart))
length(which(is.na(study.start.and.stop.df$tstart)))


na.reg.studyid <- study.start.and.stop.df$studyid[which(is.na(study.start.and.stop.df$tstart))]

length(which(study.start.and.stop.df$tstart < 0))
length(which(study.start.and.stop.df$tstop < 0))
length(which(study.start.and.stop.df$tstop < 0.5))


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


# remove people with potential exposures who had onset date before any registry data 
potexp <- left_join(potexp, all.reg.3, by = "studyid")
length(which(potexp$date < potexp$reg_start_date))


potexp.before <- potexp[which(potexp$date < potexp$reg_start_date), ]
potexp.before.studyid <- unique(potexp.before$studyid)


# for cleanliness, remove people who have potential exposures before registry start 
study.start.and.stop.df.all.3 <- study.start.and.stop.df.all.2[-which(study.start.and.stop.df.all.2$studyid %in% potexp.before.studyid), ]



length(which(study.start.and.stop.df.3$tstart >= study.start.and.stop.df.3$tstop))
greater <- study.start.and.stop.df.all.3[which(study.start.and.stop.df.all.3$tstart >= study.start.and.stop.df.all.3$tstop), ]
# length(which(study.start.and.stop.df.all.2$tstart >= study.start.and.stop.df.all.2$tstop))
# sum(greater$event)
# study.start.and.stop.df.all.2 <- study.start.and.stop.df.all.2[which(study.start.and.stop.df.all.2$tstart < study.start.and.stop.df.all.2$tstop), ]
# sum(study.start.and.stop.df.all.2$event)

### remove ppl with tstart = tstop
study.start.and.stop.df.all.4 <- study.start.and.stop.df.all.3[-which(study.start.and.stop.df.all.3$tstart >= study.start.and.stop.df.all.3$tstop), ]


### first survival data set - study start and stop times with IBS events
surv.df <- tmerge(study.start.and.stop.df.all.4, study.start.and.stop.df.all.4, id = studyid, tstart = tstart, tstop = tstop, status = event(tstop, event))

sum(surv.df$event)
sum(surv.df$status)


### ensure in date format
study.start.and.stop.df.all.4$tstart_date <- as.Date(study.start.and.stop.df.all.4$tstart_date)
study.start.and.stop.df.all.4$tstop_date <- as.Date(study.start.and.stop.df.all.4$tstop_date)


surv.df.date <- tmerge(study.start.and.stop.df.all.4, study.start.and.stop.df.all.4, id = studyid, tstart = tstart_date, tstop = tstop_date, status = event(tstop_date, event))


sum(surv.df.date$event)
sum(surv.df.date$status)




### DATA SET 2: START AND STOP OF POTENTIAL EXPOSURE RISK PERIODS
s <- 365.25/2 # exposure period starts 6 months after ????
e <- 365.25*10 # and ends 10 years after

potexp <- potexp[order(potexp$studyid, potexp$date), ]
potexp <- potexp[-which(potexp$studyid %in% potexp.before.studyid), ]
potexp.first <- potexp[-which(duplicated(potexp$studyid)), ]



start.date <- as.Date(potexp.first$date) + s
end.date <- as.Date(potexp.first$date) + e


all(end.date > as.Date("2014-12-31"))

which(end.date <= as.Date("2014-12-31"))


potexp.first$start_date <- start.date
potexp.first$end_date <- end.date
all(potexp.first$end_date > as.Date("2014-12-31")) 


potexp.first.2  <- potexp.first %>% select(studyid, potexp_date = date, start_date, end_date, birth_date = birth_date)
potexp.first.long <-  pivot_longer(potexp.first.2, cols = c("start_date", "end_date"), names_to = "event", values_to = "event_date")
potexp.first.long$event_age <- (as.Date(potexp.first.long$event_date) - as.Date(potexp.first.long$birth_date))/365
potexp.first.long$exp <- 0
potexp.first.long$exp[which(potexp.first.long$event == "start_date")] <- 1
potexp.first.long$event_year <- substr(potexp.first.long$event_date, 1, 4)


# since all end dates are after end of study (2014-12-31), we can just ignore the end of the risk period
all(potexp.first.long$event_date[which(potexp.first.long$event == "end_date")] >= as.Date("2014-12-31"))


potexp.first.long$event_date <- as.Date(potexp.first.long$event_date)
# convert to data frame to use in function - right now it is a tibble
potexp.first.long <- as.data.frame(potexp.first.long) %>% filter(event == "start_date")
#potexp.first.with.CCI <- Events_with_CCI_IB(potexp.first, "event_date", "event_age", "event_year", CCI.data, ib, "studyid")


potexp.first.long <- potexp.first.long[which(potexp.first.long$studyid %in% surv.df$studyid), ]


colnames(study.start.and.stop.df.all.4)
exposure.study.start <- study.start.and.stop.df.all.4 %>% select(studyid, event_age = tstart, event_date = tstart_date)
exposure.study.start$exp <- 0
str(exposure.study.start)


exposure.risk.start <- potexp.first.long %>% select(studyid, event_age, event_date, exp)


exposure.df <- rbind(exposure.study.start, exposure.risk.start)

### add exposures 
surv.df.2 <- tmerge(surv.df, potexp.first.long, exp = tdc(event_age, exp), id = studyid)

length(which(surv.df.2$exp == 1 & surv.df.2$status == 1))

surv.df.2.new <- tmerge(surv.df, exposure.df, exp = tdc(event_age, exp), id = studyid)
length(which(surv.df.2$exp == 1 & surv.df.2$status == 1))

surv.df.2.date <- tmerge(surv.df.date, potexp.first.long, exp = tdc(event_date, exp), id = studyid)


surv.df.2.date.2 <- select(surv.df.2.date, studyid, sex, tstart, tstop, exp, status)

length(which(surv.df.2$exp == 1 & surv.df.2$status == 1))

surv.df.2.date.2$CCI_start <- as.Date(as.Date(surv.df.2.date.2$tstop) - 365*2)

surv.df.2.date.2$year <- substr(surv.df.2.date.2$tstop, 1, 4)

surv.df.2.date.2.with.CCI.and.IB <- Events_with_CCI_IB(surv.df.2.date.2, "tstop", "year", CCI.data, ib, "studyid")

surv.df.2.date.2.with.CCI.and.IB$exp[which(is.na(surv.df.2.date.2.with.CCI.and.IB$exp))] <- 0

#write.csv(surv.df.2.date.2.with.CCI.and.IB, "IBS_sensitivity_surv_data_with_date_March_31.csv")


#write.csv(surv.df.2, "IBS_sensitivity_surv_data_with_age_and_without_CCI_IB_March_31.csv")
all(surv.df.2$studyid == surv.df.2.date.2$studyid)


# surv.df.2 <- read.csv("IBS_main_surv_data_with_age_and_without_CCI_IB_March_30.csv")[ ,-1]
# 
# surv.df.2.date.2.with.CCI.and.IB <- read.csv("IBS_main_sensitivity_data_with_date_March_31.csv")[ ,-1]

surv.df.2$exp[which(is.na(surv.df.2$exp))] <- 0

surv.df.2.date.2.with.CCI.and.IB$exp[which(is.na(surv.df.2.date.2.with.CCI.and.IB$exp))] <- 0



all(surv.df.2$studyid == surv.df.2.date.2.with.CCI.and.IB$studyid)
all(surv.df.2$exp == surv.df.2.date.2.with.CCI.and.IB$exp)
all(surv.df.2$status == surv.df.2.date.2.with.CCI.and.IB$status)

colnames(surv.df.2)
surv.df.3 <- select(surv.df.2, studyid, sex, start = tstart, stop = tstop, exp, status)


surv.df.3$CCI <- surv.df.2.date.2.with.CCI.and.IB$CCI_cat
surv.df.3$income_band <- surv.df.2.date.2.with.CCI.and.IB$income_band


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss IBS Sensitivity Survival Data V2.csv")

readr::write_csv(surv.df.3, filename)
