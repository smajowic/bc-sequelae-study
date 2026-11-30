### Purpose: create data set for reactive arthritis cohort
###          Definition: At least 2 physician claims with code 711 and/or 696 and/or 714 that are:
###                       >= 2 months apart AND <= 5 years apart
###           Reoccurrence: YES (after 12 months)
###           JULY REVISION: CHANGE TO INCLUDE VISITS IN 2015-2016 TO DEFINE THE VISITS
###           REVISION 2: REMOVE CLAIMS WITH SERVUNITS <= 0?
### Author: Bryn Crandles
### R version: 4.0.5
### Date: August 2023

rm(list = ls())
library(dplyr)
library(tidyr)
setwd("R:/bcrandles-15-180/Rheumatological/")

### load function
source("Code/OutcomeCriteriaRevised2.R")

MSP.RA <- readr::read_csv("Data/MSP_RA.csv")
readr::problems(MSP.RA)

length(which(MSP.RA$servunits <=0))



length(unique(MSP.RA$studyid))


all(MSP.RA$RA_flag == 1)

### Make sure in date format

MSP.RA$date <- as.Date(MSP.RA$date)


### Get visits in wash-in through wash-out periods
MSP.RA.test <- MSP.RA[which(MSP.RA$date >= as.Date("2003-01-01") & MSP.RA$date <= as.Date("2016-12-31")), ]
#MSP.RA <- MSP.RA[which(MSP.RA$date >= as.Date("2003-01-01") & MSP.RA$date <= as.Date("2016-12-31")), ]

### Select necessary variables

MSP.RA.2 <- select(MSP.RA, studyid, date, spec, servunits)
### remove claims with serv units <= 0;
MSP.RA.3 <- MSP.RA.2 %>% filter(servunits > 0)

### for use in function
MSP.RA.3$MSP_claim <- 1
MSP.RA.3$DAD_claim <- 0

RA.data <- MSP.RA.3


### get distinct visits - bc we know we want visits at least 2 months apart
RA.data.distinct <- distinct(RA.data)

### ---------------------------------------------------------- ###
### --- WHO MEETS THE CRITERIA FOR AT LEAST ONE RA EPISODE --- ###
### ---------------------------------------------------------- ###


## new function with parallelization
RA.criteria <- OutcomeCriteriaRevised2(RA.data.distinct, "studyid", "date", "MSP_claim", "DAD_claim", num_hosp = NA, num_phys = 2, num_days_between = 60, num_years_within = 5)

RA.criteria.2 <- as.data.frame(t(RA.criteria))


RA.criteria.3 <- data.frame(studyid = rownames(RA.criteria.2))
RA.criteria.3 <- RA.criteria.3 %>% mutate(criteria1 = RA.criteria.2$V1, criteria1_start_date = as.Date(RA.criteria.2$V2, origin = "1970-01-01"), criteria1_end_date = as.Date(RA.criteria.2$V3, origin = "1970-01-01"))
RA.criteria.all.data <- left_join(RA.data.distinct, RA.criteria.3, by = "studyid")

RA.criteria.only <- RA.criteria.all.data %>% filter(criteria1 == 1)


readr::write_csv(RA.criteria.only, paste0("Data/RA_meets_criteria_at_least_once_V4_", Sys.Date(), ".csv"))


#RA.criteria.only <- readr::read_csv("Data/RA_meets_criteria_at_least_once_V2_2023-07-11.csv")

### from criteria end date - calculate time difference between visits
### ensure in order 
RA.criteria.only <- RA.criteria.only[order(RA.criteria.only$studyid, RA.criteria.only$date), ]
length(unique(RA.criteria.only$studyid))

