### Determine which people with multiple FBI have kidney outcomes
### Author: Bryn Crandles
### R version: 4.0.5
### Date: Oct 2022


rm(list = ls())
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")

### load data from Number_of_FBI_and_Timing.R
same.time.diff.pathogen <- read.csv("Data/Multiple_FBI_same_time_diff_pathogen.csv")[ , -1]
diff.time.diff.pathogen <- read.csv("Data/Multiple_FBI_diff_time_diff_pathogen.csv")[ , -1]
diff.time.same.pathogen <- read.csv("Data/Multiple_FBI_diff_time_same_pathogen.csv")[ , -1]
diff.pattern <- read.csv("Data/Multiple_FBI_diff_pattern.csv")[ , -1]

more.than.one.FBI.kidney.timeline <- rbind(same.time.diff.pathogen, diff.time.diff.pathogen, diff.time.same.pathogen, diff.pattern)

### Which people with more than one FBI have at least one of the kidney outcomes?
kidney.outcomes.ind <- apply(t(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){grepl("AKI|CKD|HUS|DIA|KT|ESKD", x)})), 1, any)
#kidney.outcomes.ind <- apply(apply(kidney.timeline[, 2:15], 2, function(x){grepl("AKI|CKD|HUS|DIA|KT|ESKD", x)}), 1, any)
sum(kidney.outcomes.ind)
sum(!kidney.outcomes.ind)
more.than.one.FBI.with.kidney.outcomes <- more.than.one.FBI.kidney.timeline[which(kidney.outcomes.ind), ]
more.than.one.FBI.no.kidney.outcomes <- more.than.one.FBI.kidney.timeline[-which(kidney.outcomes.ind), ]


#max(table(more.than.one.FBI.pano$studyid))

AKI.only <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.only <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
CKD.only <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
ESKD.only <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
DIA.only <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
KT.only <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

AKI.HUS <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.CKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.ESKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

HUS.CKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.ESKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


CKD.ESKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
CKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
CKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


ESKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
ESKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

DIA.KT <-  more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

AKI.HUS.CKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.ESKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.CKD.ESKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.CKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.CKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.ESKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.ESKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


HUS.CKD.ESKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.CKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.CKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.ESKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.ESKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


CKD.ESKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
CKD.ESKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
CKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
ESKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

AKI.HUS.CKD.ESKD <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.CKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.CKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.HUS.ESKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.ESKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.HUS.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.CKD.ESKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.CKD.ESKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.CKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.ESKD.DIA.KT  <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


HUS.CKD.ESKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.CKD.ESKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.CKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.ESKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


CKD.ESKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


AKI.HUS.CKD.ESKD.DIA <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.CKD.ESKD.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.HUS.CKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.HUS.ESKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.CKD.ESKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.CKD.ESKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

