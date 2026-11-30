### Purpose: create survival data set for main risk analysis for AU   
###          Those with 10 pathogens vs pure unexposed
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

### Au data
AU <- read.csv("Data/09-08-2023 09h41m03s AU Study Period Episodes V2.csv")



# RA.2 <- read.csv("Data/07-08-2023 07h59m16s RA Episodes Study Period V3.csv")
# RA.3 <- RA.2 %>% filter(RA_date >= reg_start_date_starting_2005)
# 

### old ReA data - not applicable to ReA.
# RA.old <- read.csv("Data/07-08-2023 07h58m45s All RA Episodes V3.csv")


### Get follow up time for everyone!
### registry data
reg.2 <- readr::read_csv("R:/bcrandles-15-180/Rheumatological/Data/reg_start_end_date_for_rheum_2023-05-19.csv")
colnames(reg.2) 

reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv")
reg$birth_date <- as.Date(reg$birth_date, tryFormats =  "%m/%d/%Y") 

unexposed.studyid <- reg$studyid[-which(reg$studyid %in% unique(panorama$studyid) | reg$studyid %in% unique(potexp$studyid))]

panorama.est.or.possible <- panorama %>% filter(SURV_CONDITION != "Listeria Infection (invasive)" & SURV_CONDITION != "Vibrio parahaemolyticus" & SURV_CONDITION != "Hepatitis A")

### people with RA that are in panorama or unexposed.
AU.2 <- AU[which(AU$studyid %in% unique(panorama.est.or.possible$studyid) | AU$studyid %in% unexposed.studyid), ]



all.reg <- left_join(reg.2, reg, by = "studyid")
all.reg <- all.reg %>% mutate(start_age = (reg_start_date_starting_2005 - birth_date)/365, end_age = (reg_end_date - birth_date)/365)
all.reg <- all.reg %>% select(studyid, sex, birth_date, reg_start_date = reg_start_date_starting_2005, reg_end_date, start_age, end_age)

### get only people with one of 10 FBIs or unexposed
all.reg <- all.reg %>% filter((studyid %in% panorama.est.or.possible$studyid) | (studyid %in% unexposed.studyid))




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

### get only people with one of 10 FBIs vs. unexposed
death <- death %>% filter((studyid %in% panorama.est.or.possible$studyid) | (studyid %in% unexposed.studyid))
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
follow.up <- follow.up %>% filter(!is.na(start)) %>% filter(start < stop)

str(follow.up)
follow.up$start <- as.Date(follow.up$start)
follow.up$stop <- as.Date(follow.up$stop)


#### IF I HAVE TIME LATER, REMOVE RISK PERIODS OF 1 YEAR AFTER EACH REA EPISODE (NOT AT RISK FOR 1 YEAR AFTER) 

### FOR THE SAKE OF TIME, NOW IGNORE THIS BECAUSE I TRIED SOMETHING AND IT DOESN'T WORK.


# RA.3 <- left_join(RA.2, follow.up, by = "studyid")
# RA.4 <- RA.3 %>% filter(RA_date < stop)

# RA.new <- RA.4 %>% mutate(risk_stop_date = as.Date(as.Date(RA_date) + 1))
# RA.new <- RA.new %>% mutate(risk_start_date = as.Date(as.Date(RA_date) + 365))
# RA.risk.stop.start <- RA.new %>% select(studyid, risk_stop_date, risk_start_date)
# RA.new.2 <- RA.new[which(RA.new$studyid %in% unique(panorama.est.or.possible$studyid) | RA.new$studyid %in% unexposed.studyid), ]
# RA.risk.stop.start.2 <- RA.new.2 %>% select(studyid, risk_stop_date, risk_start_date)


# RA.risk.stop.start.2 <- RA.risk.stop.start.2[order(RA.risk.stop.start.2$studyid, RA.risk.stop.start.2$risk_stop_date),]
# 
# RA.risk.stop.start.first <- RA.risk.stop.start.2 %>% filter(!duplicated(studyid)) %>% select(studyid, risk_stop_date)
# 
# RA.risk.stop.start.last <- RA.risk.stop.start.2 %>% select(studyid, risk_start_date) %>% arrange(studyid, desc(risk_start_date)) %>% filter(!duplicated(studyid))
# 
# RA.follow.up.start <- follow.up %>% filter(studyid %in% RA.4$studyid) %>% select(studyid, sex, birth_date, start, start_age) 
# RA.follow.up.start <- left_join(RA.follow.up.start, RA.risk.stop.start.first, by = "studyid")
# RA.follow.up.start <- RA.follow.up.start %>% rename(start = start, stop = risk_stop_date) %>% mutate(stop_age = (as.Date(stop) - as.Date(birth_date))/365)
# 

# RA.follow.up.end <- follow.up %>% filter(studyid %in% RA.4$studyid) %>% select(studyid, sex, birth_date, stop, stop_age)
# RA.follow.up.end <- left_join(RA.follow.up.end, RA.risk.stop.start.last, by = "studyid")
# RA.follow.up.end <- RA.follow.up.end %>% rename(start = risk_start_date) %>% mutate(start_age = (as.Date(start) - as.Date(birth_date))/365)