### GET UNIQUE STUDY IDS AND DATES -- DATA FRAME TO CONTAIN ALL EPISODES
RA.ALL.EPISODES <- RA.criteria.only %>% filter(!duplicated(studyid)) %>% select(studyid, criteria1, criteria1_start_date, criteria1_end_date)
#RA.ALL.EPISODES <- RA.ALL.EPISODES %>% filter(criteria1_start_date >= as.Date("2005-01-01"))
RA.ALL.EPISODES <- RA.ALL.EPISODES %>% rename(criteria = criteria1, criteria_start_date = criteria1_start_date, criteria_end_date = criteria1_end_date)

### ---------------------------------------- ###
### --- START FINDING RECURRING EPISODES --- ###
### ---------------------------------------- ###

### Must be at least 12 months (1 year) after end date of first criteria 
### get visits after criteria end date so we can calculate the days since that visit
RA.criteria.only.2 <- RA.criteria.only %>% filter(date >= criteria1_end_date)

### too slow using group by  
#RA.criteria.only.2 <- RA.criteria.only.2 %>% group_by(studyid) %>% mutate(diff = date - lag(date))
RA.criteria.only.2 <- RA.criteria.only.2 %>% mutate(diff = date - lag(date))
### put NA for first visit of each study id - don't want to crossover studyids
RA.criteria.only.2$diff[which(!duplicated(RA.criteria.only.2$studyid))] <- NA

### all episodes - NA diff means first visit
### reoccurring episode can only happen when there is at least 1 year with no codes.

RA.criteria.only.3 <- RA.criteria.only.2 %>% filter(diff >= 366)
### find first visit that has at least 366 days since previous
RA.criteria.only.3 <- RA.criteria.only.3 %>% group_by(studyid) %>% mutate(counter = row_number(studyid))
RA.criteria.only.3 <- RA.criteria.only.3 %>% group_by(studyid) %>% mutate(one_year_later_date = date)
RA.criteria.only.4 <- RA.criteria.only.3 %>% filter(counter == 1)

### left join to all visits after criteria end date
RA.criteria.only.5 <- left_join(RA.criteria.only.2, RA.criteria.only.4[ , -c(2:9)], by = c("studyid"))
### keep only those visits that are on or after the "one year later date" found above
RA.criteria.only.6 <- RA.criteria.only.5 %>% filter(date >= one_year_later_date)

### find those who meet criteria for second occurrences
RA.second.occurrence <- OutcomeCriteriaRevised2(RA.criteria.only.6, "studyid", "date", "MSP_claim", "DAD_claim", num_hosp = NA, num_phys = 2, num_days_between = 60, num_years_within = 5)

### put matrix output into data frame
RA.second.occurrence.2 <- as.data.frame(t(RA.second.occurrence))
RA.second.occurrence.3 <- data.frame(studyid = rownames(RA.second.occurrence.2))
RA.second.occurrence.3 <- RA.second.occurrence.3 %>% mutate(criteria2 = RA.second.occurrence.2$V1, criteria2_start_date = as.Date(RA.second.occurrence.2$V2, origin = "1970-01-01"), criteria2_end_date = as.Date(RA.second.occurrence.2$V3, origin = "1970-01-01"))

### PUT FIRST EPISODES WITH SECOND EPISODES
RA.second.occurrence.new <- RA.second.occurrence.3 %>% filter(criteria2 == 1) %>% rename(criteria = criteria2, criteria_start_date = criteria2_start_date, criteria_end_date = criteria2_end_date)
RA.ALL.EPISODES <- rbind(RA.ALL.EPISODES, RA.second.occurrence.new)

### ---------------------------------------------------- ###
### --- FIND THIRD OCCURRENCES IN THOSE WHO HAVE TWO --- ###
### ---------------------------------------------------- ###

### join second occurrences to those with dates at least one year later with no codes
RA.second.occurrence.4 <- left_join(RA.criteria.only.6, RA.second.occurrence.3, by = "studyid")
RA.second.occurrence.criteria.only <- RA.second.occurrence.4 %>% filter(criteria2 == 1)

### get visits after second criteria end date so we can calculate the days since that visit
RA.second.occurrence.criteria.only.2 <- RA.second.occurrence.criteria.only %>% filter(date >= criteria2_end_date)

