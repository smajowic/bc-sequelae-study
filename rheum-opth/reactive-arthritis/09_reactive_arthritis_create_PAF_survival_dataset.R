### Purpose: create survival data set for adjusted PAFs for reactive arthritis
### Divide into 13 exposures + potential exposures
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

# income band data
ib <- read.csv("R:/working/zchen-15-180/DATA/ib_coh1_coh3_quintile.csv")[,-1]

### RA data

### ReA data
RA <- read.csv("Data/08-08-2023 08h24m26s RA Episodes Study Period V3.csv")





### Get follow up time for everyone!
### registry data
reg.2 <- readr::read_csv("R:/bcrandles-15-180/Rheumatological/Data/reg_start_end_date_for_rheum_2023-05-19.csv")
colnames(reg.2) 

reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv")
reg$birth_date <- as.Date(reg$birth_date, tryFormats =  "%m/%d/%Y") 

all.reg <- left_join(reg.2, reg, by = "studyid")
all.reg <- all.reg %>% mutate(start_age = (reg_start_date_starting_2005 - birth_date)/365, end_age = (reg_end_date - birth_date)/365)
all.reg <- all.reg %>% select(studyid, sex, birth_date, reg_start_date = reg_start_date_starting_2005, reg_end_date, start_age, end_age)

### death data
### people who died
death1 <- read.csv("R:/working/zchen-15-180/DATA/death_coh1.csv")
death3 <- readr::read_csv("R:/working/zchen-15-180/DATA/death_coh3.csv")
death <- rbind(death1, death3)
death <- death[order(death$studyid, death$deathdtccyy, death$deathdtmm, death$deathdtdd), ]
death$date <- paste(death$deathdtccyy,"-", death$deathdtmm, "-", death$deathdtdd, sep = "")
death$death_date <- as.Date(death$date)

death <- death %>% select(studyid, death_date)
### remove those who had prevalent celiac from analysis
# death <- death[-which(death$studyid %in% celiac.exclude.studyid),]
#death <- left_join(death, reg.new, by = "studyid")
### join to registry data
death <- left_join(death, all.reg, by = "studyid")
### add sex variable
# death <- left_join(death, reg[ , c(1,3, 4)], by = "studyid")
death$death_age <- (as.Date(death$death_date) - as.Date(death$birth_date))/365
death$death_year <- substr(death$death_date, 1, 4)
death2 <- death[which(death$death_date <= death$reg_end_date | is.na(death$reg_end_date)), ]

death.new <- distinct(death2)

follow.up.death <- death.new %>% select(studyid, sex, start = reg_start_date, start_age, stop = death_date, stop_age = death_age)

follow.up.reg.end <- all.reg %>% filter(!(studyid %in% follow.up.death$studyid))%>% select(studyid, sex, start = reg_start_date, start_age, stop = reg_end_date, stop_age = end_age)

follow.up <- rbind(follow.up.death, follow.up.reg.end)
str(follow.up)
follow.up <- follow.up %>% filter(!is.na(start)) %>% filter(start < stop)

str(follow.up)
follow.up$start <- as.Date(follow.up$start)
follow.up$stop <- as.Date(follow.up$stop)

surv.df <- tmerge(follow.up, follow.up, id = studyid, tstart = start_age, tstop = stop_age)
surv.df.date <- tmerge(follow.up, follow.up, id = studyid, tstart = start, tstop = stop)


## for those with RA occurring on the same date as reported infections

# panorama.RA <- left_join(panorama, RA, by = "studyid") %>% mutate(time_from_panorama_to_RA = as.Date(RA_date) - as.Date(onset_data_estimate))
# panorama.RA.2 <- panorama.RA %>% filter(time_from_panorama_to_RA == 0)
### none.

### double check that no infection is duplicated
# panorama.RA.2$flag <- 0
# panorama.RA.2 <- panorama.RA.2[order(panorama.RA.2$studyid, panorama.RA.2$onset_data_estimate),]
# 
# for(i in 2:nrow(panorama.RA.2)){
#   if(panorama.RA.2$studyid[i] == panorama.RA.2$studyid[i - 1] & (panorama.RA.2$onset_data_estimate[i] == panorama.RA.2$onset_data_estimate[i - 1])){
#     panorama.RA.2$flag[i] <- 1
#   }
# }
# 
# any(panorama.RA.2$flag == 1)

