### Purpose: create survival data set for sensitivity risk analysis for AS
###           Those with potential exposure and no FBI, vs pure unexposed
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
panorama$onset_data_estimate <- as.Date(panorama$onset_data_estimate, tryFormats = c("%m/%d/%y"))
panorama.no.botulism <- panorama[-which(panorama$SURV_CONDITION == "Botulism"), ]
# CCI data
CCI.data <- readr::read_csv("R:/working/zchen-15-180/DATA/cci_full.csv")
colnames(CCI.data)[1] <- "studyid"
CCI.data$date <- as.Date(CCI.data$date)

# income band data
ib <- readr::read_csv("R:/working/zchen-15-180/DATA/ib_coh1_coh3_quintile.csv")[,-1]

# load potential exposures
potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")[ ,-1]

# AS data
AS <- read.csv("Data/09-08-2023 11h43m12s AS Cohort V4.csv")


### Get follow up time for everyone!
### registry data
reg.2 <- readr::read_csv("R:/bcrandles-15-180/Rheumatological/Data/reg_start_end_date_for_rheum_2023-05-19.csv")
colnames(reg.2) 

reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv")
reg$birth_date <- as.Date(reg$birth_date, tryFormats =  "%m/%d/%Y") 

unexposed.studyid <- reg$studyid[-which(reg$studyid %in% unique(panorama$studyid) | reg$studyid %in% unique(potexp$studyid))]

### remove people from potential exposures that had a reported infection
potexp <- potexp %>% filter(!(studyid %in% panorama$studyid))
### remove people with RA that are in panorama 
AS.2 <- AS[-which(AS$studyid %in% unique(panorama$studyid)), ]



all.reg <- left_join(reg.2, reg, by = "studyid")
all.reg <- all.reg %>% mutate(start_age = (reg_start_date_starting_2005 - birth_date)/365, end_age = (reg_end_date - birth_date)/365)
all.reg <- all.reg %>% select(studyid, sex, birth_date, reg_start_date = reg_start_date_starting_2005, reg_end_date, start_age, end_age)

### remove people in panorama
all.reg <- all.reg %>% filter(!(studyid %in% panorama$studyid))




### death data
### people who died
death1 <- read.csv("R:/working/zchen-15-180/DATA/death_coh1.csv")
death3 <- readr::read_csv("R:/working/zchen-15-180/DATA/death_coh3.csv")
death <- rbind(death1, death3)
death <- death[order(death$studyid, death$deathdtccyy, death$deathdtmm, death$deathdtdd), ]
death$date <- paste(death$deathdtccyy,"-", death$deathdtmm, "-", death$deathdtdd, sep = "")
death$death_date <- as.Date(death$date)

death <- death %>% select(studyid, death_date)
death <- left_join(death, all.reg, by = "studyid")

### get rid of people in panorama
death <- death %>% filter(!(studyid %in% panorama$studyid))
### add sex variable
# death <- left_join(death, reg[ , c(1,3, 4)], by = "studyid")
death$death_age <- (as.Date(death$death_date) - as.Date(death$birth_date))/365
death$death_year <- substr(death$death_date, 1, 4)
death2 <- death[which(death$death_date <= death$reg_end_date | is.na(death$reg_end_date)), ]

death.new <- distinct(death2)

follow.up.death <- death.new %>% select(studyid, sex, birth_date, start = reg_start_date, start_age, stop = death_date, stop_age = death_age)



follow.up.reg.end <- all.reg %>% filter(!(studyid %in% follow.up.death$studyid))%>% select(studyid, sex,birth_date, start = reg_start_date, start_age, stop = reg_end_date, stop_age = end_age)

follow.up <- rbind(follow.up.death, follow.up.reg.end)


str(follow.up)
follow.up <- follow.up %>% filter(!is.na(start)) %>% filter(start < stop) %>% filter(start_age < stop_age)

str(follow.up)
follow.up$start <- as.Date(follow.up$start)
follow.up$stop <- as.Date(follow.up$stop)


surv.df <- tmerge(follow.up, follow.up, id = studyid, tstart = start_age, tstop = stop_age)
surv.df.date <- tmerge(follow.up, follow.up, id = studyid, tstart = start, tstop = stop)





potexp.AS <- left_join(potexp, AS.2, by = "studyid") %>% mutate(time_from_potexp_to_AS = as.Date(AS_date) - as.Date(date))
potexp.AS.2 <- potexp.AS %>% filter(time_from_potexp_to_AS == 0)


### double check that no potential exposure is duplicated
potexp.AS.2$flag <- 0
potexp.AS.2 <- potexp.AS.2[order(potexp.AS.2$studyid, potexp.AS.2$date),]

for(i in 2:nrow(potexp.AS.2)){
  if(potexp.AS.2$studyid[i] == potexp.AS.2$studyid[i - 1] & (potexp.AS.2$date[i] == potexp.AS.2$date[i - 1])){
    potexp.AS.2$flag[i] <- 1
  }
}

any(potexp.AS.2$flag == 1)

## redefine potential exposure date for those who have RA and potexp on the same date
potexp.AS.2$new_date <- (as.Date(potexp.AS.2$date) - 1)
potexp.AS.3 <- potexp.AS.2 %>% select(studyid, date, new_date)