RA.second.occurrence.criteria.only.2 <- RA.second.occurrence.criteria.only.2 %>% mutate(diff2 = date - lag(date))
### put NA for first visit of each study id - don't want tto crossover studyids
RA.second.occurrence.criteria.only.2$diff2[which(!duplicated(RA.second.occurrence.criteria.only.2$studyid))] <- NA

### find first visit that has at least 366 days since previous
RA.second.occurrence.criteria.only.3 <- RA.second.occurrence.criteria.only.2 %>% filter(diff2 >= 366)
RA.second.occurrence.criteria.only.3 <- RA.second.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(counter2 = row_number(studyid))
RA.second.occurrence.criteria.only.3 <- RA.second.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(one_year_later_date_2 = date)
RA.second.occurrence.criteria.only.4 <- RA.second.occurrence.criteria.only.3 %>% filter(counter2 == 1)
max(RA.second.occurrence.criteria.only.3$counter2)

### left join to all visits after criteria 2 end date
RA.second.occurrence.criteria.only.5 <- left_join(RA.second.occurrence.criteria.only.2, RA.second.occurrence.criteria.only.4[ , c(1, 19)], by = c("studyid"))
### get only visits after one year later date found above
RA.second.occurrence.criteria.only.6 <- RA.second.occurrence.criteria.only.5 %>% filter(date >= one_year_later_date_2)


RA.third.occurrence <- OutcomeCriteriaRevised2(RA.second.occurrence.criteria.only.6, "studyid", "date", "MSP_claim", "DAD_claim", num_hosp = NA, num_phys = 2, num_days_between = 60, num_years_within = 5)

RA.third.occurrence.2 <- as.data.frame(t(RA.third.occurrence))
RA.third.occurrence.3 <- data.frame(studyid = rownames(RA.third.occurrence.2))
RA.third.occurrence.3 <- RA.third.occurrence.3 %>% mutate(criteria3 = RA.third.occurrence.2$V1, criteria3_start_date = as.Date(RA.third.occurrence.2$V2, origin = "1970-01-01"), criteria3_end_date = as.Date(RA.third.occurrence.2$V3, origin = "1970-01-01"))


### ADD THIRD CRITERIA TO ALL EPISODES
RA.third.occurrence.new <- RA.third.occurrence.3 %>% filter(criteria3 == 1) %>% rename(criteria = criteria3, criteria_start_date = criteria3_start_date, criteria_end_date = criteria3_end_date)
RA.ALL.EPISODES <- rbind(RA.ALL.EPISODES, RA.third.occurrence.new)

### ------------------------------------------------------- ###
### --- FIND FOURTH OCCURRENCES IN THOSE WHO HAVE THREE --- ###
### ------------------------------------------------------- ###


### join to those with dates at least one year later with no codes
RA.third.occurrence.4 <- left_join(RA.second.occurrence.criteria.only.6, RA.third.occurrence.3, by = "studyid")

RA.third.occurrence.criteria.only <- RA.third.occurrence.4 %>% filter(criteria3 == 1)

### get visits after third criteria end date so we can calculate the days since that visit
RA.third.occurrence.criteria.only.2 <- RA.third.occurrence.criteria.only %>% filter(date >= criteria3_end_date)

### too slow using group by  
#RA.criteria.only.2 <- RA.criteria.only.2 %>% group_by(studyid) %>% mutate(diff = date - lag(date))

RA.third.occurrence.criteria.only.2 <- RA.third.occurrence.criteria.only.2 %>% mutate(diff3 = date - lag(date))
### put NA for first visit of each study id - don't want tto crossover studyids
RA.third.occurrence.criteria.only.2$diff3[which(!duplicated(RA.third.occurrence.criteria.only.2$studyid))] <- NA

### all episodes - NA diff means first visit
### reoccurring episode can only happen when there is at least 1 year with no codes.

