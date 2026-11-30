
### UPDATED - Jan 2023 with kidney timeline with new definitions of CKD and dialysis
### New CKD definition: >= 1 hospitalization with code N18.1, N18.2, N18.3, N18.4, or N18.9 or >= 1 physician visit with code 585.1, 585.2, 585.3, 585.4, OR 585.9
### Describe kidney outcomes over the wash-in and study periods for people with one of 8 established FBI
### I.e how many people with no kidney outcomes, with just AKI, AKI & CKD, etc...
### Author: Bryn Crandles
### R version: 4.0.5
### Date: Oct 25 2022

rm(list = ls())
setwd("R:/bcrandles-15-180/Revised-CKD-Analysis/")

### Read in kidney timeline from "Make_Kidney_Timeline_Data_Set_Jan_2023.R"

kidney.timeline <- read.csv("Data/kidney_timeline_new_definitions_jan_2023.csv")[ , -1]



### Which people have at least one of the kidney outcomes?
kidney.outcomes.ind <- apply(t(apply(kidney.timeline[ , 2:15], 1, function(x){grepl("AKI|CKD|HUS|DIA|KT|ESKD", x)})), 1, any)
#kidney.outcomes.ind <- apply(apply(kidney.timeline[, 2:15], 2, function(x){grepl("AKI|CKD|HUS|DIA|KT|ESKD", x)}), 1, any)
sum(kidney.outcomes.ind)
sum(!kidney.outcomes.ind)
pano.with.kidney.outcomes <- kidney.timeline[which(kidney.outcomes.ind), ]
pano.no.kidney.outcomes <- kidney.timeline[-which(kidney.outcomes.ind), ]

### Test
any(apply(apply(pano.no.kidney.outcomes, 2, function(x){grepl("DIA", x)}),1, any))
any(apply(apply(pano.no.kidney.outcomes, 2, function(x){grepl("AKI", x)}),1, any))
any(apply(apply(pano.no.kidney.outcomes, 2, function(x){grepl("HUS", x)}),1, any))
any(apply(apply(pano.no.kidney.outcomes, 2, function(x){grepl("CKD", x)}),1, any))
any(apply(apply(pano.no.kidney.outcomes, 2, function(x){grepl("KT", x)}),1, any))
any(apply(apply(pano.no.kidney.outcomes, 2, function(x){grepl("ESKD", x)}),1, any))

any(apply(apply(pano.with.kidney.outcomes, 2, function(x){grepl("DIA", x)}),1, any))
any(apply(apply(pano.with.kidney.outcomes, 2, function(x){grepl("AKI", x)}),1, any))
any(apply(apply(pano.with.kidney.outcomes, 2, function(x){grepl("HUS", x)}),1, any))
any(apply(apply(pano.with.kidney.outcomes, 2, function(x){grepl("CKD", x)}),1, any))
any(apply(apply(pano.with.kidney.outcomes, 2, function(x){grepl("KT", x)}),1, any))
any(apply(apply(pano.with.kidney.outcomes, 2, function(x){grepl("ESKD", x)}),1, any))

### number of people with CKD across wash-in or study period
CKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x))})), ]
DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("DIA", x))})), ]


AKI.only <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.only <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
CKD.only <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
ESKD.only <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
DIA.only <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
KT.only <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

AKI.HUS <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.CKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.ESKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

HUS.CKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.ESKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


CKD.ESKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
CKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
CKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

ESKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
ESKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

DIA.KT <-  pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

AKI.HUS.CKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.ESKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.CKD.ESKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.CKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.CKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.ESKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.ESKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


HUS.CKD.ESKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.CKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.CKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.ESKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.ESKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


CKD.ESKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
CKD.ESKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
CKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
ESKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

AKI.HUS.CKD.ESKD <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.CKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.CKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.HUS.ESKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.ESKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.HUS.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.CKD.ESKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.CKD.ESKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.CKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.ESKD.DIA.KT  <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


HUS.CKD.ESKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
HUS.CKD.ESKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.CKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.ESKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]


CKD.ESKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]



AKI.HUS.CKD.ESKD.DIA <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & !any(grepl("KT", x))})), ]
AKI.HUS.CKD.ESKD.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & !any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.HUS.CKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & !any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.HUS.ESKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){!any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
AKI.CKD.ESKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & !any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]
HUS.CKD.ESKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & !any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

AKI.HUS.CKD.ESKD.DIA.KT <- pano.with.kidney.outcomes[which(apply(pano.with.kidney.outcomes[ , 2:15], 1, function(x){any(grepl("CKD", x)) & any(grepl("AKI", x)) & any(grepl("HUS", x)) & any(grepl("ESKD", x)) & any(grepl("DIA", x)) & any(grepl("KT", x))})), ]

pano.with.HUS.timeline <- rbind(HUS.only, AKI.HUS, HUS.CKD, HUS.ESKD, HUS.DIA, HUS.KT, AKI.HUS.CKD, AKI.HUS.ESKD, AKI.HUS.DIA, AKI.HUS.KT, HUS.CKD.ESKD, 
                                HUS.CKD.DIA, HUS.CKD.KT,HUS.ESKD.DIA, HUS.ESKD.KT, HUS.DIA.KT, AKI.HUS.CKD.ESKD, AKI.HUS.CKD.DIA, AKI.HUS.CKD.KT, 
                                AKI.HUS.ESKD.DIA, AKI.HUS.ESKD.KT, AKI.HUS.DIA.KT, HUS.CKD.ESKD.DIA, HUS.CKD.ESKD.KT, HUS.CKD.DIA.KT, HUS.ESKD.DIA.KT, 
                                AKI.HUS.CKD.ESKD.DIA, AKI.HUS.CKD.ESKD.KT, AKI.HUS.CKD.DIA.KT, AKI.HUS.ESKD.DIA.KT, HUS.CKD.ESKD.DIA.KT, AKI.HUS.CKD.ESKD.DIA.KT)
pano.with.HUS.timeline <- pano.with.HUS.timeline[order(pano.with.HUS.timeline$studyid), ]
write.csv(pano.with.HUS.timeline, "Data//pano_with_HUS_kidney_timeline_jan_2023.csv")

#nrow(AKI.only) + nrow(HUS.only) + nrow(CKD.only) + nrow(ESKD.only) + nrow(DIA.only) + nrow(KT.only) + nrow(AKI.HUS) + nrow(AKI.CKD) + nrow(AKI.ESKD) + nrow(AKI.DIA) + nrow(AKI.KT) +
# nrow(HUS.CKD) + nrow(HUS.ESKD) + nrow(HUS.DIA) + nrow(HUS.KT) + nrow(CKD.ESKD) + nrow(CKD.DIA) + nrow(CKD.KT) + nrow(ESKD.DIA) + nrow(ESKD.KT) + nrow(DIA.KT) + nrow(AKI.HUS.CKD)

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

write.csv(df, "Data//Kidney_Outcomes_for_8_Est_FBI_Across_Study_Period_Jan_2023.csv")
