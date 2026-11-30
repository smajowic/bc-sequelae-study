/* This SAS code is used to read the DAD data we recieved from Popdata.   
Author: Mahmood Gohari
Importance: High  */

libname dad_coh1 "R:\mgohari-15-180\Data_trans\hospital\cohort1";
libname dad_coh3 "R:\mgohari-15-180\Data_trans\hospital\cohort3";
libname pan "U:\DATA_trans\Panorama";
/* #####################################################
            DISCHARGE HOSPITAL DATA
#########################################################*/
     /*    COHORT 1 1  1 1 1   */ 
/*   #################
          HOSPITAL G FILES */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2002-03.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG23 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.G.txt" ;
data dad_coh1.hosg23;
infile hosg23 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;
/*   ##############################################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2003-04.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG34 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.G.txt" ;
data dad_coh1.hosg34;
infile hosg34 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;

/* ################################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2004-05.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG45 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.G.txt" ;
data dad_coh1.hosg45;
infile hosg45 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;

/*  ################################# */ 

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2005-06.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG56 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.G.txt" ;
data dad_coh1.hosg56;
infile hosg56 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;
/*  ###############################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2006-07.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG67 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.G.txt" ;
data dad_coh1.hosg67;
infile hosg67 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;
/*  ################################# 

    H FILES 
*/

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2007-08.H.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.H.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSH78 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.H.txt" ;
data dad_coh1.hosh78;
infile hosh78 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;

/*  #########################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2008-09.H.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.H.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSH89 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.H.txt" ;
data dad_coh1.hosh89;
infile hosh89 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/*  ###########################  */

  /*   N FILES   */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2009-10.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN910 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.N.txt" ;
data dad_coh1.hosN910;
infile hosN910 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/*    ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2010-11.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1011 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.N.txt" ;
data dad_coh1.hosN1011;
infile hosN1011 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;

/*    #############################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2011-12.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1112 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.N.txt" ;
data dad_coh1.hosN1112;
infile hosN1112 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/* ########################## */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2012-13.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1213 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.N.txt" ;
data dad_coh1.hosN1213;
infile hosN1213 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/*  #####################     */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2013-14.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2013-14.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1314 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2013-14.N.txt" ;
data dad_coh1.hosN1314;
infile hosN1314 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/*   #################################################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2014-15.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1415 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.N.txt" ;
data dad_coh1.hosn1415;
infile hosn1415 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/* *****************************************/ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\HOSPITAL2015-16.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2015-16.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1516 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2015-16.N.txt" ;
data dad_coh1.hosN1516;
infile hosN1516 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;

/*   ############################  */

/*  #####################  */ 

/*   cmg files   */ 
*libname dad_coh1 "R:\mgohari-15-180\Data_trans\hospital\cohort1\";
*libname dad "R:\mgohari-15-180\Data_trans\hospital\";
/*       hospital2002-03.cmg2002                           */ 
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2002-03.cmg2002.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.cmg2002.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg23_2 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.cmg2002.txt" ;
data dad_coh1.cmg23_2;
infile cmg23_2 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102 
; 
run;
/*       hospital2002-03.cmg2005                           */ 
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2002-03.cmg2005.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.cmg2005.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg23_5 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.cmg2005.txt" ;
data dad_coh1.cmg23_5;
infile cmg23_5 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*       hospital2002-03.cmg2007                           */ 
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2002-03.cmg2007.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.cmg2007.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg23_7 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.cmg2007.txt" ;
data dad_coh1.cmg23_7;
infile cmg23_7 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*       hospital2002-03.cmg2008                           */ 
 filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2002-03.cmg2008.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.cmg2008.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg23_8 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2002-03.cmg2008.txt" ;
data dad_coh1.cmg23_8;
infile cmg23_8 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*   ###################################################*/
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2003-04.cmg2003.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.cmg2003.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg34_3 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.cmg2003.txt" ;
data dad_coh1.cmg34_3;
infile cmg34_3 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*       hospital2003-04.cmg2005                           */ 
    filename fromzip ZIp "R:\DATA\2019-10-02-cohort1\hospital\hospital2003-04.cmg2005.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.cmg2005.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg34_5 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.cmg2005.txt" ;