RA.third.occurrence.criteria.only.3 <- RA.third.occurrence.criteria.only.2 %>% filter(diff3 >= 366)
RA.third.occurrence.criteria.only.3 <- RA.third.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(counter3 = row_number(studyid))
RA.third.occurrence.criteria.only.3 <- RA.third.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(one_year_later_date_3 = date)
RA.third.occurrence.criteria.only.4 <- RA.third.occurrence.criteria.only.3 %>% filter(counter3 == 1)
max(RA.third.occurrence.criteria.only.3$counter3)

### left join to all visits after criteria end date
RA.third.occurrence.criteria.only.5 <- left_join(RA.third.occurrence.criteria.only.2, RA.third.occurrence.criteria.only.4[ , c(1, 24)], by = c("studyid"))
RA.third.occurrence.criteria.only.6 <- RA.third.occurrence.criteria.only.5 %>% filter(date >= one_year_later_date_3)

RA.fourth.occurrence <- OutcomeCriteriaRevised2(RA.third.occurrence.criteria.only.6, "studyid", "date", "MSP_claim", "DAD_claim", num_hosp = NA, num_phys = 2, num_days_between = 60, num_years_within = 5)
RA.fourth.occurrence.2 <- as.data.frame(t(RA.fourth.occurrence))

RA.fourth.occurrence.3 <- data.frame(studyid = rownames(RA.fourth.occurrence.2))
RA.fourth.occurrence.3 <- RA.fourth.occurrence.3 %>% mutate(criteria4 = RA.fourth.occurrence.2$V1, criteria4_start_date = as.Date(RA.fourth.occurrence.2$V2, origin = "1970-01-01"), criteria4_end_date = as.Date(RA.fourth.occurrence.2$V3, origin = "1970-01-01"))

### ADD FOURTH CRITERIA TO ALL EPISODES
RA.fourth.occurrence.new <- RA.fourth.occurrence.3 %>% filter(criteria4 == 1) %>% rename(criteria = criteria4, criteria_start_date = criteria4_start_date, criteria_end_date = criteria4_end_date)
RA.ALL.EPISODES <- rbind(RA.ALL.EPISODES, RA.fourth.occurrence.new)

### ------------------------------------------------------- ###
### --- FIND FIFTH OCCURRENCES IN THOSE WHO HAVE FOUR --- ###
### ------------------------------------------------------- ###


### join to those with dates at least one year later with no codes
RA.fourth.occurrence.4 <- left_join(RA.third.occurrence.criteria.only.6, RA.fourth.occurrence.3, by = "studyid")
length(unique(RA.fourth.occurrence.4$studyid))

RA.fourth.occurrence.criteria.only <- RA.fourth.occurrence.4 %>% filter(criteria4 == 1)

### get visits after fourth criteria end date so we can calculate the days since that visit
RA.fourth.occurrence.criteria.only.2 <- RA.fourth.occurrence.criteria.only %>% filter(date >= criteria4_end_date)

RA.fourth.occurrence.criteria.only.2 <- RA.fourth.occurrence.criteria.only.2 %>% mutate(diff4 = date - lag(date))
### put NA for first visit of each study id - don't want tto crossover studyids
RA.fourth.occurrence.criteria.only.2$diff4[which(!duplicated(RA.fourth.occurrence.criteria.only.2$studyid))] <- NA

### all episodes - NA diff means first visit
### reoccurring episode can only happen when there is at least 1 year with no codes.

RA.fourth.occurrence.criteria.only.3 <- RA.fourth.occurrence.criteria.only.2 %>% filter(diff4 >= 366)
RA.fourth.occurrence.criteria.only.3 <- RA.fourth.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(counter4 = row_number(studyid))
RA.fourth.occurrence.criteria.only.3 <- RA.fourth.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(one_year_later_date_4 = date)
RA.fourth.occurrence.criteria.only.4 <- RA.fourth.occurrence.criteria.only.3 %>% filter(counter4 == 1)
max(RA.fourth.occurrence.criteria.only.3$counter4)