AKI.HUS.CKD.ESKD.DIA.KT <- more.than.one.FBI.kidney.timeline[which(apply(more.than.one.FBI.kidney.timeline[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

df <- data.frame(n = c(nrow(AKI.only), nrow(HUS.only), nrow(CKD.only), nrow(ESKD.only), nrow(DIA.only), nrow(KT.only), nrow(AKI.HUS), nrow(AKI.CKD), nrow(AKI.ESKD), nrow(AKI.DIA), 
                       nrow(AKI.KT), nrow(HUS.CKD), nrow(HUS.ESKD), nrow(HUS.DIA), nrow(HUS.KT), nrow(CKD.ESKD), nrow(CKD.DIA), nrow(CKD.KT), nrow(ESKD.DIA), nrow(ESKD.KT), nrow(DIA.KT), 
                       nrow(AKI.HUS.CKD), nrow(AKI.HUS.ESKD), nrow(AKI.HUS.DIA), nrow(AKI.HUS.KT), nrow(AKI.CKD.ESKD), nrow(AKI.CKD.DIA), nrow(AKI.CKD.KT), nrow(AKI.ESKD.DIA), nrow(AKI.ESKD.KT),
                       nrow(AKI.DIA.KT), nrow(HUS.CKD.ESKD), nrow(HUS.CKD.DIA), nrow(HUS.CKD.KT), nrow(HUS.ESKD.DIA), nrow(HUS.ESKD.KT), nrow(HUS.DIA.KT), nrow(CKD.ESKD.DIA), nrow(CKD.ESKD.KT), nrow(CKD.DIA.KT), 
                       nrow(ESKD.DIA.KT), nrow(AKI.HUS.CKD.ESKD), nrow(AKI.HUS.CKD.DIA), nrow(AKI.HUS.CKD.KT), nrow(AKI.HUS.ESKD.DIA), nrow(AKI.HUS.ESKD.KT), nrow(AKI.HUS.DIA.KT), 
                       nrow(AKI.CKD.ESKD.DIA), nrow(AKI.CKD.ESKD.KT), nrow(AKI.CKD.DIA.KT), nrow(AKI.ESKD.DIA.KT), nrow(HUS.CKD.ESKD.DIA), nrow(HUS.CKD.ESKD.KT), nrow(HUS.CKD.DIA.KT),
                       nrow(HUS.ESKD.DIA.KT), nrow(CKD.ESKD.DIA.KT), nrow(AKI.HUS.CKD.ESKD.DIA), nrow(AKI.HUS.CKD.ESKD.KT), nrow(AKI.HUS.CKD.DIA.KT), nrow(AKI.HUS.ESKD.DIA.KT),
                       nrow(AKI.CKD.ESKD.DIA.KT), nrow(HUS.CKD.ESKD.DIA.KT), nrow(AKI.HUS.CKD.ESKD.DIA.KT)))
sum(df$n)

df.rownames <-  c("AKI only", "HUS only", "CKD only", "ESKD only", "Dialysis only", "Kidney transplant only", "AKI and HUS", "AKI and CKD", "AKI and ESKD", "AKI and dialysis", 
                  "AKI and kidney transplant", "HUS and CKD", "HUS and ESKD", "HUS and dialysis", "HUS and kidney transplant", "CKD and ESKD", "CKD and dialysis", "CKD and kidney transplant", 
                  "ESKD and dialysis", "ESKD and kidney transplant", "Dialysis and kidney transplant", "AKI and HUS and CKD", "AKI and HUS and ESKD", "AKI and HUS and dialysis", 
                  "AKI and HUS and kidney transplant", "AKI and CKD and ESKD", "AKI and CKD and dialysis", "AKI and CKD and kidney transplant", "AKI and ESKD and dialysis", 
                  "AKI and ESKD and kidney transplant", "AKI and dialysis and kidney transplant", "HUS and CKD and ESKD", "HUS and CKD and dialysis", 
                  "HUS and CKD and kidney transplant", "HUS and ESKD and dialysis", "HUS and ESKD and kidney transplant", "HUS and dialysis and kidney transplant", 
                  "CKD and ESKD and dialysis", "CKD and ESKD and kidney transplant", "CKD and dialysis and kidney transplant", "ESKD and dialysis and kidney transplant", 
                  "AKI, HUS, CKD, and ESKD", "AKI, HUS, CKD, and dialysis", "AKI, HUS, CKD, and kidney transplant", "AKI, HUS, ESKD, and dialysis", 
                  "AKI, HUS, ESKD, and kidney transplant", "AKI, HUS, dialysis, and kidney transplant", "AKI, CKD, ESKD, and dialysis", "AKI, CKD, ESKD, and kidney transplant", 
                  "AKI, CKD, dialysis, and kidney transplant", "AKI, ESKD, dialysis, and kidney transplant", "HUS, CKD, ESKD, and dialysis", "HUS, CKD, ESKD, and kidney transplant", 
                  "HUS, CKD, dialysis, and kidney transplant", "HUS, ESKD, dialysis, and kidney transplant", "CKD, ESKD, dialysis, and kidney transplant", "AKI, HUS, CKD, ESKD, and dialysis",
                  "AKI, HUS, CKD, ESKD, and kidney transplant", "AKI, HUS, CKD, dialysis, and kidney transplant", "AKI, HUS, ESKD, dialysis, and kidney transplant", "AKI, CKD, ESKD, dialysis, and kidney transplant",
                  "HUS, CKD, ESKD, dialysis, and kidney transplant",
                  "AKI, HUS, CKD, ESKD, dialysis, and kidney transplant")
rownames(df) <- df.rownames

df$n[which(df$n <= 5 & df$n > 0)] <- "1 to 5"

write.csv(df, "Data//Kidney_Outcomes_for_8_Est_FBI_Across_Study_Period_Multiple_FBI.csv")


sum(same.time.diff.pathogen$studyid %in% AKI.only$studyid)
sum(diff.time.same.pathogen$studyid %in% AKI.only$studyid)
sum(diff.time.diff.pathogen$studyid %in% AKI.only$studyid)
sum(diff.pattern$studyid %in% AKI.only$studyid)


sum(same.time.diff.pathogen$studyid %in% CKD.only$studyid)
sum(diff.time.same.pathogen$studyid %in% CKD.only$studyid)
sum(diff.time.diff.pathogen$studyid %in% CKD.only$studyid)
sum(diff.pattern$studyid %in% CKD.only$studyid)

sum(same.time.diff.pathogen$studyid %in% DIA.only$studyid)
sum(diff.time.same.pathogen$studyid %in% DIA.only$studyid)
sum(diff.time.diff.pathogen$studyid %in% DIA.only$studyid)
sum(diff.pattern$studyid %in% DIA.only$studyid)

sum(same.time.diff.pathogen$studyid %in% AKI.CKD$studyid)
sum(diff.time.same.pathogen$studyid %in% AKI.CKD$studyid)
sum(diff.time.diff.pathogen$studyid %in% AKI.CKD$studyid)
sum(diff.pattern$studyid %in% AKI.CKD$studyid)


sum(same.time.diff.pathogen$studyid %in% AKI.DIA$studyid)
sum(diff.time.same.pathogen$studyid %in% AKI.DIA$studyid)
sum(diff.time.diff.pathogen$studyid %in% AKI.DIA$studyid)
sum(diff.pattern$studyid %in% AKI.DIA$studyid)

sum(same.time.diff.pathogen$studyid %in% CKD.DIA$studyid)
sum(diff.time.same.pathogen$studyid %in% CKD.DIA$studyid)
sum(diff.time.diff.pathogen$studyid %in% CKD.DIA$studyid)
sum(diff.pattern$studyid %in% CKD.DIA$studyid)

sum(same.time.diff.pathogen$studyid %in% AKI.CKD.DIA$studyid)
sum(diff.time.same.pathogen$studyid %in% AKI.CKD.DIA$studyid)
sum(diff.time.diff.pathogen$studyid %in% AKI.CKD.DIA$studyid)
sum(diff.pattern$studyid %in% AKI.CKD.DIA$studyid)

sum(same.time.diff.pathogen$studyid %in% AKI.ESKD.KT$studyid)
sum(diff.time.same.pathogen$studyid %in% AKI.ESKD.KT$studyid)
sum(diff.time.diff.pathogen$studyid %in% AKI.ESKD.KT$studyid)
sum(diff.pattern$studyid %in% AKI.CKD.DIA$studyid)


sum(same.time.diff.pathogen$studyid %in% CKD.ESKD.DIA$studyid)
sum(diff.time.same.pathogen$studyid %in% CKD.ESKD.DIA$studyid)
sum(diff.time.diff.pathogen$studyid %in% CKD.ESKD.DIA$studyid)
sum(diff.pattern$studyid %in% CKD.ESKD.DIA$studyid)


sum(same.time.diff.pathogen$studyid %in% AKI.CKD.ESKD.DIA$studyid)
sum(diff.time.same.pathogen$studyid %in% AKI.CKD.ESKD.DIA$studyid)
sum(diff.time.diff.pathogen$studyid %in% AKI.CKD.ESKD.DIA$studyid)
sum(diff.pattern$studyid %in% AKI.CKD.ESKD.DIA$studyid)


sum(same.time.diff.pathogen$studyid %in% CKD.ESKD.DIA.KT$studyid)
sum(diff.time.same.pathogen$studyid %in% CKD.ESKD.DIA.KT$studyid)
sum(diff.time.diff.pathogen$studyid %in% CKD.ESKD.DIA.KT$studyid)
sum(diff.pattern$studyid %in% CKD.ESKD.DIA.KT$studyid)



sum(same.time.diff.pathogen$studyid %in% AKI.CKD.ESKD.DIA.KT$studyid)
sum(diff.time.same.pathogen$studyid %in% AKI.CKD.ESKD.DIA.KT$studyid)
sum(diff.time.diff.pathogen$studyid %in% AKI.CKD.ESKD.DIA.KT$studyid)
sum(diff.pattern$studyid %in% AKI.CKD.ESKD.DIA.KT$studyid)


est.FBI <- unique(same.time.diff.pathogen$FBI1)
num.type.FBI.same.time.diff.pathogen <- numeric(length(est.FBI))
for(i in 1:length(est.FBI)){
  num.type.FBI.same.time.diff.pathogen[i] <- sum(same.time.diff.pathogen$FBI1 == est.FBI[i], na.rm = TRUE) + sum(same.time.diff.pathogen$FBI2 == est.FBI[i], na.rm = TRUE) + sum(same.time.diff.pathogen$FBI3 == est.FBI[i], na.rm = TRUE) + sum(same.time.diff.pathogen$FBI4 == est.FBI[i], na.rm = TRUE) + sum(same.time.diff.pathogen$FBI5 == est.FBI[i], na.rm = TRUE) 
}
num.type.FBI.same.time.diff.pathogen
est.FBI


num.type.FBI.diff.time.diff.pathogen <- numeric(length(est.FBI))
for(i in 1:length(est.FBI)){
  num.type.FBI.diff.time.diff.pathogen[i] <- sum(diff.time.diff.pathogen$FBI1 == est.FBI[i], na.rm = TRUE) + sum(diff.time.diff.pathogen$FBI2 == est.FBI[i], na.rm = TRUE) + sum(diff.time.diff.pathogen$FBI3 == est.FBI[i], na.rm = TRUE) + sum(diff.time.diff.pathogen$FBI4 == est.FBI[i], na.rm = TRUE) + sum(diff.time.diff.pathogen$FBI5 == est.FBI[i], na.rm = TRUE) 
}
num.type.FBI.diff.time.diff.pathogen

num.type.FBI.diff.time.same.pathogen <- numeric(length(est.FBI))
for(i in 1:length(est.FBI)){
  num.type.FBI.diff.time.same.pathogen[i] <- sum(diff.time.same.pathogen$FBI1 == est.FBI[i], na.rm = TRUE) + sum(diff.time.same.pathogen$FBI2 == est.FBI[i], na.rm = TRUE) + sum(diff.time.same.pathogen$FBI3 == est.FBI[i], na.rm = TRUE) + sum(diff.time.same.pathogen$FBI4 == est.FBI[i], na.rm = TRUE) + sum(diff.time.same.pathogen$FBI5 == est.FBI[i], na.rm = TRUE) 
}
num.type.FBI.diff.time.same.pathogen


# table(more.than.one.FBI.pano$SURV_CONDITION[more.than.one.FBI.pano$studyid %in% same.time.diff.pathogen$studyid])
# 
# table(more.than.one.FBI.pano$SURV_CONDITION[more.than.one.FBI.pano$studyid %in% diff.time.diff.pathogen$studyid])
# 
# table(more.than.one.FBI.pano$SURV_CONDITION[more.than.one.FBI.pano$studyid %in% diff.time.same.pathogen$studyid])

sum(diff.time.same.pathogen$FBI1 == "Campylobacter Infection")
sum(diff.time.same.pathogen$FBI1 == "Salmonella Infection")
sum(diff.time.same.pathogen$FBI1 == "Shigella Infection")
sum(diff.time.same.pathogen$FBI1 == "Yersinia infection")