## redefine infection date for those who have RA and infection on the same date
# panorama.RA.2$new_onset_data_estimate <- (as.Date(panorama.RA.2$onset_data_estimate) - 1)
# panorama.RA.3 <- panorama.RA.2 %>% select(studyid, onset_data_estimate, new_onset_data_estimate)

# panorama.new <- left_join(panorama, panorama.RA.3, by = c("studyid", "onset_data_estimate"))
# panorama.new$onset_data_estimate <- as.Date(panorama.new$onset_data_estimate)
# panorama.new <- panorama.new %>% mutate(new_onset_data_estimate_2 = ifelse(is.na(new_onset_data_estimate), onset_data_estimate, new_onset_data_estimate))
# panorama.new$new_onset_data_estimate_2 <- as.Date(panorama.new$new_onset_data_estimate_2, origin = "1970-01-01")
# all(panorama.new$new_onset_data_estimate_2 == panorama.new$new_onset_data_estimate | panorama.new$new_onset_data_estimate_2 == panorama.new$onset_data_estimate)


# panorama <- panorama.new %>% select(studyid, cohort, onset_data_estimate = new_onset_data_estimate_2, SURV_CONDITION)

surv.df$tstart <- round(surv.df$tstart, 3)
surv.df$tstop <- round(surv.df$tstop, 3)

RA$RA_date <- as.Date(RA$RA_date)
RA$RA_age <- round(RA$RA_age, 3)

new.surv.df <- tmerge(surv.df, RA, id = studyid, RA_event = event(RA_age))
new.surv.df.date <- tmerge(surv.df.date, RA, id = studyid, RA_event = event(RA_date))


# load potential exposures
#potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_visits_data_for_FBI_manu.csv")[ ,-1]
# remove people with panorama who had onset date before any registry data 
potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_2023-06-14.csv")[ ,-1]


### remove episodes where there is already a reported infection prior.
potexp <- read.csv("R:/bcrandles-15-180/FBI-Manuscript/Revised-ICD-9-Codes/Data/potexp_new_2023-06-14.csv")

### remove episodes where there is already a reported infection prior.
RA.data.2 <- left_join(RA, panorama, by = "studyid")

RA.data.2 <- RA.data.2 %>% mutate(time_from_FBI_to_RA = as.Date(RA_date) - as.Date(onset_data_estimate))

RA.data.3 <- RA.data.2 %>% filter(time_from_FBI_to_RA >= 0 & time_from_FBI_to_RA <= 84)
RA.data.3$flag <- 1

### distinct RA episodes that have FBI prior
RA.data.3  <- RA.data.3 %>% select(studyid, RA_date, flag) %>% distinct()

RA.data.4 <- left_join(RA, RA.data.3, by = c("studyid", "RA_date"))


potexp.RA.data.4 <- left_join(potexp, RA.data.4, by = "studyid")
potexp.RA.data.4 <- potexp.RA.data.4 %>% mutate(time_from_potexp_to_RA = as.Date(RA_date) - as.Date(date)) 
potexp.RA.data.5 <- potexp.RA.data.4 %>% filter(time_from_potexp_to_RA >= 0 & time_from_potexp_to_RA <= 84)
potexp.with.FBI.prior <- potexp.RA.data.5 %>% filter(flag == 1) %>% select(studyid, date, flag)

potexp.new <- left_join(potexp, potexp.with.FBI.prior, by = c("studyid", "date")) %>% filter(is.na(flag)) 
potexp <- potexp.new


## for those with RA occurring on the same date as potential infections, let RA date = RA date - 1 day

potexp.RA <- left_join(potexp.new, RA, by = "studyid") %>% mutate(time_from_potexp_to_RA = as.Date(RA_date) - as.Date(date)) 

potexp.RA.2 <- potexp.RA %>% filter(time_from_potexp_to_RA == 0)


### double check that no potential exposure is duplicated
potexp.RA.2$flag <- 0
potexp.RA.2 <- potexp.RA.2[order(potexp.RA.2$studyid, potexp.RA.2$date),]

for(i in 2:nrow(potexp.RA.2)){
  if(potexp.RA.2$studyid[i] == potexp.RA.2$studyid[i - 1] & (potexp.RA.2$date[i] == potexp.RA.2$date[i - 1])){
    potexp.RA.2$flag[i] <- 1
  }
}

any(potexp.RA.2$flag == 1)

## redefine potential exposure date for those who have RA and potexp on the same date
potexp.RA.2$new_date <- (as.Date(potexp.RA.2$date) - 1)
potexp.RA.3 <- potexp.RA.2 %>% select(studyid, date, new_date)