RA.fourth.occurrence.criteria.only.5 <- left_join(RA.fourth.occurrence.criteria.only.2, RA.fourth.occurrence.criteria.only.4[ , c(1, 29)], by = c("studyid"))
RA.fourth.occurrence.criteria.only.6 <- RA.fourth.occurrence.criteria.only.5 %>% filter(date >= one_year_later_date_4)
length(unique(RA.fourth.occurrence.criteria.only.2$studyid))
length(unique(RA.fourth.occurrence.criteria.only.3$studyid))
length(unique(RA.fourth.occurrence.criteria.only.6$studyid))


RA.fifth.occurrence <- OutcomeCriteriaRevised2(RA.fourth.occurrence.criteria.only.6, "studyid", "date", "MSP_claim", "DAD_claim", num_hosp = NA, num_phys = 2, num_days_between = 60, num_years_within = 5)
RA.fifth.occurrence.2 <- as.data.frame(t(RA.fifth.occurrence))

RA.fifth.occurrence.3 <- data.frame(studyid = rownames(RA.fifth.occurrence.2))
RA.fifth.occurrence.3 <- RA.fifth.occurrence.3 %>% mutate(criteria5 = RA.fifth.occurrence.2$V1, criteria5_start_date = as.Date(RA.fifth.occurrence.2$V2, origin = "1970-01-01"), criteria5_end_date = as.Date(RA.fifth.occurrence.2$V3, origin = "1970-01-01"))

### ADD FIFTH CRITERIA TO ALL EPISODES
RA.fifth.occurrence.new <- RA.fifth.occurrence.3 %>% filter(criteria5 == 1) %>% rename(criteria = criteria5, criteria_start_date = criteria5_start_date, criteria_end_date = criteria5_end_date)
RA.ALL.EPISODES <- rbind(RA.ALL.EPISODES, RA.fifth.occurrence.new)

### ------------------------------------------------------- ###
### --- FIND SIXTH OCCURRENCES IN THOSE WHO HAVE FIVE --- ###
### ------------------------------------------------------- ###


### join to those with dates at least one year later with no codes
RA.fifth.occurrence.4 <- left_join(RA.fourth.occurrence.criteria.only.6, RA.fifth.occurrence.3, by = "studyid")


RA.fifth.occurrence.criteria.only <- RA.fifth.occurrence.4 %>% filter(criteria5 == 1)

### get visits after fifth criteria end date so we can calculate the days since that visit
RA.fifth.occurrence.criteria.only.2 <- RA.fifth.occurrence.criteria.only %>% filter(date >= criteria5_end_date)

RA.fifth.occurrence.criteria.only.2 <- RA.fifth.occurrence.criteria.only.2 %>% mutate(diff5 = date - lag(date))
### put NA for first visit of each study id - don't want tto crossover studyids
RA.fifth.occurrence.criteria.only.2$diff5[which(!duplicated(RA.fifth.occurrence.criteria.only.2$studyid))] <- NA

### all episodes - NA diff means first visit
### reoccurring episode can only happen when there is at least 1 year with no codes.

RA.fifth.occurrence.criteria.only.3 <- RA.fifth.occurrence.criteria.only.2 %>% filter(diff5 >= 366)
RA.fifth.occurrence.criteria.only.3 <- RA.fifth.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(counter5 = row_number(studyid))
RA.fifth.occurrence.criteria.only.3 <- RA.fifth.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(one_year_later_date_5 = date)
RA.fifth.occurrence.criteria.only.4 <- RA.fifth.occurrence.criteria.only.3 %>% filter(counter5 == 1)
max(RA.fifth.occurrence.criteria.only.3$counter5)

RA.fifth.occurrence.criteria.only.5 <- left_join(RA.fifth.occurrence.criteria.only.2, RA.fifth.occurrence.criteria.only.4[ , c(1, 34)], by = c("studyid"))
RA.fifth.occurrence.criteria.only.6 <- RA.fifth.occurrence.criteria.only.5 %>% filter(date >= one_year_later_date_5)


