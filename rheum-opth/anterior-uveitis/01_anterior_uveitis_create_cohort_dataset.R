### Purpose: create data set for the anterior uveitis cohort
###          Definition: At least 1 hospitalization with code H20.0
###                      AND/OR
###                      at least 1 physician claim with code 364
###          Reoccurrence: YES - after 12 months.
###          REVISIONS: (1) REMOVE MSP VISITS WITH SERVUNITS <=0
###                     (2) ONLY HOSPITAL VISITS WITH ICD 1- CODE H20.0
### Author: Bryn Crandles
### R version: 4.0.5
### Date: August 2023


rm(list = ls())
library(dplyr)
library(tidyr)
setwd("R:/bcrandles-15-180/Rheumatological/")

### load function
source("Code/OutcomeCriteria.R")

hosp.AU <- read.csv("Data/hosp_AU.csv")
MSP.AU <- read.csv("Data/MSP_AU.csv")

length(unique(hosp.AU$STUDYID))
length(unique(MSP.AU$studyid))


### Assign source variable
hosp.AU$source <- "hosp"
MSP.AU$source <- "MSP"


### Make sure in date format
hosp.AU$ADDATE <- as.Date(hosp.AU$ADDATE)
MSP.AU$date <- as.Date(MSP.AU$date)



### get only hospital visits with H200
hosp.AU <- hosp.AU %>% filter(grepl("H200", DIAGX1) | grepl("H200", DIAGX2) | grepl("H200", DIAGX3) |
                                grepl("H200", DIAGX4) | grepl("H200", DIAGX5) | grepl("H200", DIAGX6) |
                                grepl("H200", DIAGX7) | grepl("H200", DIAGX8) | grepl("H200", DIAGX9) |
                                grepl("H200", DIAGX10) | grepl("H200", DIAGX11) | grepl("H200", DIAGX12) |
                                grepl("H200", DIAGX13) | grepl("H200", DIAGX14) | grepl("H200", DIAGX15) |
                                grepl("H200", DIAGX16) | grepl("H200", DIAGX17) | grepl("H200", DIAGX18) |
                                grepl("H200", DIAGX19) | grepl("H200", DIAGX20) | grepl("H200", DIAGX21) |
                                grepl("H200", DIAGX22) | grepl("H200", DIAGX23) | grepl("H200", DIAGX24) | grepl("H200", DIAGX25))


### remove MSP with servunits <=0
MSP.AU <- MSP.AU %>% filter(servunits > 0)


### Get visits in wash-in and study periods
hosp.AU.2 <- hosp.AU[which(hosp.AU$ADDATE >= as.Date("2003-01-01") & hosp.AU$ADDATE <= as.Date("2014-12-31")), ]
MSP.AU.2 <- MSP.AU[which(MSP.AU$date >= as.Date("2003-01-01") & MSP.AU$date <= as.Date("2014-12-31")), ]

### Select necessary variables
hosp.AU.3 <- select(hosp.AU.2, studyid = STUDYID, date = ADDATE, source)
MSP.AU.3 <- select(MSP.AU.2, studyid, date, source)

hosp.AU.3$DAD_claim <- 1
hosp.AU.3$MSP_claim <- 0

MSP.AU.3$MSP_claim <- 1
MSP.AU.3$DAD_claim <- 0

### get distinct visits

hosp.AU.4 <- distinct(hosp.AU.3)
MSP.AU.4 <- distinct(MSP.AU.3)


### Combine hospital and MSP visits
hosp.MSP.AU <- rbind(hosp.AU.4, MSP.AU.4)
length(unique(hosp.MSP.AU$studyid))

AU.data <- hosp.MSP.AU


nrow(AU.data)

length(unique(AU.data$studyid))

### order by study id and date
AU.data <- AU.data[order(AU.data$studyid, AU.data$date), ]

### total number in wash-in and study periods
length(unique(AU.data$studyid)) 


### flag first episode


AU.data <- AU.data %>% group_by(studyid) %>% mutate(first_episode_date = min(date)) %>% distinct()


### calculate time difference between visits
is_grouped_df(AU.data) ### double check still grouped.
AU.data <- AU.data %>% mutate(diff = date - lag(date))

### all episodes - NA diff means first visit
### reoccurring episode can only happen when there is at least 1 year with no codes.
AU.data.all.episodes <- AU.data %>% filter(is.na(diff) | diff >= 366)


max(table(AU.data.all.episodes$studyid))
median(table(AU.data.all.episodes$studyid))


which(table(AU.data.all.episodes$studyid) == 10)


### which episodes occur in wash in?
AU.data.all.episodes <- AU.data.all.episodes %>% mutate(wash_in = ifelse(date < as.Date("2005-01-01"), 1, 0)) %>% select(studyid, date, diff, wash_in)


AU.data.study.period <- AU.data.all.episodes %>% filter(wash_in == 0)


### keep all episodes in wash in and study periods
### registry data
reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv")
reg$birth_date <- as.Date(reg$birth_date, tryFormats =  "%m/%d/%Y") 

AU.data.all.episodes <- left_join(AU.data.all.episodes, reg, by = "studyid")

AU.data.all.episodes <- AU.data.all.episodes %>% rename(AU_date = date)



AU.data.all.episodes <- AU.data.all.episodes %>% mutate(AU_age = as.numeric(as.Date(AU_date) - as.Date(birth_date))/365)


### load registry start and end dates
reg.2 <- readr::read_csv("Data/reg_start_end_date_for_rheum_2023-05-19.csv")
colnames(reg.2) 





AU.data.all.episodes <- left_join(AU.data.all.episodes, reg.2, by = "studyid") 




filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AU All Episodes V2.csv")
readr::write_csv(AU.data.all.episodes, filename)


AU.study.period.episodes <- AU.data.all.episodes %>% filter(wash_in == 0) 


### remove episodes that occur prior to registry start date

colnames(AU.study.period.episodes)
AU.study.period.episodes.2 <- AU.study.period.episodes %>% filter(AU_date >= reg_start_date_starting_2005)

max(table(AU.study.period.episodes.2$studyid))

is_grouped_df(AU.study.period.episodes.2)


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AU Study Period Episodes V2.csv")
readr::write_csv(AU.study.period.episodes.2, filename)



AU.study.period.episodes <- AU.study.period.episodes %>% mutate(episode_number = row_number(studyid))


AU.study.period.episodes.wide.date <- pivot_wider(AU.study.period.episodes, id_cols = studyid, names_from = episode_number, values_from = AU_date)
colnames(AU.study.period.episodes.wide.date) <- c("studyid", paste0("AU_date_", c(1:9)))
AU.study.period.episodes.wide.age <- pivot_wider(AU.study.period.episodes, id_cols = studyid, names_from = episode_number, values_from = AU_age)
colnames(AU.study.period.episodes.wide.age) <- c("studyid", paste0("AU_age_", c(1:9)))


AU.study.period.episodes.wide <- left_join(AU.study.period.episodes.wide.date, AU.study.period.episodes.wide.age, by = "studyid")


AU.study.period.episodes.wide <- left_join(AU.study.period.episodes.wide,distinct(select(AU.data.all.episodes, studyid, sex, birth_date, reg_start_date_starting_2005, reg_end_date)), by = "studyid")



filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AU Study Period Episodes Timeline V2.csv")
readr::write_csv(AU.study.period.episodes.wide, filename)