# RA.follow.up.start <- RA.follow.up.start %>% select(studyid, sex, start, start_age, stop, stop_age)
# RA.follow.up.end <- RA.follow.up.end %>% select(studyid, sex, start, start_age, stop, stop_age)


# RA.risk.stop.start.2 <- left_join(RA.risk.stop.start.2, all.reg, by = "studyid")
# RA.risk.stop.start.2.long <- pivot_longer(RA.risk.stop.start.2, cols = c("risk_start_date", "risk_stop_date"), names_to = "event", values_to = "event_date")
# RA.risk.stop.start.2.long <- RA.risk.stop.start.2.long %>% group_by(studyid) %>% arrange(studyid, event_date)
# RA.risk.stop.start.2.long <- RA.risk.stop.start.2.long %>% group_by(studyid) %>% mutate(n = row_number(studyid))
# RA.risk.stop.start.2.long <- RA.risk.stop.start.2.long %>% filter(n != 1)
# RA.risk.stop.start.2.long <- RA.risk.stop.start.2.long %>% group_by(studyid) %>% filter(n != max(n))
# RA.risk.stop.start.2.long <- RA.risk.stop.start.2.long %>% group_by(studyid) %>% mutate(n = row_number(studyid))
# RA.risk.stop.start.2.long <- RA.risk.stop.start.2.long %>% group_by(studyid, event) %>% mutate(period = row_number(studyid))
# 
# RA.risk.stop.start.2.long <- RA.risk.stop.start.2.long %>% group_by(studyid) %>% mutate(nrow = max(n))
# all(RA.risk.stop.start.2.long$nrow%%2 == 0)


# RA.follow.up.start <- RA.follow.up.start %>% select(studyid, sex, start, start_age, stop, stop_age)
# RA.follow.up.end <- RA.follow.up.end %>% select(studyid, sex, start, start_age, stop, stop_age)
# 
# RA.risk.stop.start.new <- RA.risk.stop.start.2.long %>% pivot_wider(id_cols = c("studyid", "period"), names_from = "event", values_from = "event_date")
# RA.risk.stop.start.new <- left_join(RA.risk.stop.start.new, all.reg, by = "studyid") %>% mutate(start_age = (as.Date(risk_start_date) - as.Date(birth_date))/365, stop_age = (as.Date(risk_stop_date) - as.Date(birth_date))/365) %>% select(studyid, sex, start = risk_start_date, start_age, stop = risk_stop_date, stop_age)
# 
# RA.follow.up <- rbind(RA.follow.up.start, RA.follow.up.end, RA.risk.stop.start.new)
# RA.follow.up <- RA.follow.up %>% arrange(studyid, start)
# 
# 
# follow.up.no.RA <- follow.up %>% filter(!(studyid %in% RA.follow.up)) %>% select(-birth_date)
# 
# which(follow.up$start_age >= follow.up$stop_age)

# follow.up <- rbind(follow.up.no.RA, RA.follow.up) %>% filter(start < stop)




surv.df <- tmerge(follow.up, follow.up, id = studyid, tstart = start_age, tstop = stop_age)
surv.df.date <- tmerge(follow.up, follow.up, id = studyid, tstart = start, tstop = stop)



#RA.2 <- RA.2[order(RA.2$studyid, RA.2$RA_date), ]
# ReA <- ReA %>% group_by(STUDYID) %>% mutate(episode = row_number(STUDYID))




## for those with AUoccurring on the same date as infections, let AU date = AU date - 1 day

panorama.est.or.possible.AU <- left_join(panorama.est.or.possible, AU.2, by = "studyid") %>% mutate(time_from_FBI_to_AU = as.Date(AU_date) - as.Date(onset_data_estimate))
panorama.est.or.possible.AU.2 <- panorama.est.or.possible.AU %>% filter(time_from_FBI_to_AU == 0)
### none have AU on the same date as infection.

### double check that no potential exposure is duplicated
# potexp.RA.2$flag <- 0
# potexp.RA.2 <- potexp.RA.2[order(potexp.RA.2$studyid, potexp.RA.2$date),]
# 
# for(i in 2:nrow(potexp.RA.2)){
#   if(potexp.RA.2$studyid[i] == potexp.RA.2$studyid[i - 1] & (potexp.RA.2$date[i] == potexp.RA.2$date[i - 1])){
#     potexp.RA.2$flag[i] <- 1
#   }
# }

any(potexp.AU.2$flag == 1)

## redefine potential exposure date for those who have RA and potexp on the same date
# potexp.RA.2$new_date <- (as.Date(potexp.RA.2$date) - 1)
# potexp.RA.3 <- potexp.RA.2 %>% select(studyid, date, new_date)
# 
# potexp.new <- left_join(potexp, potexp.RA.3, by = c("studyid", "date"))
# potexp.new$date <- as.Date(potexp.new$date)
# potexp.new <- potexp.new %>% mutate(new_date_2 = ifelse(is.na(new_date), date, new_date))
# potexp.new$new_date_2 <- as.Date(potexp.new$new_date_2, origin = "1970-01-01")
# all(potexp.new$new_date_2 == potexp.new$new_date | potexp.new$new_date_2 == potexp.new$date)
# 