RA.sixth.occurrence <- OutcomeCriteriaRevised2(RA.fifth.occurrence.criteria.only.6, "studyid", "date", "MSP_claim", "DAD_claim", num_hosp = NA, num_phys = 2, num_days_between = 60, num_years_within = 5)

RA.sixth.occurrence.2 <- as.data.frame(t(RA.sixth.occurrence))

RA.sixth.occurrence.3 <- data.frame(studyid = rownames(RA.sixth.occurrence.2))
RA.sixth.occurrence.3 <- RA.sixth.occurrence.3 %>% mutate(criteria6 = RA.sixth.occurrence.2$V1, criteria6_start_date = as.Date(RA.sixth.occurrence.2$V2, origin = "1970-01-01"), criteria6_end_date = as.Date(RA.sixth.occurrence.2$V3, origin = "1970-01-01"))

### ADD SIXTH CRITERIA TO ALL EPISODES
RA.sixth.occurrence.new <- RA.sixth.occurrence.3 %>% filter(criteria6 == 1) %>% rename(criteria = criteria6, criteria_start_date = criteria6_start_date, criteria_end_date = criteria6_end_date)
RA.ALL.EPISODES <- rbind(RA.ALL.EPISODES, RA.sixth.occurrence.new)

### ------------------------------------------------------- ###
### --- FIND SEVENTH OCCURRENCES IN THOSE WHO HAVE SIX --- ###
### ------------------------------------------------------- ###


### join to those with dates at least one year later with no codes
RA.sixth.occurrence.4 <- left_join(RA.fifth.occurrence.criteria.only.6, RA.sixth.occurrence.3, by = "studyid")

RA.sixth.occurrence.criteria.only <- RA.sixth.occurrence.4 %>% filter(criteria6 == 1)

### get visits after sixth criteria end date so we can calculate the days since that visit
RA.sixth.occurrence.criteria.only.2 <- RA.sixth.occurrence.criteria.only %>% filter(date >= criteria6_end_date)

RA.sixth.occurrence.criteria.only.2 <- RA.sixth.occurrence.criteria.only.2 %>% mutate(diff6 = date - lag(date))
### put NA for first visit of each study id - don't want tto crossover studyids
RA.sixth.occurrence.criteria.only.2$diff6[which(!duplicated(RA.sixth.occurrence.criteria.only.2$studyid))] <- NA

### all episodes - NA diff means first visit
### reoccurring episode can only happen when there is at least 1 year with no codes.

RA.sixth.occurrence.criteria.only.3 <- RA.sixth.occurrence.criteria.only.2 %>% filter(diff6 >= 366)
RA.sixth.occurrence.criteria.only.3 <- RA.sixth.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(counter6 = row_number(studyid))
RA.sixth.occurrence.criteria.only.3 <- RA.sixth.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(one_year_later_date_6 = date)
RA.sixth.occurrence.criteria.only.4 <- RA.sixth.occurrence.criteria.only.3 %>% filter(counter6 == 1)
max(RA.sixth.occurrence.criteria.only.3$counter6)

RA.sixth.occurrence.criteria.only.5 <- left_join(RA.sixth.occurrence.criteria.only.2, RA.sixth.occurrence.criteria.only.4[ , c(1, 39)], by = c("studyid"))
RA.sixth.occurrence.criteria.only.6 <- RA.sixth.occurrence.criteria.only.5 %>% filter(date >= one_year_later_date_6)

RA.seventh.occurrence <- OutcomeCriteriaRevised2(RA.sixth.occurrence.criteria.only.6, "studyid", "date", "MSP_claim", "DAD_claim", num_hosp = NA, num_phys = 2, num_days_between = 60, num_years_within = 5)


RA.seventh.occurrence.2 <- as.data.frame(t(RA.seventh.occurrence))

