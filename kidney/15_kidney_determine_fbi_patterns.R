### How many people with 8 established FBI for kidney outcomes have more than multiple FBI?
### How many of these follow particular patterns of FBI?
### And, how many of these have kidney outcomes during the study period?
### Author: Bryn Crandles
### R version: 4.0.5
### Date: Oct 26 2022


rm(list = ls())
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")
kidney.timeline <- read.csv("Data/kidney_timeline_new_definitions.csv")[ , -1]

num.FBI <- apply(kidney.timeline[ , 2:15], 1, function(x){sum(grepl("FBI", x))})

num.FBI
max(num.FBI)

length(which(num.FBI == 1))
length(which(num.FBI > 1))

more.than.one.FBI.studyid <- kidney.timeline$studyid[which(num.FBI > 1)]
#more.than.one.FBI <- pano.kidney.FBI[which(pano.kidney.FBI$studyid %in% more.than.one.FBI.studyid), ]
more.than.one.FBI.kidney.timeline <- kidney.timeline[which(num.FBI > 1), ]

### Step 1: flag those who have co-infection with more than one pathogen at the same time, once during the study (ie if onsets occur within 30 days)
more.than.one.FBI.kidney.timeline$same_time_diff_pathogen <- 0
### loop to flag these
# for(i in 1:length(more.than.one.FBI.studyid)){
#   temp <- more.than.one.FBI.pano[which(more.than.one.FBI.pano$studyid == more.than.one.FBI.studyid[i]), ]
#   ### take difference between minimum and maximum dates of FBI - if it is within 30 days, then we say the infections occurred at the same time
#   time.diff <- diff(range(temp$onset_data_estimate))
#   ### want pathogens to be different
#   same.pathogen <- ifelse(length(unique(temp$SURV_CONDITION)) < length(temp$SURV_CONDITION), 1, 0)
#   ### if all the dates are within 30 days, and pathogens are different, then they have co-infection with more than one pathogen at the same time, once during the study
#   more.than.one.FBI.kidney.timeline$same_time_diff_pathogen[i] <- ifelse((time.diff <= 30) & same.pathogen == 0, 1, 0)
# }


for(i in 1:length(more.than.one.FBI.studyid)){
  temp <- more.than.one.FBI.kidney.timeline[which(more.than.one.FBI.kidney.timeline$studyid == more.than.one.FBI.studyid[i]), ]
  fbi.date.col <- which(grepl("FBI", temp)) + 14
  fbi.time <- as.Date(t(temp[fbi.date.col]))
  fbi.type <- temp[which(!is.na(temp[43:47])) + 42]
  ### take difference between minimum and maximum dates of FBI - if it is within 30 days, then we say the infections occurred at the same time
  time.diff <- diff(range(fbi.time))
  ### want pathogens to be different 
  same.pathogen <- ifelse(length(unique(fbi.type)) < length(fbi.type), 1, 0)
  ### if all the dates are within 30 days, and pathogens are different, then they have co-infection with more than one pathogen at the same time, once during the study
  more.than.one.FBI.kidney.timeline$same_time_diff_pathogen[i] <- ifelse((time.diff <= 30) & same.pathogen == 0, 1, 0)
}


### how many?
sum(more.than.one.FBI.kidney.timeline$same_time_diff_pathogen)


### Step 2: remove those from Step 1, and now flag those who have more than one infection at different times during the study period, all with the same pathogen
leftover.multiple.FBI <- more.than.one.FBI.kidney.timeline[-which(more.than.one.FBI.kidney.timeline$same_time_diff_pathogen == 1), ]
leftover.multiple.FBI.studyid <- unique(leftover.multiple.FBI$studyid)
leftover.multiple.FBI$diff_time_same_pathogen <- 0