AU.2$AU_date <- as.Date(AU.2$AU_date)

AU.3 <- AU.2 %>% filter(AU_date <= reg_end_date)
## to make sure age and date formats are the same
AU.3$AU_age <- round(AU.3$AU_age, 3)
surv.df$tstart <- round(surv.df$tstart, 3)
surv.df$tstop <- round(surv.df$tstop,3)
new.surv.df <- tmerge(surv.df, AU.3, id = studyid, AU_event = event(AU_age))
new.surv.df.date <- tmerge(surv.df.date, AU.3, id = studyid, AU_event = event(AU_date))


length(which(new.surv.df$RA_event == 1))

### re-date infections that are within <= 30 days?

### start and end of exposure
s <- 0
e <- 365.25/2

panorama.est.or.possible <- panorama.est.or.possible[order(panorama.est.or.possible$studyid, panorama.est.or.possible$onset_data_estimate), ]
#panorama.est.or.possible <- panorama[-which(duplicated(panorama$studyid)), ]



start.date <- as.Date(panorama.est.or.possible$onset_data_estimate) + s
end.date <- as.Date(panorama.est.or.possible$onset_data_estimate) + e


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
panorama.est.or.possible.long.2$event_age <- round(panorama.est.or.possible.long.2$event_age, 3)

new.surv.df.2 <- tmerge(new.surv.df, panorama.est.or.possible.long.2, exp = tdc(event_age, exp), id = studyid)


length(which(new.surv.df.2$exp == 1 & new.surv.df.2$AU_event == 1))

new.surv.df.date.2 <- tmerge(new.surv.df.date, panorama.est.or.possible.long.2, exp = tdc(event_date, exp), id = studyid)

new.surv.df.2 <- new.surv.df.2 %>% mutate(exp = coalesce(exp, 0))
new.surv.df.date.2 <- new.surv.df.date.2 %>% mutate(exp = coalesce(exp, 0))


new.surv.df.date.2$year <- substr(new.surv.df.date.2$tstop, 1, 4)

length(which(new.surv.df.2$exp == 1 & new.surv.df.2$AU_event == 1))

source("R:/bcrandles-15-180/Gastro/Events_with_CCI_IB.R")

new.surv.df.date.2.with.CCI.and.IB <- Events_with_CCI_IB(new.surv.df.date.2, "tstop", "year", CCI.data, ib, "studyid")
test1 <- Events_with_CCI_IB(new.surv.df.date.2[1:1000000, ], "tstop", "year", CCI.data, ib, "studyid")
test2 <- Events_with_CCI_IB(new.surv.df.date.2[1000001:2000000, ], "tstop", "year", CCI.data, ib, "studyid")
test3 <- Events_with_CCI_IB(new.surv.df.date.2[2000001:3000000, ], "tstop", "year", CCI.data, ib, "studyid")
test4 <- Events_with_CCI_IB(new.surv.df.date.2[3000001:4000000, ], "tstop", "year", CCI.data, ib, "studyid")
test5 <- Events_with_CCI_IB(new.surv.df.date.2[4000001:5000000, ], "tstop", "year", CCI.data, ib, "studyid")
test6 <- Events_with_CCI_IB(new.surv.df.date.2[5000001:nrow(new.surv.df.date.2), ], "tstop", "year", CCI.data, ib, "studyid")


new.surv.df.date.2.with.CCI.and.IB <- rbind(test1, test2, test3, test4, test5, test6)

colnames(new.surv.df.3)
new.surv.df.3 <- select(new.surv.df.2, studyid, tstart, tstop, AU_event, sex, exp)


all(new.surv.df.2$studyid == new.surv.df.date.2$studyid)


#surv.df.2 <- read.csv("AS_main_surv_data_with_age_and_without_CCI_IB_March_30.csv")[ ,-1]

#surv.df.2.date.2.with.CCI.and.IB <- read.csv("AS_main_surv_data_with_date_March_30.csv")[ ,-1]

#surv.df.2$exp[which(is.na(surv.df.2$exp))] <- 0

new.surv.df.date.2.with.CCI.and.IB$exp[which(is.na(new.surv.df.date.2.with.CCI.and.IB$exp))] <- 0



all(new.surv.df.2$studyid == new.surv.df.date.2.with.CCI.and.IB$studyid)
all(new.surv.df.2$exp == new.surv.df.date.2.with.CCI.and.IB$exp)
all(new.surv.df.2$AU_event == new.surv.df.date.2.with.CCI.and.IB$AU_event)


new.surv.df.3$CCI <- new.surv.df.date.2.with.CCI.and.IB$CCI_cat
new.surv.df.3$income_band <- new.surv.df.date.2.with.CCI.and.IB$income_band

filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AU Main Survival Data.csv")


readr::write_csv(new.surv.df.3, filename)