potexp.new <- left_join(potexp, potexp.RA.3, by = c("studyid", "date"))
potexp.new$date <- as.Date(potexp.new$date)
potexp.new <- potexp.new %>% mutate(new_date_2 = ifelse(is.na(new_date), date, new_date))
potexp.new$new_date_2 <- as.Date(potexp.new$new_date_2, origin = "1970-01-01")
all(potexp.new$new_date_2 == potexp.new$new_date | potexp.new$new_date_2 == potexp.new$date)

potexp <- potexp.new %>% select(studyid, source, cohort = cohort, date = new_date_2, year)


panorama.reg <- left_join(panorama, all.reg, by = c("studyid"))

panorama.before <- panorama.reg[which(panorama.reg$onset_data_estimate < panorama.reg$reg_start_date), ]
### get rid of ppl before
panorama.reg <- panorama.reg[which(panorama.reg$onset_data_estimate >= panorama.reg$reg_start_date), ]
panorama.reg <- panorama.reg[order(panorama.reg$studyid, panorama.reg$onset_data_estimate), ]



### start and end of exposure

s <- 0
e <- 84

start.date <- as.Date(panorama.reg$onset_data_estimate) + s
end.date <- as.Date(panorama.reg$onset_data_estimate) + e

panorama.reg$start_date <- start.date
panorama.reg$end_date <- end.date

panorama.long <- pivot_longer(panorama.reg, cols = c("start_date", "end_date"),  names_to = "FBI_event", values_to = "FBI_event_date")

panorama.long$FBI_event_age <- (as.Date(panorama.long$FBI_event_date) - as.Date(panorama.long$birth_date.y))/365
panorama.long$exp <- 0
panorama.long$exp[which(panorama.long$FBI_event == "start_date")] <- 1

panorama.long$FBI_event_age <- round(panorama.long$FBI_event_age, 3)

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


new.surv.df$tstart <- round(new.surv.df$tstart, 3)
new.surv.df$tstop <- round(new.surv.df$tstop, 3)

new.surv.df.2 <- tmerge(new.surv.df, campy, campy = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, salmonella, salmonella = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, s.paratyphi, paratyphi = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, s.typhi, typhi = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, yersinia, yersinia = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, shigella, shigella = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, crypto, crypto = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, cyclospora, cyclospora = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, hepA,  hepA = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, giardia, giardia = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, listeria, listeria = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, STEC, STEC = tdc(FBI_event_age, exp), id = studyid)
new.surv.df.2 <- tmerge(new.surv.df.2, vibrio, vibrio = tdc(FBI_event_age, exp), id = studyid)


new.surv.df.date.2 <- tmerge(new.surv.df.date, campy, campy = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, salmonella, salmonella = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, s.paratyphi, paratyphi = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, s.typhi, typhi = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, yersinia, yersinia = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, shigella, shigella = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, crypto, crypto = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, cyclospora, cyclospora = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, hepA,  hepA = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, giardia, giardia = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, listeria, listeria = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, STEC, STEC = tdc(FBI_event_date, exp), id = studyid)
new.surv.df.date.2 <- tmerge(new.surv.df.date.2, vibrio, vibrio = tdc(FBI_event_date, exp), id = studyid)


### add potential exposures
potexp <- left_join(potexp, all.reg, by = "studyid")
length(which(potexp$date < potexp$reg_start_date))

potexp.before <- potexp[which(potexp$date < potexp$reg_start_date), ]
potexp.before.studyid <- unique(potexp.before$studyid)

potexp2 <- potexp %>% filter(date >= reg_start_date)


potexp2 <- potexp2[order(potexp2$studyid, potexp2$date), ]
#potexp.first <- potexp2[-which(duplicated(potexp2$studyid)), ]
start.date <- as.Date(potexp2$date) + s
end.date <- as.Date(potexp2$date) + e
potexp2$start_date <- start.date
potexp2$end_date <- end.date
potexp.long <-  pivot_longer(potexp2, cols = c("start_date", "end_date"), names_to = "potexp_event", values_to = "potexp_event_date")
potexp.long$potexp_event_age <- (as.Date(potexp.long$potexp_event_date) - as.Date(potexp.long$birth_date))/365
potexp.long$exp <- 0
potexp.long$exp[which(potexp.long$potexp_event == "start_date")] <- 1
potexp.long$potexp_event_year <- substr(potexp.long$potexp_event_date, 1, 4)
#potexp.first.long <- as.data.frame(potexp.first.long) %>% filter(potexp_event == "start_date")
potexp.long <- potexp.long[which(potexp.long$studyid %in% new.surv.df.2$studyid), ]
potexp.long$potexp_event_age <- round(potexp.long$potexp_event_age, 3)

