### Purpose: create data set for IBS cohort
###     New definition combining our starting definition with further exclusions from Nakao et al. (2017) and Scallan et al. (2019) papers
###     Find those with codes for IBS (564.1, K58.0, K58.9, F45.3) (from SAS)
###     No UC, CD, celiac, diseases of pancreas, colorectal or anal cancer, pancreatic cancer, 
###                   ovarian or uterine cancer, chronic liver disease and cirrhosis 
###     REVISION AUGUST 2023: REMOVE MSP VISITS WITH SERVUNITS <= 0
### Author: Bryn Crandles
### R version: 4.0.5
### Date: July 2023

setwd("R:/bcrandles-15-180/Gastro/Gastro-V2")
rm(list = ls())
library(dplyr)


### Read in flagged IBS visits from SAS
hosp.IBS <- read.csv("Data/hosp_IBS_flag.csv")
MSP.IBS <- read.csv("Data/msp_IBS_flag.csv")
MSP.IBS.2 <- MSP.IBS %>% filter(servunits > 0)
MSP.IBS.no.servunits.greater.than.0 <- MSP.IBS %>% filter(servunits <= 0)

length(which(!(MSP.IBS.no.servunits.greater.than.0$studyid %in% MSP.IBS.2$studyid)))

IBS.codes <- c('5641', 'K580', 'K589', 'F453')

hosp.check <- apply(hosp.IBS[ , 5:53], 1, function(x){any(grepl("5641", x)) | any(grepl("K580", x)) | any(grepl("K589", x)) | any(grepl("F453", x))})
all(hosp.check)

MSP.check <- apply(MSP.IBS.2[ , 5:10],1, function(x){any(grepl("5641", x)) | any(grepl("K580", x)) | any(grepl("K589", x)) | any(grepl("F453", x))})
all(MSP.check)


length(unique(hosp.IBS$STUDYID))
length(unique(MSP.IBS.2$studyid))

### Assign source numbers
hosp.IBS$source <- 2
MSP.IBS.2$source <- 1

### Make sure in date format
hosp.IBS$ADDATE <- as.Date(hosp.IBS$ADDATE)
MSP.IBS.2$date <- as.Date(MSP.IBS.2$date)


### Get visits in wash-in and study periods
hosp.IBS.2 <- hosp.IBS[which(hosp.IBS$ADDATE >= as.Date("2003-01-01") & hosp.IBS$ADDATE <= as.Date("2014-12-31")), ]
MSP.IBS.2 <- MSP.IBS.2[which(MSP.IBS.2$date >= as.Date("2003-01-01") & MSP.IBS.2$date <= as.Date("2014-12-31")), ]

### Select necessary variables
hosp.IBS.3 <- select(hosp.IBS.2, studyid = STUDYID, date = ADDATE, source)
MSP.IBS.3 <- select(MSP.IBS.2, studyid, date, source)


### Combine hospital and MSP visits
hosp.MSP.IBS <- rbind(hosp.IBS.3, MSP.IBS.3)
length(unique(hosp.MSP.IBS$studyid))


### 84732 people with IBS in the wash-in and study periods



IBS.data <- hosp.MSP.IBS

### get IBS diagnosis date
IBS.data <- IBS.data %>% group_by(studyid) %>% mutate(IBS_date = min(date))

### select necessary variables and add year
IBS <- IBS.data %>% select(studyid, IBS_date) %>% distinct()
IBS <- IBS %>% mutate(IBS_year = substr(IBS_date, 1, 4))

filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss IBS All Data (with people with exclusions) 2003 to 2014 V2.csv")
readr::write_csv(IBS, filename)


### who has codes for IBS and not any of the exclusions in the wash in and study periods?
IBS.MSP.exclusions.data <- readr::read_csv("Data/msp_exclusions_IBS_flag.csv")

colnames(IBS.MSP.exclusions.data)
IBS.MSP.exclusions.data$date <- as.Date(IBS.MSP.exclusions.data$date)

### NEW - ADDED CODES C56, C57 PER ELENI EMAIL APRIL 14
IBS.hosp.exclusions.data <- read.csv("Data/hosp_exclusions_IBS_flag_NEW.csv")
IBS.hosp.exclusions.data$ADDATE <- as.Date(IBS.hosp.exclusions.data$ADDATE)
nrow(IBS.hosp.exclusions.data)

