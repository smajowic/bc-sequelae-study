### Purpose: create data set for celiac cohort
###   REVISION AUGUST 2023: REMOVE VISITS WITH SERVUNITS <= 0
### Author: Bryn Crandles
### R version: 4.0.5
### Date: August 2023


rm(list = ls())
setwd("R:/bcrandles-15-180/Gastro/Gastro-V2/")
library(tidyr)
library(dplyr)


### Read in flagged visits from SAS
hosp.celiac <- read.csv("Data/hosp_celiac_flag.csv")
MSP.celiac <- read.csv("Data/msp_celiac_flag.csv") %>% filter(servunits > 0)

length(unique(hosp.celiac$STUDYID))
length(unique(MSP.celiac$studyid))

hosp.check <- apply(hosp.celiac[ , 4:53], 1, function(x){any(grepl("579", x)) | any(grepl("K900", x))})
all(hosp.check)

MSP.check <- apply(MSP.celiac[ , 5:10],1, function(x){any(grepl("579", x)) | any(grepl("K900", x))})
all(MSP.check)

### Assign source numbers
hosp.celiac$source <- 2
MSP.celiac$source <- 1

### Make sure in date format
hosp.celiac$ADDATE <- as.Date(hosp.celiac$ADDATE)
MSP.celiac$date <- as.Date(MSP.celiac$date)


### Get visits in wash-in and study periods
hosp.celiac.2 <- hosp.celiac[which(hosp.celiac$ADDATE >= "2003-01-01" & hosp.celiac$ADDATE <= "2014-12-31"), ]
MSP.celiac.2 <- MSP.celiac[which(MSP.celiac$date >= "2003-01-01" & MSP.celiac$date <= "2014-12-31"), ]

### Select necessary variables
hosp.celiac.3 <- select(hosp.celiac.2, studyid = STUDYID, date = ADDATE, source)
MSP.celiac.3 <- select(MSP.celiac.2, studyid, date, source)


### Combine hospital and MSP visits
hosp.MSP.celiac <- rbind(hosp.celiac.3, MSP.celiac.3)
length(unique(hosp.MSP.celiac$studyid))

celiac.data <- hosp.MSP.celiac %>% arrange(studyid, date)


celiac.studyid <- unique(celiac.data$studyid)
source <- character(length(celiac.studyid))

celiac.data <- celiac.data %>% group_by(studyid) %>% mutate(celiac_date = min(date))

celiac <- celiac.data %>% select(studyid, celiac_date) %>% distinct()
celiac <- celiac %>% mutate(celiac_year = substr(celiac_date, 1, 4))

celiac.wash.in.study.period <- celiac %>% filter(celiac_date >= as.Date("2003-01-01") & celiac_date <= as.Date("2014-12-31"))

filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss Celiac Clean Data 2003 to 2014 V2.csv")

readr::write_csv(celiac.wash.in.study.period, filename)

### REVISED WASH-IN PERIOD: EITHER (1) 5 YEARS REGISTERED WITHOUT BEING DIAGNOSED WITH CELIAC: SINCE 2003 -> SO MIN celiac DATE IS IN 2008.
###                         OR     (2) 6 MONTHS-5 YEARS OLD AND REGISTERED SINCE BIRTH: SINCE 2005 - BECAUSE MIN FBI DATE IS JAN 1 2005.


## load birth date
birth.date <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv")
birth.date$birth_date <- as.Date(birth.date$birth_date, tryFormats =  "%m/%d/%Y") 
birth.date <- birth.date %>% select(studyid, sex, birth_date)

### registry start dates

reg <- readr::read_csv("Data/allreg_with_reg_start_and_end_date_May3.csv")[, -1]


celiac.wash.in.study.period.with.reg <- left_join(celiac.wash.in.study.period, birth.date, by = "studyid")

celiac.wash.in.study.period.with.reg <- left_join(celiac.wash.in.study.period.with.reg, reg, by = "studyid")