data dad_coh1.cmg34_5;
infile cmg34_5 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*       hospital2003-04.cmg2007                           */ 
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2003-04.cmg2007.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.cmg2007.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg34_7 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.cmg2007.txt" ;
data dad_coh1.cmg34_7;
infile cmg34_7 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*       hospital2003-04.cmg2008                           */ 
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2003-04.cmg2008.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.cmg2008.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg34_8 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2003-04.cmg2008.txt" ;
data dad_coh1.cmg34_8;
infile cmg34_8 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*  ###############################################  */
/*       hospital2004-05.cmg2004                           */ 
 filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2004-05.cmg2004.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2004.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg45_4 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2004.txt" ;
data dad_coh1.cmg45_4;
infile cmg45_4 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ############################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2004-05.cmg2005.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2005.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg45_5 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2005.txt" ;
data dad_coh1.cmg45_5;
infile cmg45_5 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;

/* ############################# */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2004-05.cmg2007.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2007.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg45_7 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2007.txt" ;
data dad_coh1.cmg45_7;
infile cmg45_7 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*############################ */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2004-05.cmg2008.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2008.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg45_8 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2008.txt" ;
data dad_coh1.cmg45_8;
infile cmg45_8 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*  ################################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2004-05.cmg2009.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2009.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg45_9 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2004-05.cmg2009.txt" ;
data dad_coh1.cmg45_9;
infile cmg45_9 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*  #############################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2005-06.cmg2005.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2005.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg56_5 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2005.txt" ;
data dad_coh1.cmg56_5;
infile cmg56_5 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*  ##################################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2005-06.cmg2006.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2006.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg56_6 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2006.txt" ;
data dad_coh1.cmg56_6;
infile cmg56_6 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*              */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2005-06.cmg2007.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2007.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg56_7 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2007.txt" ;
data dad_coh1.cmg56_7;
infile cmg56_7 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ############# */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2005-06.cmg2008.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2008.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg56_8 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2008.txt" ;
data dad_coh1.cmg56_8;
infile cmg56_8 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ###########  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2005-06.cmg2009.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2009.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg56_9 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2009.txt" ;
data dad_coh1.cmg56_9;
infile cmg56_9 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ############# */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2005-06.cmg2010.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2010.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg56_10 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2005-06.cmg2010.txt" ;
data dad_coh1.cmg56_10;
infile cmg56_10 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ########### */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2006-07.cmg2006.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2006.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg67_6 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2006.txt" ;
data dad_coh1.cmg67_6;
infile cmg67_6 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*  #######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2006-07.cmg2007.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2007.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg67_7 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2007.txt" ;
data dad_coh1.cmg67_7;
infile cmg67_7 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/*  *********************** */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2006-07.cmg2008.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2008.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg67_8 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2008.txt" ;
data dad_coh1.cmg67_8;
infile cmg67_8 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ##########  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2006-07.cmg2009.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2009.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg67_9 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2009.txt" ;
data dad_coh1.cmg67_9;
infile cmg67_9 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ####################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2006-07.cmg2010.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2010.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg67_10 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2010.txt" ;
data dad_coh1.cmg67_10;
infile cmg67_10 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ########### */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2006-07.cmg2011.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2011.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg67_11 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2011.txt" ;
data dad_coh1.cmg67_11;
infile cmg67_11 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2006-07.cmg2011-BAD.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2011_bad.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg6711b "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2006-07.cmg2011_bad.txt" ;
data dad_coh1.cmg6711b;
infile cmg6711b missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
/* ########### */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2007-08.cmg2007.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2007.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg78_7 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2007.txt" ;
data dad_coh1.cmg78_7;
infile cmg78_7 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2007-08.cmg2008.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2008.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg78_8 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2008.txt" ;
data dad_coh1.cmg78_8;
infile cmg78_8 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2007-08.cmg2009.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2009.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg78_9 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2009.txt" ;
data dad_coh1.cmg78_9;
infile cmg78_9 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2007-08.cmg2010.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2010.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg78_10 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2010.txt" ;
data dad_coh1.cmg78_10;
infile cmg78_10 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2007-08.cmg2011.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2011.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg78_11 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2011.txt" ;
data dad_coh1.cmg78_11;
infile cmg78_11 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2007-08.cmg2011-BAD.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2011_bad.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg7811b "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2011_bad.txt" ;
data dad_coh1.cmg7811b;
infile cmg7811b missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ####################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2007-08.cmg2012.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2012.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg78_12 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2012.txt" ;
data dad_coh1.cmg78_12;
infile cmg78_12 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
/* ####################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2007-08.cmg2012.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2012.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg78_12 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2007-08.cmg2012.txt" ;
data dad_coh1.cmg78_12;
infile cmg78_12 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
/* ####################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2008-09.cmg2008.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2008.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg89_8 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2008.txt" ;
data dad_coh1.cmg89_8;
infile cmg89_8 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2008-09.cmg2009.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2009.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg89_9 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2009.txt" ;
data dad_coh1.cmg89_9;
infile cmg89_9 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2008-09.cmg2010.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2010.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg89_10 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2010.txt" ;
data dad_coh1.cmg89_10;
infile cmg89_10 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2008-09.cmg2011.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2011.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg89_11 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2011.txt" ;
data dad_coh1.cmg89_11;
infile cmg89_11 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2008-09.cmg2011-BAD.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2011_bad.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg8911b "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2011_bad.txt" ;
data dad_coh1.cmg8911b;
infile cmg8911b missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ####################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2008-09.cmg2012.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2012.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg89_12 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2012.txt" ;
data dad_coh1.cmg89_12;
infile cmg89_12 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2008-09.cmg2013.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2013.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg89_13 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2008-09.cmg2013.txt" ;
data dad_coh1.cmg89_13;
infile cmg89_13 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2009-10.cmg2009.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2009.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg910_9 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2009.txt" ;
data dad_coh1.cmg910_9;
infile cmg910_9 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2009-10.cmg2010.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2010.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg91010 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2010.txt" ;
data dad_coh1.cmg91010;
infile cmg91010 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2009-10.cmg2011.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2011.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg91011 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2011.txt" ;
data dad_coh1.cmg91011;
infile cmg91011 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2009-10.cmg2011-BAD.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2011_bad.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm91011b "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2011_bad.txt" ;
data dad_coh1.cm91011b;
infile cm91011b missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ####################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2009-10.cmg2012.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2012.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg91012 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2012.txt" ;
data dad_coh1.cmg91012;
infile cmg91012 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2009-10.cmg2013.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2013.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg91013 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2013.txt" ;
data dad_coh1.cmg91013;
infile cmg91013 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2009-10.cmg2014.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2014.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cmg91014 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2009-10.cmg2014.txt" ;
data dad_coh1.cmg91014;
infile cmg91014 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2010-11.cmg2010.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2010.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm101110 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2010.txt" ;
data dad_coh1.cm101110;
infile cm101110 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2010-11.cmg2011.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2011.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm101111 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2011.txt" ;
data dad_coh1.cm101111;
infile cm101111 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2010-11.cmg2011-BAD.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2011_bad.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm10111 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2011_bad.txt" ;
data dad_coh1.cm101111b;
infile cm10111 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2010-11.cmg2012.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2012.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm101112 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2012.txt" ;
data dad_coh1.cm101112;
infile cm101112 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2010-11.cmg2013.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2013.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm101113 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2013.txt" ;
data dad_coh1.cm101113;
infile cm101113 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31 -cohort1\hospital\hospital2010-11.cmg2014.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2014.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm101114 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2014.txt" ;
data dad_coh1.cm101114;
infile cm101114 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2010-11.cmg2015.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2015.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm101115 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2010-11.cmg2015.txt" ;
data dad_coh1.cm101115;
infile cm101115 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2011-12.cmg2011.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2011.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm111211 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2011.txt" ;
data dad_coh1.cm111211;
infile cm111211 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2011-12.cmg2012.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2012.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm111212 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2012.txt" ;
data dad_coh1.cm111212;
infile cm111212 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2011-12.cmg2013.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2013.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm111213 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2013.txt" ;
data dad_coh1.cm111213;
infile cm111213 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2011-12.cmg2014.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2014.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm111214 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2014.txt" ;
data dad_coh1.cm111214;
infile cm111214 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2011-12.cmg2015.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2015.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm111215 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2015.txt" ;
data dad_coh1.cm111215;
infile cm111215 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2011-12.cmg2016.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2016.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm111216 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2011-12.cmg2016.txt" ;
data dad_coh1.cm111216;
infile cm111216 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  
2012 -2013 
*/
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2012-13.cmg2013.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2013.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm121313 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2013.txt" ;
data dad_coh1.cm121313;
infile cm121313 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2012-13.cmg2014.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2014.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm121314 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2014.txt" ;
data dad_coh1.cm121314;
infile cm121314 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2012-13.cmg2015.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2015.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm121315 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2015.txt" ;
data dad_coh1.cm121315;
infile cm121315 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2012-13.cmg2016.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2016.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm121316 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2016.txt" ;
data dad_coh1.cm121316;
infile cm121316 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2012-13.cmg2017.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2017.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm121317 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2012-13.cmg2017.txt" ;
data dad_coh1.cm121317;
infile cm121317 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  
      2014-2015  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2014-15.cmg2015.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.cmg2015.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm141515 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.cmg2015.txt" ;