#### I REALIZED HERE THAT THE HOSPITAL VISITS ONLY GO UP TO MARCH 2016 (USING MERGED HOSPITAL DATA FROM MAHMOOD) - ADD HOSP VISITS IN 2016-17
IBS.hosp.exclusions.data.2016 <- read.csv("Data/hosp_exclusions_IBS_flag_2016_2017.csv")


### combine
IBS.hosp.exclusions.data <- rbind(select(IBS.hosp.exclusions.data, STUDYID, ADDATE, starts_with("DIAGX"), 
                                         UC_flag, CD_flag, celiac_flag, disease_panc_flag, col_an_cancer_flag, panc_cancer_flag, ov_ut_cancer_flag, chr_liver_disease_cirrh_flag),
                                  select(IBS.hosp.exclusions.data.2016, STUDYID, ADDATE, starts_with("DIAGX"), 
                                         UC_flag, CD_flag, celiac_flag, disease_panc_flag, col_an_cancer_flag, panc_cancer_flag, ov_ut_cancer_flag, chr_liver_disease_cirrh_flag))

nrow(IBS.hosp.exclusions.data)
colnames(IBS.hosp.exclusions.data)



min(IBS.hosp.exclusions.data$ADDATE, na.rm = TRUE)
max(IBS.hosp.exclusions.data$ADDATE, na.rm = TRUE)

### Get visits in 2003-2016
IBS.MSP.exclusions.data.2 <- IBS.MSP.exclusions.data %>% filter(date >= as.Date("2003-01-01") & date <= as.Date("2016-12-31"))
IBS.hosp.exclusions.data.2 <- IBS.hosp.exclusions.data %>% filter(ADDATE >= as.Date("2003-01-01") & ADDATE <= as.Date("2016-12-31"))
### REVISION - Get MSP claims with servunits > 0 
IBS.MSP.exclusions.data.2 <- IBS.MSP.exclusions.data.2 %>% filter(servunits > 0)

### combine MSP and hospital visits for exclusions
IBS.MSP.exclusions.data.3 <- IBS.MSP.exclusions.data.2 %>% select(studyid, date)
IBS.hosp.exclusions.data.3 <- IBS.hosp.exclusions.data.2 %>% select(studyid = STUDYID, date = ADDATE)
IBS.exclusions <- rbind(IBS.MSP.exclusions.data.3, IBS.hosp.exclusions.data.3)


### find out how many people have exclusions only in the wash out (2015-2016) and not in the wash-in or study periods
### claims for exclusions in wash-in and study periods
IBS.exclusions.wash.in.study.period <- IBS.exclusions %>% filter(date <= as.Date("2014-12-31")) 
### claims for exclusions in wash-out period
IBS.exclusions.wash.out <- IBS.exclusions %>% filter(date > as.Date("2014-12-31"))

### study ids for people with exclusions in wash in and study periods 
IBS.exclusions.wash.in.study.period.studyid <- unique(IBS.exclusions.wash.in.study.period$studyid)

### study ids for people with exclusions in wash out period
IBS.exclusions.wash.out.studyid <- unique(IBS.exclusions.wash.out$studyid)

### get people with claims for IBS and one of 8 exclusions in the wash in or study period
IBS.with.exclusions.in.wash.in.study.period <- IBS[which(IBS$studyid %in% IBS.exclusions.wash.in.study.period.studyid), ] #IBS %>% filter(studyid %in% IBS.exclusions.wash.in.study.period.studyid)
### study ids for these people
IBS.with.exclusions.in.wash.in.study.period.studyid <- IBS.with.exclusions.in.wash.in.study.period$studyid

### get people with claims for IBS and one of 8 exclusions in the wash-out period
IBS.with.exclusions.in.wash.out <- IBS[which(IBS$studyid %in% IBS.exclusions.wash.out.studyid), ] #IBS %>% filter(studyid %in% IBS.exclusions.wash.out.studyid)
### study ids for these people
IBS.with.exclusions.in.wash.out.studyid <- IBS.with.exclusions.in.wash.out$studyid

length(unique(IBS.with.exclusions.in.wash.in.study.period$studyid))
length(unique(IBS.with.exclusions.in.wash.out$studyid))



length(which(!(IBS.with.exclusions.in.wash.out$studyid %in% IBS.with.exclusions.in.wash.in.study.period$studyid)))
length(which(!(IBS.with.exclusions.in.wash.out$studyid %in% IBS.with.exclusions.in.wash.in.study.period$studyid)))/nrow(IBS) * 100
flag.wash.out.exclusions.studyid <- IBS.with.exclusions.in.wash.out.studyid[which(!(IBS.with.exclusions.in.wash.out.studyid %in% IBS.with.exclusions.in.wash.in.study.period.studyid))]