RA.seventh.occurrence.3 <- data.frame(studyid = rownames(RA.seventh.occurrence.2))
RA.seventh.occurrence.3 <- RA.seventh.occurrence.3 %>% mutate(criteria7 = RA.seventh.occurrence.2$V1, criteria7_start_date = as.Date(RA.seventh.occurrence.2$V2, origin = "1970-01-01"), criteria7_end_date = as.Date(RA.seventh.occurrence.2$V3, origin = "1970-01-01"))

### ADD SEVENTH CRITERIA TO ALL EPISODES
RA.seventh.occurrence.new <- RA.seventh.occurrence.3 %>% filter(criteria7 == 1) %>% rename(criteria = criteria7, criteria_start_date = criteria7_start_date, criteria_end_date = criteria7_end_date)


RA.ALL.EPISODES <- rbind(RA.ALL.EPISODES, RA.seventh.occurrence.new)



### ------------------------------------------------------- ###
### --- FIND EIGHTH OCCURRENCES IN THOSE WHO HAVE SEVEN --- ###
### ------------------------------------------------------- ###


### join to those with dates at least one year later with no codes
RA.seventh.occurrence.4 <- left_join(RA.sixth.occurrence.criteria.only.6, RA.seventh.occurrence.3, by = "studyid")

RA.seventh.occurrence.criteria.only <- RA.seventh.occurrence.4 %>% filter(criteria7 == 1)

### get visits after seventh criteria end date so we can calculate the days since that visit
RA.seventh.occurrence.criteria.only.2 <- RA.seventh.occurrence.criteria.only %>% filter(date >= criteria7_end_date)

RA.seventh.occurrence.criteria.only.2 <- RA.seventh.occurrence.criteria.only.2 %>% mutate(diff7 = date - lag(date))
### put NA for first visit of each study id - don't want tto crossover studyids
RA.seventh.occurrence.criteria.only.2$diff7[which(!duplicated(RA.seventh.occurrence.criteria.only.2$studyid))] <- NA

### all episodes - NA diff means first visit
### reoccurring episode can only happen when there is at least 1 year with no codes.

RA.seventh.occurrence.criteria.only.3 <- RA.seventh.occurrence.criteria.only.2 %>% filter(diff7 >= 366)
RA.seventh.occurrence.criteria.only.3 <- RA.seventh.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(counter7 = row_number(studyid))
RA.seventh.occurrence.criteria.only.3 <- RA.seventh.occurrence.criteria.only.3 %>% group_by(studyid) %>% mutate(one_year_later_date_7 = date)
RA.seventh.occurrence.criteria.only.4 <- RA.seventh.occurrence.criteria.only.3 %>% filter(counter7 == 1)
max(RA.seventh.occurrence.criteria.only.3$counter7)

RA.seventh.occurrence.criteria.only.5 <- left_join(RA.seventh.occurrence.criteria.only.2, RA.seventh.occurrence.criteria.only.4[ , c(1, 44)], by = c("studyid"))
RA.seventh.occurrence.criteria.only.6 <- RA.seventh.occurrence.criteria.only.5 %>% filter(date >= one_year_later_date_7)

RA.eighth.occurrence <- OutcomeCriteriaRevised2(RA.seventh.occurrence.criteria.only.6, "studyid", "date", "MSP_claim", "DAD_claim", num_hosp = NA, num_phys = 2, num_days_between = 60, num_years_within = 5)


RA.eighth.occurrence.2 <- as.data.frame(t(RA.eighth.occurrence))

RA.eighth.occurrence.3 <- data.frame(studyid = rownames(RA.eighth.occurrence.2))
RA.eighth.occurrence.3 <- RA.eighth.occurrence.3 %>% mutate(criteria8 = RA.eighth.occurrence.2$V1, criteria8_start_date = as.Date(RA.eighth.occurrence.2$V2, origin = "1970-01-01"), criteria8_end_date = as.Date(RA.eighth.occurrence.2$V3, origin = "1970-01-01"))