data dad_coh1.cm141515;
infile cm141515 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2014-15.cmg2016.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.cmg2016.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm141516 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.cmg2016.txt" ;
data dad_coh1.cm141516;
infile cm141516 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2014-15.cmg2017.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.cmg2017.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm141517 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.cmg2017.txt" ;
data dad_coh1.cm141517;
infile cm141517 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2014-15.cmg2018.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.cmg2018.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm141518 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2014-15.cmg2018.txt" ;
data dad_coh1.cm141518;
infile cm141518 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  
2015-2016  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2015-16.cmg2016.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2015-16.cmg2016.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm151616 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2015-16.cmg2016.txt" ;
data dad_coh1.cm151616;
infile cm151616 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2015-16.cmg2017.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2015-16.cmg2017.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm151617 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2015-16.cmg2017.txt" ;
data dad_coh1.cm151617;
infile cm151617 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2015-16.cmg2018.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2015-16.cmg2018.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm151618 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2015-16.cmg2018.txt" ;
data dad_coh1.cm151618;
infile cm151618 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
/*  2016-2017   **/

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2016-17.cmg2017.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2016-17.cmg2017.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm161717 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2016-17.cmg2017.txt" ;
data dad_coh1.cm161717;
infile cm161717 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\hospital\hospital2016-17.cmg2018.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2016-17.cmg2018.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename cm161718 "R:\mgohari-15-180\Data_trans\hospital\cohort1\hospital2016-17.cmg2018.txt" ;
data dad_coh1.cm161718;
infile cm161718 missover;
input RECRDNUM 1-15 
      GRPR_MTHD $16-23
	  CMGP_MCC $24-25
	  CMGP_CMG  $26-28
	  CMGP_MCC_PRTN $29-30
	  CMGP_COMRBY_LVL $31-32
      CMGP_RI_LVL $33-34
      CMGP_FI_TOT_COMRBY_FCTR 35-41
      CMGP_RIW 42-49
      CMGP_EXPCT_STAY_DAYS 50-55
      CMGP_RIW_ATPCL $56-57
      DPGP_DPG $58-61
      DPGP_RIW 62-67
      CACS_MAC $68-69
      CACS_RIW 70-75
      VER_YEAR 76-79
      VER_NUM $80-81
      SEQNO 82-91
      STUDYID $92-101
      Linefeed $102