### remove those with exclusions in wash in and study period
IBS.2 <- IBS[which(!(IBS$studyid %in% IBS.exclusions.wash.in.study.period.studyid)), ] #IBS %>% filter(!(studyid %in% IBS.exclusions.wash.in.study.period.studyid))
### flag those who have exclusions only in wash-out
IBS.2 <- IBS.2 %>% mutate(wash_out_exclusions = ifelse(studyid %in% flag.wash.out.exclusions.studyid, 1, 0))

sum(IBS.2$wash_out_exclusions)
### there are 1730 people who have codes for IBS in the wash-in and study periods, and codes for exclusions only in the wash-out period. 

# ### check that every visit has at least one code that we are going to exclude
# MSP.check <- apply(IBS.MSP.exclusions.data[ , 5:10], 1, function(x){any(grepl("555", x)) | any(grepl("556", x)) | any(grepl("579", x)) | any(grepl("577", x)) | any(grepl("153", x)) | any(grepl("154", x)) | any(grepl("157", x)) | any(grepl("183", x)) | any(grepl("571", x))})
# all(MSP.check)
# 
# hosp.check <- apply(IBS.hosp.exclusions.data[ , 4:53], 1, function(x){any(grepl("555", x)) | any(grepl("K50", x)) | any(grepl("556", x)) | any(grepl("K51", x)) | any(grepl("579", x)) | any(grepl("K900", x)) | any(grepl("577", x)) | any(grepl("K85", x)) | any(grepl("K86", x)) | any(grepl("153", x)) | any(grepl("154", x)) | any(grepl("C18", x)) | any(grepl("C19", x)) | any(grepl("C20", x)) | any(grepl("C21", x)) | any(grepl("157", x)) | any(grepl("C25",x)) | any(grepl("183", x)) | any(grepl("C56", x)) | any(grepl("C57", x)) | any(grepl("571" ,x)) | any(grepl("B18", x)) | any(grepl("K700", x)) | any(grepl("K701", x)) | any(grepl("K702", x)) | any(grepl("K703" ,x)) | any(grepl("K709", x))| any(grepl("K713", x)) | any(grepl("K714", x)) | any(grepl("K715", x)) | any(grepl("K717", x)) | any(grepl("K73", x)) | any(grepl("K74", x)) | any(grepl("K760", x)) | any(grepl("K762", x)) | any(grepl("K763", x)) | any(grepl("K764", x)) | any(grepl("K768", x)) | any(grepl("K769", x)) | any(grepl("Z944", x))} )
# all(hosp.check)
# 
# codeK762 <- apply(IBS.hosp.exclusions.data.2[, 4:53], 1, function(x){any(grepl("K762", x))})
# sum(codeK762)
# 
# codeK763 <- apply(IBS.hosp.exclusions.data.2[, 4:53], 1, function(x){any(grepl("K763", x))})
# sum(codeK763)
# 
# codeK764 <- apply(IBS.hosp.exclusions.data.2[, 4:53], 1, function(x){any(grepl("K764", x))})
# sum(codeK764)


### check that every visit has at least one code that we are going to exclude
### hospital (ICD10) codes:
### 

# hosp.check <- apply(IBS.hosp.exclusions.data[ , 4:53], 1, function(x){any(grepl("555", x)) | any(grepl("556", x)) | any(grepl("579", x)) | any(grepl("577", x)) | any(grepl("153", x)) | any(grepl("154", x)) | any(grepl("157", x)) | any(grepl("183", x)) | any(grepl("571", x))})
# all(hosp.check)


### double check - IBS data in wash-in and study periods
IBS.wash.in.study.period <- IBS.2 %>% filter(IBS_date <= as.Date("2014-12-31"))


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss IBS Clean Data 2003 to 2014 V2.csv")
readr::write_csv(IBS.wash.in.study.period, filename)


sum(IBS.wash.in.study.period$wash_out_exclusions)


###### ---------------------------------------------------------------------------------------------------------------------------######
### REVISED WASH-IN PERIOD: EITHER (1) 5 YEARS REGISTERED WITHOUT BEING DIAGNOSED WITH IBS: SINCE 2003 -> SO MIN IBS DATE IS IN 2008.
###                         OR     (2) 6 MONTHS-5 YEARS OLD AND REGISTERED SINCE BIRTH: SINCE 2005 - BECAUSE MIN FBI DATE IS JAN 1 2005.
#####------------------------------------------------------------------------------------------------------------------------------#####