## calculate time from reg start to celiac
celiac.wash.in.study.period.with.reg$time_from_reg_start_to_celiac <- as.numeric(as.Date(celiac.wash.in.study.period.with.reg$celiac_date) - as.Date(celiac.wash.in.study.period.with.reg$reg_start_date))
celiac.wash.in.study.period.with.reg$celiac_year 


min(celiac.wash.in.study.period.with.reg$reg_start_date, na.rm = TRUE)

### remove those with celiac < 6 months old

celiac.wash.in.study.period.with.reg$time_from_birth_to_celiac <- as.Date(celiac.wash.in.study.period.with.reg$celiac_date) - as.Date(celiac.wash.in.study.period.with.reg$birth_date)

### remove those less than 6 months old

celiac.wash.in.study.period.with.reg.2 <- celiac.wash.in.study.period.with.reg[-which(celiac.wash.in.study.period.with.reg$time_from_birth_to_celiac < 365.25/2), ]



### those 5 years old or less
celiac.wash.in.study.period.with.reg.less.than.5.years.old <- celiac.wash.in.study.period.with.reg.2[which(celiac.wash.in.study.period.with.reg.2$time_from_birth_to_celiac <= 365.25*5), ]


### condition 1: determine if registered from birth:
### because we are estimating the birth dates using the 15th of each month,
### in some cases, birth date will be ~ 1 month before registry start date even if registered from birth

### define: if birth date is <= 30 days prior to registry start date, consider them to be registered from birth.
time.from.birth.to.reg <- numeric(nrow(celiac.wash.in.study.period.with.reg.less.than.5.years.old))
for(i in 1:nrow(celiac.wash.in.study.period.with.reg.less.than.5.years.old)){
  birth.date <- as.Date(celiac.wash.in.study.period.with.reg.less.than.5.years.old$birth_date[i])
  reg.start.date <- as.Date(celiac.wash.in.study.period.with.reg.less.than.5.years.old$reg_start_date[i])
  time.from.birth.to.reg[i] <- as.numeric(reg.start.date - birth.date)
}

### indicator if they are registered at birth
reg.at.birth <- ifelse(time.from.birth.to.reg <= 30, 1, 0)

#### second condition: no gaps in registry until celiac date
gap.total.from.reg.start.to.celiac <- character(nrow(celiac.wash.in.study.period.with.reg.less.than.5.years.old))
for(i in 1:nrow(celiac.wash.in.study.period.with.reg.less.than.5.years.old)){
  celiac.year <- as.numeric(substr(celiac.wash.in.study.period.with.reg.less.than.5.years.old$celiac_year[i], 3, 4))
  reg.start.year <- as.numeric(substr(celiac.wash.in.study.period.with.reg.less.than.5.years.old$reg_start_date[i], 3, 4))
  reg.start.year.full <- as.numeric(substr(celiac.wash.in.study.period.with.reg.less.than.5.years.old$reg_start_date[i], 1, 4))
  ### if registry start in 2014, then don't calculate gaps between years (we only consider study period up until 2014)
  if(reg.start.year.full <= 2013){
    if(reg.start.year < 9){
      gap.col <- paste0("gap_0", reg.start.year, "_0", reg.start.year + 1)
      gap.total <- celiac.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
      if((reg.start.year + 1) < (celiac.year - 1)){
        for(j in (reg.start.year + 1):(celiac.year - 1)){
          if(j < 9){
            gap.col <- paste0("gap_0", j, "_0", j + 1)
          } else if(j == 9){
            gap.col <- paste0("gap_0", j, "_", j + 1)
          } else if (j > 9){
            gap.col <- paste0("gap_", j, "_", j + 1)
          }
          gap.total <- gap.total + celiac.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
        }
      }
    } else if(reg.start.year == 9){
      gap.col <- paste0("gap_0", reg.start.year, "_", reg.start.year + 1)
      gap.total <- celiac.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
      if((reg.start.year + 1) < celiac.year - 1){
        for(j in (reg.start.year + 1):(celiac.year - 1)){
          gap.col <- paste0("gap_", j, "_", j + 1)
          gap.total <- gap.total + celiac.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
        }
      }
    } else if (reg.start.year > 9){
      gap.col <- paste0("gap_", reg.start.year, "_", reg.start.year + 1)
      gap.total <- celiac.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
      if((reg.start.year + 1) < celiac.year - 1){
        for(j in (reg.start.year + 1):(celiac.year - 1)){
          gap.col <- paste0("gap_", j, "_", j + 1)
          gap.total <- gap.total + celiac.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
        }
      }
    }
    gap.total.from.reg.start.to.celiac[i] <- gap.total
  } else if(reg.start.year.full == 2014){
    ### record if registry started in 2014
    gap.total.from.reg.start.to.celiac[i] <- "Reg start 2014"
  }
}

