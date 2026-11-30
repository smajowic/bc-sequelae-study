### Purpose: create data set for ankylosing spondylitis cohort
###          Definition: At least 1 hospitalization with code M45 
###                       AND/OR
###             at least 2 physician claims with code 720.0 and/or 720 within a span of <= 2 years
###           Reoccurrence: NO 
###           JULY REVISION: CHANGE TO INCLUDE VISITS IN 2015-2016 
###           REVISION: REMOVE SERVICE UNITS <= 0
###           REVISION 2: REMOVE VISITS ON SAME DATE
### Author: Bryn Crandles
### R version: 4.0.5
### Date: August 4th 2023


rm(list = ls())
library(dplyr)
library(tidyr)
setwd("R:/bcrandles-15-180/Rheumatological/")

### load function
source("Code/OutcomeCriteria.R")

hosp.AS <- read.csv("Data/hosp_AS.csv")
MSP.AS <- readr::read_csv("Data/MSP_AS.csv")

### REVISION: REMOVE VISITS WITH 0 AND NEGATIVE SERVICES PAID
MSP.AS <- MSP.AS %>% filter(servunits > 0)


# length(unique(hosp.AS$STUDYID))
# length(unique(MSP.AS$studyid))


### Assign source variable
hosp.AS$source <- "hosp"
MSP.AS$source <- "MSP"


### Make sure in date format
hosp.AS$ADDATE <- as.Date(hosp.AS$ADDATE)
MSP.AS$date <- as.Date(MSP.AS$date)


hosp.AS <- hosp.AS %>% filter(grepl("M45", DIAGX1) | grepl("M45", DIAGX2) | grepl("M45", DIAGX3) |
                                grepl("M45", DIAGX4) | grepl("M45", DIAGX5) | grepl("M45", DIAGX6) |
                                grepl("M45", DIAGX7) | grepl("M45", DIAGX8) | grepl("M45", DIAGX9) |
                                grepl("M45", DIAGX10) | grepl("M45", DIAGX11) | grepl("M45", DIAGX12) |
                                grepl("M45", DIAGX13) | grepl("M45", DIAGX14) | grepl("M45", DIAGX15) |
                                grepl("M45", DIAGX16) | grepl("M45", DIAGX17) | grepl("M45", DIAGX18) |
                                grepl("M45", DIAGX19) | grepl("M45", DIAGX20) | grepl("M45", DIAGX21) |
                                grepl("M45", DIAGX22) | grepl("M45", DIAGX23) | grepl("M45", DIAGX24) | grepl("M45", DIAGX25))

### Get visits in wash-in to wash out periods 
hosp.AS.2 <- hosp.AS[which(hosp.AS$ADDATE >= as.Date("2003-01-01") & hosp.AS$ADDATE <= as.Date("2016-12-31")), ]
MSP.AS.2 <- MSP.AS[which(MSP.AS$date >= as.Date("2003-01-01") & MSP.AS$date <= as.Date("2016-12-31")), ]



### Select necessary variables
hosp.AS.3 <- select(hosp.AS.2, studyid = STUDYID, date = ADDATE, source)
MSP.AS.3 <- select(MSP.AS.2, studyid, date, source)


hosp.AS.3$DAD_claim <- 1
hosp.AS.3$MSP_claim <- 0

MSP.AS.3$MSP_claim <- 1
MSP.AS.3$DAD_claim <- 0


# dup.hosp <- hosp.AS.3[which(duplicated(hosp.AS.3)), ]
# dup.MSP <- MSP.AS.3[which(duplicated(MSP.AS.3)), ]

### get visits >= 1 day apart
hosp.AS.3 <- distinct(hosp.AS.3)
MSP.AS.3 <- distinct(MSP.AS.3)


### Combine hospital and MSP visits
hosp.MSP.AS <- rbind(hosp.AS.3, MSP.AS.3)
length(unique(hosp.MSP.AS$studyid))

AS.data <- hosp.MSP.AS

range(AS.data$date)

nrow(AS.data)

length(unique(AS.data$studyid))

### order by study id and date
AS.data <- AS.data[order(AS.data$studyid, AS.data$date), ]


AS.data.with.criteria <- OutcomeCriteria(AS.data, "studyid", "date", "MSP_claim", "DAD_claim", num_years = 2, num_hosp = 1, num_phys = 2)
AS.data.with.criteria$criteria_start_date <- as.Date(AS.data.with.criteria$criteria_start_date, origin = "1970-01-01")
AS.data.with.criteria$criteria_end_date <- as.Date(AS.data.with.criteria$criteria_end_date, origin = "1970-01-01")



filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AS Data with Criteria V4.csv")
readr::write_csv(AS.data.with.criteria, filename)


#readr::read_csv("Data/31-07-2023 08h21m46s AS Data with Criteria V3.csv")
length(unique(AS.data.with.criteria$studyid[which(AS.data.with.criteria$criteria == 1)]))

### Save only those visits with people who meet criteria

AS.data.def <- AS.data.with.criteria %>% filter(criteria == 1)
AS.data.def <- AS.data.def %>% group_by(studyid) %>% mutate(AS_date = criteria_start_date)


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AS Data who meet criteria V4.csv")
readr::write_csv(AS.data.def, filename)


#AS.data.def <- readr::read_csv("Data/31-07-2023 08h22m11s AS Data who meet criteria V3.csv")

colnames(AS.data.def)

AS.data.def <- AS.data.def[order(AS.data.def$studyid, AS.data.def$AS_date), ]

### Create data set with necessary variables for those who meet criteria for AS
AS.cohort <- AS.data.def[-which(duplicated(AS.data.def$studyid)), ] %>% select(studyid, AS_date)


### people whose first visit was in the wash-in date:
AS.wash.in <- AS.cohort %>% filter(AS_date < as.Date("2005-01-01"))

AS.study.period <- AS.cohort %>% filter(AS_date >= as.Date("2005-01-01") & AS_date <= as.Date("2014-12-31"))
range(AS.study.period$AS_date)

### add wash in and wash out variables 

AS.cohort <- AS.cohort %>% mutate(wash_in = ifelse(AS_date < as.Date("2005-01-01"), 1, 0))
AS.cohort <- AS.cohort %>% mutate(wash_out = ifelse(AS_date > as.Date("2014-12-31"), 1, 0))

length(which(AS.cohort$wash_in ==0 & AS.cohort$wash_out == 0))


# load registry data with birth dates


### registry data
reg <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv")
reg$birth_date <- as.Date(reg$birth_date, tryFormats =  "%m/%d/%Y") 

### calculate age at AS
AS.cohort <- left_join(AS.cohort, reg, by = "studyid")
AS.cohort <- AS.cohort %>% mutate(AS_age = as.numeric(as.Date(AS_date) - as.Date(birth_date))/365)


### load registry start and end dates

reg.2 <- readr::read_csv("Data/reg_start_end_date_for_rheum_2023-05-19.csv")
colnames(reg.2)


AS.cohort <- left_join(AS.cohort, reg.2, by = "studyid") 
AS.cohort <- AS.cohort %>% mutate(AS_year = substr(AS_date, 1, 4))

length(which(is.na(AS.cohort$reg_start_date_starting_2005)))
length(which(is.na(AS.cohort$reg_end_date)))


### remove those that are not registered in the study period
AS.cohort <- AS.cohort %>% filter(!is.na(reg_start_date_starting_2005))


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss AS Cohort V4.csv")
readr::write_csv(AS.cohort, filename)