## load birth date
birth.date <- readr::read_csv("R:/working/zchen-15-180/DATA/reg.csv")
birth.date$birth_date <- as.Date(birth.date$birth_date, tryFormats =  "%m/%d/%Y") 
birth.date <- birth.date %>% select(studyid, sex, birth_date)

### registry start dates

reg <- readr::read_csv("Data/allreg_with_reg_start_and_end_date_May3.csv")[, -1]


### join birth dates and registry starts
IBS.wash.in.study.period.with.reg <- left_join(IBS.wash.in.study.period, birth.date, by = "studyid")
IBS.wash.in.study.period.with.reg <- left_join(IBS.wash.in.study.period.with.reg, reg, by = "studyid")

## calculate time from reg start to IBS
IBS.wash.in.study.period.with.reg$time_from_reg_start_to_IBD <- as.numeric(as.Date(IBS.wash.in.study.period.with.reg$IBS_date) - as.Date(IBS.wash.in.study.period.with.reg$reg_start_date))
IBS.wash.in.study.period.with.reg$IBS_year 


min(IBS.wash.in.study.period.with.reg$reg_start_date, na.rm = TRUE)

### remove those with IBS < 6 months old
IBS.wash.in.study.period.with.reg$time_from_birth_to_IBD <- as.Date(IBS.wash.in.study.period.with.reg$IBS_date) - as.Date(IBS.wash.in.study.period.with.reg$birth_date)

### remove those less than 6 months old

IBS.wash.in.study.period.with.reg.2 <- IBS.wash.in.study.period.with.reg[-which(IBS.wash.in.study.period.with.reg$time_from_birth_to_IBD < 365.25/2), ]



### ---- Those 5 years old or under ---- ### 
IBS.wash.in.study.period.with.reg.less.than.5.years.old <- IBS.wash.in.study.period.with.reg.2[which(IBS.wash.in.study.period.with.reg.2$time_from_birth_to_IBD <= 365.25*5), ]


### condition 1: determine if registered from birth:
### because we are estimating the birth dates using the 15th of each month,
### in some cases, birth date will be ~ 1 month before registry start date even if registered from birth

### define: if birth date is <= 30 days prior to registry start date, consider them to be registered from birth.
time.from.birth.to.reg <- numeric(nrow(IBS.wash.in.study.period.with.reg.less.than.5.years.old))
for(i in 1:nrow(IBS.wash.in.study.period.with.reg.less.than.5.years.old)){
  birth.date <- as.Date(IBS.wash.in.study.period.with.reg.less.than.5.years.old$birth_date[i])
  reg.start.date <- as.Date(IBS.wash.in.study.period.with.reg.less.than.5.years.old$reg_start_date[i])
  time.from.birth.to.reg[i] <- as.numeric(reg.start.date - birth.date)
}

### indicator if they are registered at birth
reg.at.birth <- ifelse(time.from.birth.to.reg <= 30, 1, 0)

#### second condition: no gaps in registry until IBS date
gap.total.from.reg.start.to.IBS <- character(nrow(IBS.wash.in.study.period.with.reg.less.than.5.years.old))
for(i in 1:nrow(IBS.wash.in.study.period.with.reg.less.than.5.years.old)){
  IBS.year <- as.numeric(substr(IBS.wash.in.study.period.with.reg.less.than.5.years.old$IBS_year[i], 3, 4))
  reg.start.year <- as.numeric(substr(IBS.wash.in.study.period.with.reg.less.than.5.years.old$reg_start_date[i], 3, 4))
  reg.start.year.full <- as.numeric(substr(IBS.wash.in.study.period.with.reg.less.than.5.years.old$reg_start_date[i], 1, 4))
  ### if registry start in 2014, then don't calculate gaps between years (we only consider study period up until 2014)
  if(reg.start.year.full <= 2013){
    if(reg.start.year < 9){
      gap.col <- paste0("gap_0", reg.start.year, "_0", reg.start.year + 1)
      gap.total <- IBS.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
      if((reg.start.year + 1) < (IBS.year - 1)){
        for(j in (reg.start.year + 1):(IBS.year - 1)){
          if(j < 9){
            gap.col <- paste0("gap_0", j, "_0", j + 1)
          } else if(j == 9){
            gap.col <- paste0("gap_0", j, "_", j + 1)
          } else if (j > 9){
            gap.col <- paste0("gap_", j, "_", j + 1)
          }
          gap.total <- gap.total + IBS.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
        }
      }
    } else if(reg.start.year == 9){
      gap.col <- paste0("gap_0", reg.start.year, "_", reg.start.year + 1)
      gap.total <- IBS.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
      if((reg.start.year + 1) < IBS.year - 1){
        for(j in (reg.start.year + 1):(IBS.year - 1)){
          gap.col <- paste0("gap_", j, "_", j + 1)
          gap.total <- gap.total + IBS.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
        }
      }
    } else if (reg.start.year > 9){
      gap.col <- paste0("gap_", reg.start.year, "_", reg.start.year + 1)
      gap.total <- IBS.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
      if((reg.start.year + 1) < IBS.year - 1){
        for(j in (reg.start.year + 1):(IBS.year - 1)){
          gap.col <- paste0("gap_", j, "_", j + 1)
          gap.total <- gap.total + IBS.wash.in.study.period.with.reg.less.than.5.years.old[i, gap.col]
        }
      }
    }
    gap.total.from.reg.start.to.IBS[i] <- gap.total
  } else if(reg.start.year.full == 2014){
    ### record if registry started in 2014
    gap.total.from.reg.start.to.IBS[i] <- "Reg start 2014"
  }
}