### ADD EIGHTH CRITERIA TO ALL EPISODES
RA.eighth.occurrence.new <- RA.eighth.occurrence.3 %>% filter(criteria8 == 1) %>% rename(criteria = criteria8, criteria_start_date = criteria8_start_date, criteria_end_date = criteria8_end_date)

RA.ALL.EPISODES <- rbind(RA.ALL.EPISODES, RA.eighth.occurrence.new)


RA.ALL.EPISODES <- RA.ALL.EPISODES[order(RA.ALL.EPISODES$studyid, RA.ALL.EPISODES$criteria_start_date), ]

RA.ALL.EPISODES <- RA.ALL.EPISODES %>% mutate(RA_date = criteria_start_date)

nrow(RA.ALL.EPISODES)
nrow(distinct(RA.ALL.EPISODES))

### Add registry data
### registry data
reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv")
reg$birth_date <- as.Date(reg$birth_date, tryFormats =  "%m/%d/%Y") 

reg.2 <- readr::read_csv("Data/reg_start_end_date_for_rheum_2023-05-19.csv")
colnames(reg.2) 


RA.ALL.EPISODES.2 <- left_join(RA.ALL.EPISODES, reg, by = "studyid")
RA.ALL.EPISODES.2 <- RA.ALL.EPISODES.2 %>% mutate(RA_age = (RA_date - birth_date)/365)
RA.ALL.EPISODES.2 <- left_join(RA.ALL.EPISODES.2, reg.2, by = "studyid")



filename = format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss All RA Episodes V3.csv")
readr::write_csv(RA.ALL.EPISODES.2, filename)

max(table(RA.ALL.EPISODES.2$studyid))



### save RA episodes in the study period

RA.STUDY.PERIOD <- RA.ALL.EPISODES.2 %>% filter(criteria_start_date >= as.Date("2005-01-01") & criteria_start_date <= as.Date("2014-12-31"))


### remove episodes that happen before registry start date
RA.STUDY.PERIOD <- RA.STUDY.PERIOD %>% filter(RA_date >= reg_start_date_starting_2005)

any(is.na(RA.STUDY.PERIOD$reg_start_date_starting_2005))

nrow(RA.ALL.EPISODES)
nrow(RA.STUDY.PERIOD)


length(unique(RA.STUDY.PERIOD$studyid))
min(RA.STUDY.PERIOD$criteria_start_date)
max(RA.STUDY.PERIOD$criteria_end_date)
max(table(RA.STUDY.PERIOD$studyid))

filename2 = format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss RA Episodes Study Period V3.csv")
readr::write_csv(RA.STUDY.PERIOD, filename2)



RA.STUDY.PERIOD = RA.STUDY.PERIOD %>% group_by(studyid) %>% mutate(episode_number = row_number(studyid))
RA.STUDY.PERIOD.WIDE.DATE = pivot_wider(RA.STUDY.PERIOD, id_cols = studyid, names_from = episode_number, values_from = RA_date)
colnames(RA.STUDY.PERIOD.WIDE.DATE) = c("studyid", paste0("RA_date_", c(1:6)))  

RA.STUDY.PERIOD.WIDE.AGE = pivot_wider(RA.STUDY.PERIOD, id_cols = studyid, names_from = episode_number, values_from = RA_age)
colnames(RA.STUDY.PERIOD.WIDE.AGE) = c("studyid", paste0("RA_age_", c(1:6)))  


RA.STUDY.PERIOD.WIDE = left_join(RA.STUDY.PERIOD.WIDE.DATE, RA.STUDY.PERIOD.WIDE.AGE, by = "studyid")

RA.STUDY.PERIOD.WIDE = left_join(RA.STUDY.PERIOD.WIDE, distinct(select(RA.STUDY.PERIOD, studyid, sex,reg_start_date_starting_2005, reg_end_date)), by = "studyid")


filename = format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss RA Study Period Episodes Timeline V3.csv")
readr::write_csv(RA.STUDY.PERIOD.WIDE, filename)