; 
run;
/* ######################  */

 


*  #######################################################

    READIG HOSPITAL DATA FOR COHORT 3 */


/*   #################
          HOSPITAL G FILES */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2002-03.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2002-03.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG23 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2002-03.G.txt" ;
data dad_coh3.hosg23;
infile hosg23 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2003-04.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2003-04.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG34 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2003-04.G.txt" ;
data dad_coh3.hosg34;
infile hosg34 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;

/* ################################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2004-05.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2004-05.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG45 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2004-05.G.txt" ;
data dad_coh3.hosg45;
infile hosg45 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;

/*  ################################# */ 

filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2005-06.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2005-06.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG56 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2005-06.G.txt" ;
data dad_coh3.hosg56;
infile hosg56 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;
/*  ###############################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2006-07.G.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2006-07.G.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSG67 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2006-07.G.txt" ;
data dad_coh3.hosg67;
infile hosg67 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAG1  $17-22
	  DIAG2 $23-28
	  DIAG3 $29-34
      DIAG4 $35-40
      DIAG5 $41-46
      DIAG6 $47-52
      DIAG7 $53-58
      DIAG8 $59-64
      DIAG9 $65-70
      DIAG10 $71-76
      DIAG11 $77-82
      DIAG12 $83-88
      DIAG13 $89-94
      DIAG14 $95-100
      DIAG15 $101-106
      DIAG16 $107-112
      DIAG17 $113-118
	  DIAG18  $119-124 
	  DIAG19 $125-130
      DIAG20 $131-136
      DIAG21 $137-142
      DIAG22 $143-148
      DIAG23 $149-154
      DIAG24 $155-160
      DIAG25 $161-166
	  DIAGX1 $167-173
	  DIAGX2 $174-180
	  DIAGX3 $181-187
	  DIAGX4 $188-194
	  DIAGX5 $195-201
	  DIAGX6 $202-208
	  DIAGX7 $209-215
	  DIAGX8 $216-222
	  DIAGX9 $223-229
	  DIAGX10 $230-236
	  DIAGX11 $237-243
	  DIAGX12 $244-250
	  DIAGX13 $251-257
	  DIAGX14 $258-264
	  DIAGX15 $265-271
	  DIAGX16 $272-278
	  DIAGX17 $279-285
	  DIAGX18 $286-292
	  DIAGX19 $293-299
	  DIAGX20 $300-306
	  DIAGX21 $307-313
	  DIAGX22 $314-320
	  DIAGX23 $321-327
	  DIAGX24 $328-334
	  DIAGX25 $335-341
	  DTYPX1  $342
	  DTYPX2 $343
	  DTYPX3 $344
	  DTYPX4 $345
	  DTYPX5 $346
	  DTYPX6 $347
	  DTYPX7 $348
	  DTYPX8 $349
	  DTYPX9 $350
	  DTYPX10 $351
	  DTYPX11 $352
	  DTYPX12 $353
	  DTYPX13 $354
	  DTYPX14 $355
	  DTYPX15 $356
	  DTYPX16 $357
	  DTYPX17 $358
	  DTYPX18 $359
	  DTYPX19 $360
	  DTYPX20 $361
	  DTYPX21 $362
	  DTYPX22 $363
	  DTYPX23 $364
	  DTYPX24 $365
	  DTYPX25 $366
	  GESTAGE 367-368
	  HCNPROV $369-370
	  ICUDAYS 371-375
	  LEVEL $376-376
	  MEDDAYS 377-381
	  NEONDAYS 382-386
	  NICUL2DAYS 387-391
	  NICUL3DAYS 392-396
	  PATSERV 397-398
	  PEDIDAYS 399-403
	  PREADMIT $404-409
	  RECRDNUM 410-424
	  rfp $425-426
	  @ 427 SEPDATE yymmdd10.
	  SEPDISP 437-438
	  TDAYS 439-443
	  VER_YEAR 444-447
	  VER_NUM $448-449
	  SEQNO 450-459
	  STUDYID $460-469
	  Linefeed $470
; 
format addate sepdate yymmdd10.;
run;
/*  ################################# 

    H FILES 
*/

filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2007-08.H.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2007-08.H.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSH78 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2007-08.H.txt" ;
data dad_coh3.hosh78;
infile hosh78 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;

/*  #########################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2008-09.H.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2008-09.H.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSH89 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2008-09.H.txt" ;
data dad_coh3.hosh89;
infile hosh89 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/*  ###########################  */

  /*   N FILES   */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2009-10.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2009-10.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN910 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2009-10.N.txt" ;
data dad_coh3.hosN910;
infile hosN910 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/*    ######################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2010-11.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2010-11.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1011 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2010-11.N.txt" ;
data dad_coh3.hosN1011;
infile hosN1011 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;

/*    #############################  */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2011-12.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2011-12.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1112 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2011-12.N.txt" ;
data dad_coh3.hosN1112;
infile hosN1112 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/* ########################## */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2012-13.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2012-13.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1213 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2012-13.N.txt" ;
data dad_coh3.hosN1213;
infile hosN1213 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/*  #####################     */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2013-14.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2013-14.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1314 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2013-14.N.txt" ;
data dad_coh3.hosN1314;
infile hosN1314 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/*   #################################################  */ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2014-15.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2014-15.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1415 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2014-15.N.txt" ;
data dad_coh3.hosn1415;
infile hosn1415 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;
/* *****************************************/ 
filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\hospital\HOSPITAL2015-16.N.DAT.GZ" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2015-16.N.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    	run;
filename HOSN1516 "R:\mgohari-15-180\Data_trans\hospital\cohort3\hospital2015-16.N.txt" ;
data dad_coh3.hosN1516;
infile hosN1516 missover;
input @ 1 ADDATE yymmdd10. 
      ADMIT $11
	  BIRHTWT 12-16
	  DIAGX1  $17-23
	  DIAGX2 $24-30
	  DIAGX3 $31-37
      DIAGX4 $38-44
      DIAGX5 $45-51
      DIAGX6 $52-58
      DIAGX7 $59-65
      DIAGX8 $66-72
      DIAGX9 $73-79
      DIAGX10 $80-86
      DIAGX11 $87-93
      DIAGX12 $94-100
      DIAGX13 $101-107
      DIAGX14 $108-114
      DIAGX15 $115-121
      DIAGX16 $122-128
      DIAGX17 $129-135
	  DIAGX18  $136-142 
	  DIAGX19 $143-149
      DIAGX20 $150-156
      DIAGX21 $157-163
      DIAGX22 $164-170
      DIAGX23 $171-177
      DIAGX24 $178-184
      DIAGX25 $185-191
	  DTYPX1  $192
	  DTYPX2 $193
	  DTYPX3 $194
	  DTYPX4 $195
	  DTYPX5 $196
	  DTYPX6 $197
	  DTYPX7 $198
	  DTYPX8 $199
	  DTYPX9 $200
	  DTYPX10 $201
	  DTYPX11 $202
	  DTYPX12 $203
	  DTYPX13 $204
	  DTYPX14 $205
	  DTYPX15 $206
	  DTYPX16 $207
	  DTYPX17 $208
	  DTYPX18 $209
	  DTYPX19 $210
	  DTYPX20 $211
	  DTYPX21 $212
	  DTYPX22 $213
	  DTYPX23 $214
	  DTYPX24 $215
	  DTYPX25 $216
	  GESTAD  217-218
	  HCNPROV $219-220
	  ICUDAYS 221-225
	  LEVEL $226
	  MEDDAYS 227-231
	  NEONDAYS 232-236
	  NICUL2DAYS 237-241
	  NICUL3DAYS 242-246
	  PATSERV 247-248
	  PEDIDAYS 249-253
	  RECRDNUM 254-268
	  rfp $269-270
	  @ 271 SEPDATE yymmdd10.
	  SEPDISP 281-282
	  TDAYS 283-287
	  VER_YEAR 288-291
	  VER_NUM $292-293
	  SEQNO 294-303
	  STUDYID $304-313
	  Linefeed $314