### Look at those who have NA gap totals
which(is.na(gap.total.from.reg.start.to.IBS))

gap.total.from.reg.start.to.IBS <- unlist(gap.total.from.reg.start.to.IBS)
### rename NA (they have at least 365 days gap, since NA means they weren't registered for at least one year)
gap.total.from.reg.start.to.IBS[which(is.na(gap.total.from.reg.start.to.IBS))] <- ">=365"

any(gap.total.from.reg.start.to.IBS == "", na.rm = TRUE)


### keep those <= 5 years old who are registered at birth, AND who either (1) have no gaps, or (2) were registered in 2014
IBS.wash.in.study.period.with.reg.less.than.5.years.old.KEEP <- IBS.wash.in.study.period.with.reg.less.than.5.years.old[which(reg.at.birth == 1 & (gap.total.from.reg.start.to.IBS == "0" | gap.total.from.reg.start.to.IBS == "Reg start 2014")), ]


### ----- Now, for those who are older than 5 years old, is there >= 5 years between reg start date and IBS date? ---- ###
IBS.wash.in.study.period.with.reg.older.than.5.years <- IBS.wash.in.study.period.with.reg.2[-which(IBS.wash.in.study.period.with.reg.2$studyid %in% IBS.wash.in.study.period.with.reg.less.than.5.years.old$studyid), ]
IBS.wash.in.study.period.with.reg.5.years.prior <- IBS.wash.in.study.period.with.reg.older.than.5.years[which(IBS.wash.in.study.period.with.reg.older.than.5.years$time_from_reg_start_to_IBD >= 365.25*5), ]


### Put together
IBS.wash.in.study.period.with.reg.NEW <- rbind(IBS.wash.in.study.period.with.reg.5.years.prior, IBS.wash.in.study.period.with.reg.less.than.5.years.old.KEEP)

IBS.wash.in.study.period.with.reg.NEW <- IBS.wash.in.study.period.with.reg.NEW %>% mutate(IBS_age = as.numeric(as.Date(IBS_date) - as.Date(birth_date))/365)
min(IBS.wash.in.study.period.with.reg.NEW$IBS_date)
max(IBS.wash.in.study.period.with.reg.NEW$IBS_date)


filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss IBS Revised Wash In V3.csv")

readr::write_csv(IBS.wash.in.study.period.with.reg.NEW, filename)


IBS.wash.in.study.period.with.reg.NEW2 <- IBS.wash.in.study.period.with.reg.NEW %>% filter(IBS_year >= 2005)
min(IBS.wash.in.study.period.with.reg.NEW2$IBS_year)

filename2 <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss IBS Revised Wash In Years 2005-2014 V3.csv")

readr::write_csv(IBS.wash.in.study.period.with.reg.NEW2, filename2)


IBS.wash.in.study.period.with.reg.NEW3 <- IBS.wash.in.study.period.with.reg.NEW %>% filter(IBS_year >= 2008)
min(IBS.wash.in.study.period.with.reg.NEW3$IBS_year)


filename3 <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss IBS Revised Wash In Years 2008-2014 V3.csv")

readr::write_csv(IBS.wash.in.study.period.with.reg.NEW3, filename3)

sum(IBS.wash.in.study.period.with.reg.NEW3$wash_out_exclusions)