for(i in 1:length(leftover.multiple.FBI.studyid)){
  temp <- leftover.multiple.FBI[which(leftover.multiple.FBI$studyid == leftover.multiple.FBI.studyid[i]), ]
  fbi.date.col <- which(grepl("FBI", temp)) + 14
  fbi.time <- as.Date(t(temp[fbi.date.col]))
  fbi.type <- temp[which(!is.na(temp[43:47])) + 42]
  ### take difference between minimum and maximum dates of FBI - if it is within 30 days, then we say the infections occurred at the same time
  time.diff <- diff(range(fbi.time))
  ### are all FBIs from the same pathogen?
  same.pathogen <- ifelse(length(unique(as.character(fbi.type))) == 1, 1, 0)
  # temp <- more.than.one.FBI.pano[which(more.than.one.FBI.pano$studyid == leftover.multiple.FBI.studyid[i]), ]
  # time.diff <- diff(range(temp$onset_data_estimate))
  # same.pathogen <- ifelse(length(unique(temp$SURV_CONDITION)) == 1, 1, 0)
  leftover.multiple.FBI$diff_time_same_pathogen[i] <- ifelse(time.diff > 30 & same.pathogen == 1, 1, 0)
}

### how many?
sum(leftover.multiple.FBI$diff_time_same_pathogen)

#leftover.pano.kidney.FBI <- pano.kidney.FBI[which(pano.kidney.FBI$studyid %in% leftover.studyid[which(leftover$diff_time_same_pathogen == 1)]), ]


### Step 3: remove those from Step 2, and now flag those who have more than one infection at different times during the study period, each with a single different pathogen
leftover.multiple.FBI1 <- leftover.multiple.FBI[-which(leftover.multiple.FBI$diff_time_same_pathogen == 1), ]
leftover.multiple.FBI1.studyid <- unique(leftover.multiple.FBI1$studyid)
leftover.multiple.FBI1$diff_time_single_diff_pathogen <- 0

same.pathogen.vector <- numeric(length(leftover.multiple.FBI1.studyid))
for(i in 1:length(leftover.multiple.FBI1.studyid)){
  temp <- leftover.multiple.FBI1[which(leftover.multiple.FBI1$studyid == leftover.multiple.FBI1.studyid[i]), ]
  fbi.date.col <- which(grepl("FBI", temp)) + 14
  fbi.time <- as.Date(t(temp[fbi.date.col]))
  fbi.type <- temp[which(!is.na(temp[43:47])) + 42]
  ### take difference between minimum and maximum dates of FBI - if it is within 30 days, then we say the infections occurred at the same time
  any.same.time <- ifelse(any(diff(fbi.time) <= 30), 1, 0)
  ### are all FBIs from the same pathogen?
  any.same.pathogen <- ifelse(length(unique(as.character(fbi.type))) < length(as.character(fbi.type)), 1, 0)
  if(any.same.time == 0 & any.same.pathogen == 0){
    leftover.multiple.FBI1$diff_time_single_diff_pathogen[i] <- 1
  }
}

sum(leftover.multiple.FBI1$diff_time_single_diff_pathogen)

same.time.diff.pathogen <- more.than.one.FBI.kidney.timeline[which(more.than.one.FBI.kidney.timeline$same_time_diff_pathogen == 1), 1:47]
diff.time.same.pathogen <- leftover.multiple.FBI[which(leftover.multiple.FBI$diff_time_same_pathogen == 1), 1:47]
diff.time.diff.pathogen <- leftover.multiple.FBI1[which(leftover.multiple.FBI1$diff_time_single_diff_pathogen == 1), 1:47]
diff.pattern <- leftover.multiple.FBI1[which(leftover.multiple.FBI1$diff_time_single_diff_pathogen == 0), 1:47]

write.csv(same.time.diff.pathogen, "Data//Multiple_FBI_same_time_diff_pathogen.csv")
write.csv(diff.time.diff.pathogen, "Data//Multiple_FBI_diff_time_diff_pathogen.csv")
write.csv(diff.time.same.pathogen, "Data//Multiple_FBI_diff_time_same_pathogen.csv")
write.csv(diff.pattern, "Data//Multiple_FBI_diff_pattern.csv")