; 
format addate sepdate yymmdd10.;
run;

/*  ####################################################
    END OF READING COHORT 3 DATA 
*/


/*       CREATING THE HOSPITAL DATA for COHORT1 BY MERGING DIFFERENT DATA SETS */ 

data dad_coh1.hospital_temp_G;
set dad_coh1.hosg23 dad_coh1.hosg34 dad_coh1.hosg45 dad_coh1.hosg56 dad_coh1.hosg67 ;
run;
data dad_coh1.hospital_temp_HN;
set dad_coh1.hosh78 dad_coh1.hosh89 dad_coh1.hosn910 dad_coh1.hosn1011 dad_coh1.hosn1112 dad_coh1.hosn1213 dad_coh1.hosn1314 dad_coh1.hosn1415 dad_coh1.hosn1516 ;
run;
data dad_coh1.hospital_coh1;
set dad_coh1.hospital_temp_G dad_coh1.hospital_temp_HN;
run;

/*       CREATING THE HOSPITAL DATA for COHORT3 BY MERGING DIFFERENT DATA SETS */ 
data dad_coh3.hospital_temp_G;
set dad_coh3.hosg23 dad_coh3.hosg34 dad_coh3.hosg45 dad_coh3.hosg56 dad_coh3.hosg67 ;
run;
data dad_coh3.hospital_temp_HN;
set dad_coh3.hosh78 dad_coh3.hosh89 dad_coh3.hosn910 dad_coh3.hosn1011 dad_coh3.hosn1112 dad_coh3.hosn1213 dad_coh3.hosn1314 dad_coh3.hosn1415 dad_coh3.hosn1516 ;
run;
data dad_coh3.hospital_coh3;
set dad_coh3.hospital_temp_G dad_coh3.hospital_temp_HN;
run;
