### Purpose: CREATE HIV DATA SET FOR MORTALITY MODELS WITH HIV
### R version 4.0.5
### Author: Bryn Crandles
### Date: January 2024

rm(list = ls())
setwd("R:/bcrandles-15-180/Mortality/")

# CCI data
CCI.data <- readr::read_csv("R:/working/zchen-15-180/DATA/cci_full.csv")
colnames(CCI.data)[1] <- "studyid"
CCI.data$date <- as.Date(CCI.data$date)

HIV <- CCI.data %>% filter(CC_GRP_17 == 1) %>% select(studyid, HIV_date = date)
HIV <- HIV %>% group_by(studyid) %>% mutate(HIV_dx_date = min(HIV_date))
HIV <- unique(HIV[, c(1, 3)])

filename <- format(Sys.time(), "Data/%d-%m-%Y %Hh%Mm%Ss HIV Data.csv")


readr::write_csv(HIV, filename)