new.surv.df.3 <- tmerge(new.surv.df.2, potexp.long, id = studyid, potexp = tdc(potexp_event_age, exp))

new.surv.df.date.3 <- tmerge(new.surv.df.date.2, potexp.long, id = studyid, potexp = tdc(potexp_event_date, exp))


new.surv.df.3 <- new.surv.df.3 %>% mutate(campy = coalesce(campy, 0), salmonella = coalesce(salmonella, 0), paratyphi = coalesce(paratyphi, 0),
                                          typhi = coalesce(typhi, 0), yersinia = coalesce(yersinia, 0), shigella = coalesce(shigella, 0),
                                          crypto = coalesce(crypto, 0), cyclospora = coalesce(cyclospora, 0), hepA = coalesce(hepA, 0),
                                          giardia = coalesce(giardia, 0), listeria = coalesce(listeria, 0), STEC = coalesce(STEC, 0),
                                          vibrio = coalesce(vibrio, 0), potexp = coalesce(potexp, 0))


new.surv.df.date.3 <- new.surv.df.date.3 %>% mutate(campy = coalesce(campy, 0), salmonella = coalesce(salmonella, 0), paratyphi = coalesce(paratyphi, 0),
                                                    typhi = coalesce(typhi, 0), yersinia = coalesce(yersinia, 0), shigella = coalesce(shigella, 0),
                                                    crypto = coalesce(crypto, 0), cyclospora = coalesce(cyclospora, 0), hepA = coalesce(hepA, 0),
                                                    giardia = coalesce(giardia, 0), listeria = coalesce(listeria, 0), STEC = coalesce(STEC, 0),
                                                    vibrio = coalesce(vibrio, 0), potexp = coalesce(potexp, 0))




new.surv.df.date.3$year <- substr(new.surv.df.date.3$tstop, 1, 4)

length(which(new.surv.df.3$potexp == 1 & new.surv.df.3$RA_event == 1))


source("R:/bcrandles-15-180/Gastro/Events_with_CCI_IB.R")

test <- Events_with_CCI_IB(new.surv.df.date.3[1:1000000, ], "tstop", "year", CCI.data, ib, "studyid")
test2 <- Events_with_CCI_IB(new.surv.df.date.3[1000001:2000000, ], "tstop", "year", CCI.data, ib, "studyid")
test3 <- Events_with_CCI_IB(new.surv.df.date.3[2000001:3000000, ], "tstop", "year", CCI.data, ib, "studyid")
test4 <- Events_with_CCI_IB(new.surv.df.date.3[3000001:4000000, ], "tstop", "year", CCI.data, ib, "studyid")
test5 <- Events_with_CCI_IB(new.surv.df.date.3[4000001:5000000, ], "tstop", "year", CCI.data, ib, "studyid")
test6 <- Events_with_CCI_IB(new.surv.df.date.3[5000001:6000000, ], "tstop", "year", CCI.data, ib, "studyid")
test7 <- Events_with_CCI_IB(new.surv.df.date.3[6000001:nrow(new.surv.df.date.3), ], "tstop", "year", CCI.data, ib, "studyid")

#new.surv.df.date.3.with.CCI.and.IB <- Events_with_CCI_IB(new.surv.df.date.3, "tstop", "year", CCI.data, ib, "studyid")

new.surv.df.date.3.with.CCI.and.IB <- rbind(test, test2, test3, test4, test5, test6, test7)

colnames(new.surv.df.3)
new.surv.df.4 <- select(new.surv.df.3, studyid, tstart, tstop, RA_event, sex, campy, salmonella, paratyphi,
                        typhi, yersinia, shigella, crypto, cyclospora, hepA, giardia, listeria, STEC, vibrio, potexp)


new.surv.df.4$CCI <- new.surv.df.date.3.with.CCI.and.IB$CCI_cat
new.surv.df.4$income_band <- new.surv.df.date.3.with.CCI.and.IB$income_band

filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss RA Survival Data for PAFs.csv")


readr::write_csv(new.surv.df.4, filename)