potexp.new <- left_join(potexp, potexp.AS.3, by = c("studyid", "date"))
potexp.new$date <- as.Date(potexp.new$date)
potexp.new <- potexp.new %>% mutate(new_date_2 = ifelse(is.na(new_date), date, new_date))
potexp.new$new_date_2 <- as.Date(potexp.new$new_date_2, origin = "1970-01-01")
all(potexp.new$new_date_2 == potexp.new$new_date | potexp.new$new_date_2 == potexp.new$date)


potexp <- potexp.new
potexp$date <- potexp$new_date_2

potexp <- potexp[order(potexp$studyid, potexp$date), ]

s <- 0 # exposure period starts 0 days after
e <- 84 # and ends 84 days after

start.date <- as.Date(potexp$date) + s
end.date <- as.Date(potexp$date) + e



potexp$start_date <- start.date
potexp$end_date <- end.date

potexp <- left_join(potexp, all.reg, by = "studyid")

potexp.2  <- potexp %>% select(studyid, potexp_date = date, start_date, end_date, birth_date = birth_date)
potexp.long <-  pivot_longer(potexp.2, cols = c("start_date", "end_date"), names_to = "potexp_event", values_to = "potexp_event_date")
potexp.long$potexp_event_age <- (as.Date(potexp.long$potexp_event_date) - as.Date(potexp.long$birth_date))/365
potexp.long$exp <- 0
potexp.long$exp[which(potexp.long$potexp_event == "start_date")] <- 1
potexp.long$potexp_event_year <- substr(potexp.long$potexp_event_date, 1, 4)
#potexp.first.long <- as.data.frame(potexp.first.long) %>% filter(potexp_event == "start_date")
potexp.long <- potexp.long[which(potexp.long$studyid %in% surv.df$studyid), ]




potexp.long$potexp_event_date <- as.Date(potexp.long$potexp_event_date)



AS.2$AS_date <- as.Date(AS.2$AS_date)

AS.3 <- AS.2 %>% filter(AS_date <= reg_end_date)
## to make sure age and date formats are the same
AS.3$AS_age <- round(AS.3$AS_age, 3)
surv.df$tstart <- round(surv.df$tstart, 3)
surv.df$tstop <- round(surv.df$tstop,3)
new.surv.df <- tmerge(surv.df, AS.3, id = studyid, AS_event = event(AS_age))
new.surv.df.date <- tmerge(surv.df.date, AS.3, id = studyid, AS_event = event(AS_date))


potexp.long$potexp_event_age <- round(potexp.long$potexp_event_age, 3)

new.surv.df.2 <- tmerge(new.surv.df, potexp.long, exp = tdc(potexp_event_age, exp), id = studyid)


length(which(new.surv.df.2$exp == 1 & new.surv.df.2$AS_event == 1))

new.surv.df.date.2 <- tmerge(new.surv.df.date, potexp.long, exp = tdc(potexp_event_date, exp), id = studyid)

new.surv.df.2 <- new.surv.df.2 %>% mutate(exp = coalesce(exp, 0))
new.surv.df.date.2 <- new.surv.df.date.2 %>% mutate(exp = coalesce(exp, 0))


new.surv.df.date.2$year <- substr(new.surv.df.date.2$tstop, 1, 4)

length(which(new.surv.df.2$exp == 1 & new.surv.df.2$AS_event == 1))

source("R:/bcrandles-15-180/Gastro/Events_with_CCI_IB.R")


test <- Events_with_CCI_IB(new.surv.df.date.2[1:1000000, ], "tstop", "year", CCI.data, ib, "studyid")
test2 <- Events_with_CCI_IB(new.surv.df.date.2[1000001:2000000, ], "tstop", "year", CCI.data, ib, "studyid")
test3 <- Events_with_CCI_IB(new.surv.df.date.2[2000001:3000000, ], "tstop", "year", CCI.data, ib, "studyid")
test4 <- Events_with_CCI_IB(new.surv.df.date.2[3000001:4000000, ], "tstop", "year", CCI.data, ib, "studyid")
test5 <- Events_with_CCI_IB(new.surv.df.date.2[4000001:5000000, ], "tstop", "year", CCI.data, ib, "studyid")
test6 <- Events_with_CCI_IB(new.surv.df.date.2[5000001:6000000, ], "tstop", "year", CCI.data, ib, "studyid")
test7 <- Events_with_CCI_IB(new.surv.df.date.2[6000001:nrow(new.surv.df.date.2), ], "tstop", "year", CCI.data, ib, "studyid")

#new.surv.df.date.2.with.CCI.and.IB <- Events_with_CCI_IB(new.surv.df.date.2, "tstop", "year", CCI.data, ib, "studyid")
new.surv.df.date.2.with.CCI.and.IB <- rbind(test, test2, test3, test4, test5, test6, test7)
new.surv.df.date.2.with.CCI.and.IB <- new.surv.df.date.2.with.CCI.and.IB %>% mutate(exp = coalesce(exp, 0))


colnames(new.surv.df.2)
new.surv.df.3 <- select(new.surv.df.2, studyid, tstart, tstop, AS_event, sex, exp)


all(new.surv.df.3$studyid == new.surv.df.date.2.with.CCI.and.IB$studyid)
all(new.surv.df.3$exp == new.surv.df.date.2.with.CCI.and.IB$exp)


new.surv.df.3$CCI <- new.surv.df.date.2.with.CCI.and.IB$CCI_cat
new.surv.df.3$income_band <- new.surv.df.date.2.with.CCI.and.IB$income_band


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AS Sensitivity Survival Data.csv")


readr::write_csv(new.surv.df.3, filename)