table(gap.total.from.reg.start.to.celiac)
sum(unname(table(gap.total.from.reg.start.to.celiac)))

### Look at those who have NA gap totals
which(is.na(gap.total.from.reg.start.to.celiac))

gap.total.from.reg.start.to.celiac <- unlist(gap.total.from.reg.start.to.celiac)
### rename NA (they have at least 365 days gap, since NA means they weren't registered for at least one year)
gap.total.from.reg.start.to.celiac[which(is.na(gap.total.from.reg.start.to.celiac))] <- ">=365"

any(gap.total.from.reg.start.to.celiac == "", na.rm = TRUE)


### keep those <= 5 years old who are registered at birth, AND who either (1) have no gaps, or (2) were registered in 2014
celiac.wash.in.study.period.with.reg.less.than.5.years.old.KEEP <- celiac.wash.in.study.period.with.reg.less.than.5.years.old[which(reg.at.birth == 1 & (gap.total.from.reg.start.to.celiac == "0" | gap.total.from.reg.start.to.celiac == "Reg start 2014")), ]



### Now, for those who are older than 5 years old, is there >= 5 years between reg start date and celiac date?
celiac.wash.in.study.period.with.reg.older.than.5.years <- celiac.wash.in.study.period.with.reg.2[-which(celiac.wash.in.study.period.with.reg.2$studyid %in% celiac.wash.in.study.period.with.reg.less.than.5.years.old$studyid), ]
celiac.wash.in.study.period.with.reg.5.years.prior <- celiac.wash.in.study.period.with.reg.older.than.5.years[which(celiac.wash.in.study.period.with.reg.older.than.5.years$time_from_reg_start_to_celiac >= 365.25*5), ]


### Put together
celiac.wash.in.study.period.with.reg.NEW <- rbind(celiac.wash.in.study.period.with.reg.5.years.prior, celiac.wash.in.study.period.with.reg.less.than.5.years.old.KEEP)

celiac.wash.in.study.period.with.reg.NEW <- celiac.wash.in.study.period.with.reg.NEW %>% mutate(celiac_age = as.numeric(as.Date(celiac_date) - as.Date(birth_date))/365)
min(celiac.wash.in.study.period.with.reg.NEW$celiac_date)
max(celiac.wash.in.study.period.with.reg.NEW$celiac_date)


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss Celiac Revised Wash In V3.csv")

readr::write_csv(celiac.wash.in.study.period.with.reg.NEW, filename)


celiac.wash.in.study.period.with.reg.NEW2 <- celiac.wash.in.study.period.with.reg.NEW %>% filter(celiac_year >= 2005)
min(celiac.wash.in.study.period.with.reg.NEW2$celiac_year)

filename2 <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss Celiac Revised Wash In Years 2005-2014 V3.csv")

readr::write_csv(celiac.wash.in.study.period.with.reg.NEW2, filename2)



celiac.wash.in.study.period.with.reg.NEW3 <- celiac.wash.in.study.period.with.reg.NEW %>% filter(celiac_year >= 2008)
min(celiac.wash.in.study.period.with.reg.NEW3$celiac_year)


filename3 <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss Celiac Revised Wash In Years 2008-2014 V3.csv")

readr::write_csv(celiac.wash.in.study.period.with.reg.NEW3, filename3)


