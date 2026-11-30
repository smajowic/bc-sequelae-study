/* This SAS code is used to read the text data for MSP, Pharmanet, and other data we recieved from Popdata.   
Author: Mahmood Gohari
Importance: High  */


/*   ##########################################################
     ##########################################################  */
/*      PharmaNet          */ 
/*  #1  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_01.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma1 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma1;
infile pharma1 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #2  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_02.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma2 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma2;
infile pharma2 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #3  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_03.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma3 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma3;
infile pharma3 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 

/*  #4  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_04.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma4 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma4;
infile pharma4 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #5  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_05.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma5 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma5;
infile pharma5 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #6  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_06.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma6 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma6;
infile pharma6 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #7  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_07.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma7 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma7;
infile pharma7 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #8  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_08.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma8 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma8;
infile pharma8 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #9  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_09.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma9 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma9;
infile pharma9 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #10  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_10.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma10 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma10;
infile pharma10 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  #11  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\clm_rpt_2003_2016_11.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename pharma11 "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.pharma11;
infile pharma11 missover;
      input PC_STUDYID $ 1-10 
      PC_CLNT_GENDER_LABEL $ 11
	  DM_CL_MRG_CLNT_BRTH_MTH 12-19
	  PR_PRAC_PRSCR_PRAC_PROF $ 20-44
	  PC_HLTH_PROD_LABEL $45-54
	  PC_SRV_DATE $ 55-64
      PC_DSPD_QTY 65-74
	  PC_DSPD_DAYS_SPLY 75-84
	  PC_BLD_PROD_COST 85-94 
	  PC_ACPT_PROD_COST 95-104 
	  PC_PD_PROD_COST 105-114
	  PC_BLD_PROF_FEE 115-124
	  PC_ACPT_PROF_FEE 125-134
	  PC_PD_PROF_FEE 135-144
      PC_BLD_SPEC_SRV_FEE 145-154
      PC_PD_SPEC_SRV_FEE 155-164 
	  PC_TOT_CLNT_PD_AMT 165-174 
	  linefeed 175
	  ;
	  run; 
/*  hlt_prod_final  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\HLTH_PROD_FINAL.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename dsp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.hlt_rpt;
infile dsp missover;
      input HP_DIN_PIN $ 1-10 
      H_GEN_DRUG_STRGTH_VAL  11-20
	  HP_UNIT_OF_MSR $ 21-35
	  HP_AHFS_3_CD  36-45
	  linefeed $ 46
	  ;
	  run; 

/*  dsp_rpt  */
    filename fromzip ZIp "R:\DATA\2019-11-14\pharmanet\dsp_rpt_2003_2016.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename dsp "R:\mgohari-15-180\Data_trans\pharmanet\temp_2.txt" ;
data pharma.dsp;
infile dsp missover;
      input de_STUDYID $ 1-10 
      DE_CLNT_GENDER_LABEL $ 11
	  DE_DM_CL_MRG_CLNT_BRTH_MTH 12-21
	  DE_PR_PRAC_PRSCR_PRAC_PROF $ 22-46
	  DE_HLTH_PROD_LABEL $47-56
	  DE_SRV_DATE $ 57-66
      DE_DSPD_QTY 67-76
	  DE_DSPD_DAYS_SPLY 77-86
	  linefeed 87
	  ;
	  run; 
data pharma.Pharma_tot;
set pharma.pharma1 pharma.pharma2 pharma.pharma3 pharma.pharma4 pharma.pharma5 pharma.pharma6 pharma.pharma7 pharma.pharma8 pharma.pharma9 pharma.pharma10 pharma.pharma11;
run; 

	 
/* ###############################################################################
##################################################################################  */
  
proc sql;
create table dc as 
select unique libname, memname,nobs, case when nobs=0 then 'fail:zero records' else 'pass' end as dc_rslt label='data check' length=77
from dictionary.tables where libname in ('REG_COH1' 'REG_COH3' 'MSP_COH1' 'MSP_COH3' 'PAN' ) order by nobs; quit; 


/*   ##########################################################
     ##########################################################  */
/*      DEATH DATABASE

                COHORT 1               */ 

    filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2005.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_5 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_5;
infile death_5 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
 /*       2006     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2006.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_6 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_6;
infile death_6 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
 /*       2007     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2007.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_7 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_7;
infile death_7 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	   /*       2008     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2008.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_8 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_8;
infile death_8 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 

   /*       2009     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2009.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_9 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_9;
infile death_8 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
   /*       2010     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2010.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_10 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_10;
infile death_10 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
 /*       2011     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2011.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_11 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_11;
infile death_11 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	   /*       2012     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2012.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_12 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_12;
infile death_12 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	   /*       2013     */
filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2013.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_13 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_13;
infile death_13 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	   /*       2014     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2014.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_14 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_14;
infile death_14 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	   /*       2015     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2015.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_15 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_15;
infile death_15 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	   /*       2016     */

filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\deaths\deaths2016.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_16 "R:\mgohari-15-180\Data_trans\death\cohort1\temp_2.txt" ;
data death_1.death_16;
infile death_16 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
  

/* #################   
	    DAETH COHORT 3   */
/*       2005     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2005.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_5 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_5;
infile death_5 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
  /*       2006     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2006.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_6 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_6;
infile death_6 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
/*       2007     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2007.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_7 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_7;
infile death_7 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
/*       2008     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2008.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_8 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_8;
infile death_8 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
/*       2009     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2009.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_9 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_9;
infile death_9 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	  /*       2010     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2010.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_10 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_10;
infile death_10 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	    /*       2011     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2011.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_11 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_11;
infile death_11 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	    /*       2012     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2012.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_12 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_12;
infile death_12 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	    /*       2013     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2013.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_13 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_13;
infile death_13 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	    /*       2014     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2014.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_14 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_14;
infile death_14 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 

	    /*       2015     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2015.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_15 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_15;
infile death_15 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
	    /*       2016     */
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\deaths\deaths2016.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename death_16 "R:\mgohari-15-180\Data_trans\death\cohort3\temp_2.txt" ;
data death_3.death_16;
infile death_16 missover;
      input regdt $ 1-8 
      deathdtccyy 9-12
	  deathdtmm 13-14
	  deathdtdd 15-16
	  deathcity $17-66
	  hosp 67-76
	  sex $77
	  age 78-80
	  ageunits 81 
	  manner_cd $82 
	  injury_cd 83-87
	  icd_versn 88-89
	  cause $90-94
	  axis_codes $95-194
      datayr 195-198
      version $199-200 
	  seqno 201-210 
	  studyid $211-220
	  linefeed $221
	  ;
	  run; 
/*  ##############################################################  */
	  /*   */ 
	  data death_1.death_coh1_tot;
	  set death_1.death_5 death_1.death_6 death_1.death_7 death_1.death_8 death_1.death_9 death_1.death_10 death_1.death_11 death_1.death_12 death_1.death_13 death_1.death_14 death_1.death_15 death_1.death_16 ;
	  retain studyid;
	  cohort=1;
	  run; 
	  /*   */ 
	  data death_3.death_coh3_tot;
	  set death_3.death_5 death_3.death_6 death_3.death_7 death_3.death_8 death_3.death_9 death_3.death_10 death_3.death_11 death_3.death_12 death_3.death_13 death_3.death_14 death_3.death_15 death_3.death_16 ;
	  retain studyid;
	  cohort=1;
	  run; 

/* ###################################################################################
             MSP DATABASE   
####################################################################################*/
  /*        COHORT 1               */ 
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2002-03.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2002 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_2.txt" ;
data msp_coh1.msp_2002;
infile msp_2002 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
/*  2003-2004   */   
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2003-04.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_3.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2003 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_3.txt" ;
data msp_coh1.msp_2003;
infile msp_2003 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
/*   **********************  */
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2004-05.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_4.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2004 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_4.txt" ;
data msp_coh1.msp_2004;
infile msp_2004 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /******  2005-6 */
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2005-06.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_5.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2005 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_5.txt" ;
data msp_coh1.msp_2005;
infile msp_2005 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /*       2006-07      */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2006-07.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_6.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2006 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_6.txt" ;
data msp_coh1.msp_2006;
infile msp_2006 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /*  2007-08  */
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2007-08.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_7.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2007 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_7.txt" ;
data msp_coh1.msp_2007;
infile msp_2007 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /* 2008-09  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2008-09.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_8.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2008 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_8.txt" ;
data msp_coh1.msp_2008;
infile msp_2008 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

/* 2009-10  */ 
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2009-10.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_9.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2009 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_9.txt" ;
data msp_coh1.msp_2009;
infile msp_2009 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

/* 2010-11  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2010-11.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_10.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2010 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_10.txt" ;
data msp_coh1.msp_2010;
infile msp_2010 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /* 2011-12  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2011-12.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_11.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2011 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_11.txt" ;
data msp_coh1.msp_2011;
infile msp_2011 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /* 2012-13  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2012-13.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_12.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2012 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_12.txt" ;
data msp_coh1.msp_2012;
infile msp_2012 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /* 20013-14  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2013-14.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_13.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2013 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_13.txt" ;
data msp_coh1.msp_2013;
infile msp_2013 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /* 20014-15  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2014-15.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_14.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2014 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_14.txt" ;
data msp_coh1.msp_2014;
infile msp_2014 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /* 20015-16  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2015-16.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_15.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2015 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_15.txt" ;
data msp_coh1.msp_2015;
infile msp_2015 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /* 20016-17  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort1\msp\msp2016-17.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_16.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2016 "R:\mgohari-15-180\Data_trans\msp\cohort1\temp_16.txt" ;
data msp_coh1.msp_2016;
infile msp_2016 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
/*   MSP FOR COHORT1  */ 
data msp_coh1.msp_coh1_tot;
set msp_coh1.msp_2002 msp_coh1.msp_2003 msp_coh1.msp_2004 msp_coh1.msp_2005 msp_coh1.msp_2006 msp_coh1.msp_2007 msp_coh1.msp_2008 msp_coh1.msp_2009 
    msp_coh1.msp_2010 msp_coh1.msp_2011 msp_coh1.msp_2012 msp_coh1.msp_2013 msp_coh1.msp_2014 msp_coh1.msp_2015 msp_coh1.msp_2016 ;
cohort=1;
run;
proc sql ;
select count (*) from msp_coh1.msp_coh1_tot as sample;
quit; 
proc sort data=msp_coh1.msp_coh1_tot;
by studyid servdate;
run;

	  
/*        COHORT 3               */ 

 filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2002-03.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_2.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2002 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_2.txt" ;
data msp_coh3.msp_2002;
infile msp_2002 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
/*  2003-2004   */   
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2003-04.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_3.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2003 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_3.txt" ;
data msp_coh3.msp_2003;
infile msp_2003 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
/*   **********************  */
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2004-05.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_4.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2004 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_4.txt" ;
data msp_coh3.msp_2004;
infile msp_2004 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /******  2005-6 */
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2005-06.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_5.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2005 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_5.txt" ;
data msp_coh3.msp_2005;
infile msp_2005 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /*       2006-07      */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2006-07.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_6.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2006 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_6.txt" ;
data msp_coh3.msp_2006;
infile msp_2006 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /*  2007-08  */
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2007-08.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_7.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2007 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_7.txt" ;
data msp_coh3.msp_2007;
infile msp_2007 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /* 2008-09  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2008-09.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_8.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2008 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_8.txt" ;
data msp_coh3.msp_2008;
infile msp_2008 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

/* 2009-10  */ 
	filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2009-10.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_9.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2009 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_9.txt" ;
data msp_coh3.msp_2009;
infile msp_2009 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

/* 2010-11  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2010-11.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_10.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2010 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_10.txt" ;
data msp_coh3.msp_2010;
infile msp_2010 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /* 2011-12  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2011-12.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_11.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2011 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_11.txt" ;
data msp_coh3.msp_2011;
infile msp_2011 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /* 2012-13  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2012-13.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_12.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2012 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_12.txt" ;
data msp_coh3.msp_2012;
infile msp_2012 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /* 20013-14  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2013-14.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_13.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2013 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_13.txt" ;
data msp_coh3.msp_2013;
infile msp_2013 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /* 20014-15  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2014-15.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_14.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2014 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_14.txt" ;
data msp_coh3.msp_2014;
infile msp_2014 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 

	  /* 20015-16  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2015-16.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_15.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2015 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_15.txt" ;
data msp_coh3.msp_2015;
infile msp_2015 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /* 20016-17  */ 
	  filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\msp\msp2016-17.C.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_16.txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
   run;

   filename msp_2016 "R:\mgohari-15-180\Data_trans\msp\cohort3\temp_16.txt" ;
data msp_coh3.msp_2016;
infile msp_2016 missover;
      input servdate $ 1-8 
      spec 9-10
	  servunits 11-14
	  feeitem 15-19
	  icd9 $20-24
      icd9_1 $25-29
	  icd9_2 $30-34
	  icd9_3 $35-39
	  icd9_4 $40-44
	  icd_5 $45-49
      datayr 50-53
      version $54-55 
	  seqno 56-65 
	  studyid $66-75
	  linefeed $76
	  ;
	  run; 
	  /*   MSP FOR COHORT3  */ 
data msp_coh3.msp_coh3_tot;
set msp_coh3.msp_2002 msp_coh3.msp_2003 msp_coh3.msp_2004 msp_coh3.msp_2005 msp_coh3.msp_2006 msp_coh3.msp_2007 msp_coh3.msp_2008 msp_coh3.msp_2009 
    msp_coh3.msp_2010 msp_coh3.msp_2011 msp_coh3.msp_2012 msp_coh3.msp_2013 msp_coh3.msp_2014 msp_coh3.msp_2015 msp_coh3.msp_2016 ;
cohort=3;
run;  
proc sql ;
select count (*) from msp_coh3.msp_coh3_tot as sample;
quit; 
/*  MSP TOTAL */ 
data msp_tot;
set msp_coh1.msp_coh1_tot msp_coh3.msp_coh3_tot;
run;

/* ##########################################################
	#########################################################     */

/*   ################################################################
 ******************************************************************************* */

/*                       REGISTRY DATA   */


/*  DEMOGRAPHIC DATA ##########   */
    filename fromzip ZIp "R:\DATA\2019-10-02-cohort1\registry\demographics1986-2019.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\registry\cohort1\DEMOGRAP.txt";
    data _null_;
    infile fromzip;
    file demograph;
    input ;
    put _infile_;
    run;
	filename demograp "U:\mgohari-15-180\Data_trans\registry\cohort1\DEMOGRAPHIC.txt" ;
data reg_coh1.demographic;
infile demograph missover;
      input 
      sex $ 1 
      DOBYYYY 2-5
	  DOBMM 6-7
	  source 8-11
	  version $12-13
	  seqno 14-23 
	  studyid $24-33
	  linefeed $34
; 
run;
proc sort data=reg_coh1.demographic;
by studyid;
run;

/* ###########################   */
%macro create_1digit (start, end,cohortNum);
%do i=&start %to &end;
    filename fromzip ZIp "R:\DATA\2019-10-02-cohort&cohortNum\registry\registry200&i..D.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\registry\cohort&cohortNum\temp_&i..txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    %end;
%mend create_1digit;
%create_1digit(3,9,1)
/*  ###############################################
   READING TEXT FILES INTO SAS
*/
/* COHORT 1  */
%macro readtext_1digit1 (start, end);
%do i=&start %to &end;
filename reg_200&i "R:\mgohari-15-180\Data_trans\registry\cohort1\temp_&i..txt" ;
data reg_coh1.reg_200&i;
infile reg_200&i missover;
      input LHA 1-3 
      HA 4
	  Startday 5-9
	  daysreg 10-14
	  year 15-18
	  version $19-20 
	  seqno 21-30 
	  studyid $31-40
	  linefeed 41
; 
%end;
%mend readtext_1digit1;
%readtext_1digit1 (3,9);
/* ############################################## 
   2-DIGITS
*/
%macro create_2digit (start, end,cohortNum);
%do i=&start %to &end;
    filename fromzip ZIp "R:\DATA\2019-10-02-cohort&cohortNum\registry\registry20&i..D.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\registry\cohort&cohortNum\temp_&i..txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    %end;
%mend create_2digit;
%create_2digit(10,16,1)
/*  ###############################################
   READING TEXT FILES INTO SAS
*/
/* COHORT 1. */
%macro readtext_2digit1 (start, end);
%do i=&start %to &end;
filename reg_20&i "R:\mgohari-15-180\Data_trans\registry\cohort1\temp_&i..txt" ;
data reg_coh1.reg_20&i;
infile reg_20&i missover;
      input LHA 1-3 
      HA 4
	  Startday 5-9
	  daysreg 10-14
	  year 15-18
	  version $19-20 
	  seqno 21-30 
	  studyid $31-40
	  linefeed 41
; 
%end;
%mend readtext_2digit1;
%readtext_2digit1 (10,16);

/*     ################################################
      Macro to sort multiple files by STUDYID    
*/
%macro st_1digit(howmany);
%do i=3 %to &howmany;
proc sort data= reg_coh1.reg_200&i;
by studyid;
run;
%end;
%mend st_1digit;
%macro st_2digit(howmany);
%do i=10 %to &howmany;
proc sort data= reg_coh1.reg_20&i;
by studyid;
run;
%end;
%mend st_2digit;
%st_1digit(9);
%st_2digit(16);
data reg_coh1.combine_registery (Drop=year version seqno linefeed);
retain studyid ;
merge 
reg_coh1.reg_2003 (rename=(daysreg=daysreg_03 startday=startday_03)) 
reg_coh1.reg_2004(rename=(daysreg=daysreg_04 startday=startday_04)) 
reg_coh1.reg_2005(rename=(daysreg=daysreg_05 startday=startday_05)) 
reg_coh1.reg_2006(rename=(daysreg=daysreg_06 startday=startday_06))
reg_coh1.reg_2007(rename=(daysreg=daysreg_07 startday=startday_07)) 
reg_coh1.reg_2008(rename=(daysreg=daysreg_08 startday=startday_08))
reg_coh1.reg_2009(rename=(daysreg=daysreg_09 startday=startday_09))
reg_coh1.reg_2010(rename=(daysreg=daysreg_10 startday=startday_10))
reg_coh1.reg_2011(rename=(daysreg=daysreg_11 startday=startday_11))
reg_coh1.reg_2012(rename=(daysreg=daysreg_12 startday=startday_12))
reg_coh1.reg_2013(rename=(daysreg=daysreg_13 startday=startday_13))
reg_coh1.reg_2014(rename=(daysreg=daysreg_14 startday=startday_14))
reg_coh1.reg_2015(rename=(daysreg=daysreg_15 startday=startday_15))
reg_coh1.reg_2016(rename=(daysreg=daysreg_16 startday=startday_16));
by studyid;
cohort=1;
tot_reg=sum (of daysreg_05-daysreg_14);
run;
/*  WOOOOOOOOOOrk . there are some (XX ) individuals that have tot_reg=0 . ?????????????????????  */   
proc freq data=combine_registery;
tables cohort tot_reg;
run;
/* MERGE REGISTRY DATA WITH DEMOGRAPHIC DATA  */ 
data reg_coh1.demfull_registrynotfull_1 ;
merge combine_registery (in=A) reg_coh1.DEMOGRAPHIC (in=B);  /*  there are 50 cases that have data in demographic but no data in registery(below table). 
                                                                 we keep all cases with valid demographic data, so these 50 cases are not removed. 
                                                                note these 50 cases had no registry data from 2005 to 2014, but they are not include those have some years in 2003, 2004, 2015, and 2016. 
                                                                (cases with at leat one year is included in the output file)*/
BY STUDYID;
if B;
run;
/* cases with demoinfo but not registery data: 50 CASES*/
proc sql; 
create table test as 
select * from reg_coh1.DEMOGRAPHIC where studyid not in (select studyid from combine_registery); quit; 
/* to look up these individuals witin the Panorama   */
proc sql; 
create table test11 as 
select * from pan.pano_original where popdata_studyid in (select studyid from test); quit; 
proc sql ;
select count(distinct popdata_studyid) from test11 as sample;
quit ; /*  these individuals all have records in Panorama  */
proc sql; 
create table test12 as 
select * from test11 where popdata_studyid in (select studyid from test); quit;
/* ################### */ 
data reg_coh1.combine_registery_1 (Drop=LHA year version seqno linefeed);
retain studyid ;
merge 
/*reg_coh3.reg_2003 (rename=(daysreg=daysreg_03 startday=startday_03))
reg_coh3.reg_2004(rename=(daysreg=daysreg_04 startday=startday_04)) */
reg_coh1.reg_2005(rename=(daysreg=daysreg_05 startday=startday_05)) 
reg_coh1.reg_2006(rename=(daysreg=daysreg_06 startday=startday_06))
reg_coh1.reg_2007(rename=(daysreg=daysreg_07 startday=startday_07)) 
reg_coh1.reg_2008(rename=(daysreg=daysreg_08 startday=startday_08))
reg_coh1.reg_2009(rename=(daysreg=daysreg_09 startday=startday_09))
reg_coh1.reg_2010(rename=(daysreg=daysreg_10 startday=startday_10))
reg_coh1.reg_2011(rename=(daysreg=daysreg_11 startday=startday_11))
reg_coh1.reg_2012(rename=(daysreg=daysreg_12 startday=startday_12))
reg_coh1.reg_2013(rename=(daysreg=daysreg_13 startday=startday_13))
reg_coh1.reg_2014(rename=(daysreg=daysreg_14 startday=startday_14));
/*reg_coh3.reg_2015(rename=(daysreg=daysreg_15 startday=startday_15))
reg_coh3.reg_2016(rename=(daysreg=daysreg_16 startday=startday_16));*/
cohort=1;
by studyid;
run;

data reg_coh1.dem_registery_1 ;
merge reg_coh1.combine_registery_1 (in =A) reg_coh1.DEMOGRAPHIC (in=B);  
BY STUDYID;
if A;
run;
/* to test the difference between demographic and registery records, there 55,813 records in demographic that are not in the registry data. */
proc sql; create table dem_not_reg as 
select *  from reg_coh1.dem_registery_1 where studyid not in (select studyid from combine_registery_1 ) ; quit; 
/*  create a date variable for startdate */ 
data reg_coh1.dem_registery_date_1;
set reg_coh1.dem_registery_1;
startday_03_date=mdy(1,1,2003)-1+startday_03;
startday_04_date=mdy(1,1,2004)-1+startday_04;
startday_05_date=mdy(1,1,2005)-1+startday_05;
startday_06_date=mdy(1,1,2006)-1+startday_06;
startday_07_date=mdy(1,1,2007)-1+startday_07;
startday_08_date=mdy(1,1,2008)-1+startday_08;
startday_09_date=mdy(1,1,2009)-1+startday_09;
startday_10_date=mdy(1,1,2010)-1+startday_10;
startday_11_date=mdy(1,1,2011)-1+startday_11;
startday_12_date=mdy(1,1,2012)-1+startday_12;
startday_13_date=mdy(1,1,2013)-1+startday_13;
startday_14_date=mdy(1,1,2014)-1+startday_14;
startday_15_date=mdy(1,1,2015)-1+startday_15;
startday_16_date=mdy(1,1,2016)-1+startday_16;
format startday_03_date startday_04_date startday_05_date startday_06_date startday_07_date startday_08_date startday_09_date startday_10_date startday_11_date startday_12_date
startday_13_date startday_14_date startday_15_date startday_16_date date10.;
run;
/*proc sql ;
create table reg_coh.dem_registery_date as
select *,mdy(1,1,year)-1+startday as reg_date format=date9. from reg_coh1.reg_2008;
run;*/
/*  average follow-up  */ 
proc means data=reg_coh1.dem_registery_date_1 (where=(tot_reg ne 0)) mean min max ;
variables tot_reg; run; 
/* woooooooork  WOOOOOOOOOORK      some Individuals in the following table are those had data in Panorama but not registered within 2005-14. they have date in wash in or wash out periods.
but how about other that had no registry data from 2003 to 2016. I asked Tim, still waiting for the response (these individuals avw records inHospital data and/or MSP)*/  
data test3;
set reg_coh1.dem_registery_1; if tot_reg=0 or tot_reg=.; run; 
data test3;
set reg_coh1.dem_registery_date_1; if tot_reg=0 or tot_reg=.; run; 
/*  91 individuals have tot_reg=0 or .   */
proc sql; select count (distinct studyid) as sample from test3; quit;   


##################################################################################


                       REGISTRY DATA for COHORT 3
*/

/*  DEMOGRAPHIC DATA ##########   */
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort3\registry\demographics1986-2019.B.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\registry\cohort3\DEMOGRAP.txt";
    data _null_;
    infile fromzip;
    file demograph;
    input ;
    put _infile_;
    run;
	filename demograp "U:\mgohari-15-180\Data_trans\registry\cohort3\DEMOGRAPHIC.txt" ;
data reg_coh3.demographic;
infile demograph missover;
      input 
      sex $ 1 
      DOBYYYY 2-5
	  DOBMM 6-7
	  source 8-11
	  version $12-13
	  seqno 14-23 
	  studyid $24-33
	  linefeed $34
; 
run;
proc sort data=reg_coh3.demographic;
by studyid;
run;

/* ###########################   */
%macro create_1digit (start, end,cohortNum);
%do i=&start %to &end;
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort&cohortNum\registry\registry200&i..D.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\registry\cohort&cohortNum\temp_&i..txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    %end;
%mend create_1digit;
%create_1digit(3,9,3)
/*  ###############################################
   READING TEXT FILES INTO SAS
*/
%macro readtext_1digit1 (start, end);
%do i=&start %to &end;
filename reg_200&i "R:\mgohari-15-180\Data_trans\registry\cohort3\temp_&i..txt" ;
data reg_coh3.reg_200&i;
infile reg_200&i missover;
      input LHA 1-3 
      HA 4
	  Startday 5-9
	  daysreg 10-14
	  year 15-18
	  version $19-20 
	  seqno 21-30 
	  studyid $31-40
	  linefeed 41
; 
%end;
%mend readtext_1digit1;
%readtext_1digit1 (3,9);
/* ############################################## 
   2-DIGITS
*/
%macro create_2digit (start, end,cohortNum);
%do i=&start %to &end;
    filename fromzip ZIp "R:\DATA\2019-10-31-cohort&cohortNum\registry\registry20&i..D.dat.gz" gzip;
    filename temp "R:\mgohari-15-180\Data_trans\registry\cohort&cohortNum\temp_&i..txt";
    data _null_;
    infile fromzip;
    file temp;
    input ;
    put _infile_;
    %end;
%mend create_2digit;
%create_2digit(10,16,3)
/*  ###############################################
   */
%macro readtext_2digit1 (start, end);
%do i=&start %to &end;
filename reg_20&i "R:\mgohari-15-180\Data_trans\registry\cohort3\temp_&i..txt" ;
data reg_coh3.reg_20&i;
infile reg_20&i missover;
      input LHA 1-3 
      HA 4
	  Startday 5-9
	  daysreg 10-14
	  year 15-18
	  version $19-20 
	  seqno 21-30 
	  studyid $31-40
	  linefeed 41
; 
%end;
%mend readtext_2digit1;
%readtext_2digit1 (10,16);

/*     ################################################
      Macro to sort multiple files by STUDYID    
*/
%macro st_1digit(howmany);
%do i=3 %to &howmany;
proc sort data= reg_coh3.reg_200&i;
by studyid;
run;
%end;
%mend st_1digit;
%macro st_2digit(howmany);
%do i=10 %to &howmany;
proc sort data= reg_coh3.reg_20&i;
by studyid;
run;
%end;
%mend st_2digit;
%st_1digit(9);
%st_2digit(16);
data reg_coh3.combine_registery_3 (Drop=LHA year version seqno linefeed);
retain studyid ;
merge 
/*reg_coh3.reg_2003 (rename=(daysreg=daysreg_03 startday=startday_03))
reg_coh3.reg_2004(rename=(daysreg=daysreg_04 startday=startday_04)) */
reg_coh3.reg_2005(rename=(daysreg=daysreg_05 startday=startday_05)) 
reg_coh3.reg_2006(rename=(daysreg=daysreg_06 startday=startday_06))
reg_coh3.reg_2007(rename=(daysreg=daysreg_07 startday=startday_07)) 
reg_coh3.reg_2008(rename=(daysreg=daysreg_08 startday=startday_08))
reg_coh3.reg_2009(rename=(daysreg=daysreg_09 startday=startday_09))
reg_coh3.reg_2010(rename=(daysreg=daysreg_10 startday=startday_10))
reg_coh3.reg_2011(rename=(daysreg=daysreg_11 startday=startday_11))
reg_coh3.reg_2012(rename=(daysreg=daysreg_12 startday=startday_12))
reg_coh3.reg_2013(rename=(daysreg=daysreg_13 startday=startday_13))
reg_coh3.reg_2014(rename=(daysreg=daysreg_14 startday=startday_14));
/*reg_coh3.reg_2015(rename=(daysreg=daysreg_15 startday=startday_15))
reg_coh3.reg_2016(rename=(daysreg=daysreg_16 startday=startday_16));*/
cohort=3;
by studyid;
run;
data reg_coh3.combine_registery_3;
set combine_registery_3;
run; 
/* Size of each dataset   */
proc sql ; select count(*) as sample from reg_coh3.reg_2014;
quit; 
data reg_coh3.dem_registery_3 ;
merge reg_coh3.combine_registery_3 (in =A) reg_coh3.DEMOGRAPHIC (in=B);  /* WOOOOOOOOOOOOOOOOOOOOOORK  there are 94,186 records in demographic data but not in registery data  */
BY STUDYID;
if A;
run;
/* to test the difference between demographic and registery records, there 55,813 records in demographic that are not in the registry data. */
proc sql; create table dem_not_reg as 
select *  from reg_coh3.dem_registery_3 where studyid not in (select studyid from combine_registery_3 ) ; quit; 
/* ############################################################ */ 
data reg_coh3.dem_registery_date_3;
set reg_coh3.dem_registery_3;
/*startday_03_date=mdy(1,1,2003)-1+startday_03;
startday_04_date=mdy(1,1,2004)-1+startday_04;*/
startday_05_date=mdy(1,1,2005)-1+startday_05;
startday_06_date=mdy(1,1,2006)-1+startday_06;
startday_07_date=mdy(1,1,2007)-1+startday_07;
startday_08_date=mdy(1,1,2008)-1+startday_08;
startday_09_date=mdy(1,1,2009)-1+startday_09;
startday_10_date=mdy(1,1,2010)-1+startday_10;
startday_11_date=mdy(1,1,2011)-1+startday_11;
startday_12_date=mdy(1,1,2012)-1+startday_12;
startday_10_date=mdy(1,1,2010)-1+startday_10;
startday_11_date=mdy(1,1,2011)-1+startday_11;
startday_12_date=mdy(1,1,2012)-1+startday_12;
startday_13_date=mdy(1,1,2013)-1+startday_13;
startday_14_date=mdy(1,1,2014)-1+startday_14;
/*startday_15_date=mdy(1,1,2015)-1+startday_15;
startday_16_date=mdy(1,1,2016)-1+startday_16;*/
format startday_03_date startday_04_date startday_05_date startday_06_date startday_07_date startday_08_date startday_09_date startday_10_date startday_11_date startday_12_date
startday_13_date startday_14_date startday_15_date startday_16_date date10.;
tot_reg=sum (of daysreg_05-daysreg_14);
run;
/*proc sql ;
create table reg_coh.dem_registery_date as
select *,mdy(1,1,year)-1+startday as reg_date format=date9. from reg_coh1.reg_2008;
run;*/
/*  average follow-up  */ 
proc means data=reg_coh3.dem_registery_date_3 mean median min max ;
variables tot_reg; run; 
/* individuals in the following table are those had data in Panorama but not registered within 2005-14 */  
data test;
set reg_coh3.dem_registery_date_3; if tot_reg=0; run; 
/*   ###################################

/* #####################################################
            END OF REGISTRY DATA for COHORT 3
   ######################################################*/

/*THE COMPLETE REGISTRY DATA FOR ALL ALL PARTICIPANTS IN THE PROJECT (INCLUDING BOTH COHORT 1 AND COHORT 3) */
DATA REGISTRY ;
SET reg_coh3.dem_registery_date_3 reg_coh1.dem_registery_date_1;
RUN; 
PROC FREQ DATA=REGISTRY;
TABLES COHORT;
RUN; 
/*  WOOOOOORK  . SAMPLE OF PAN.PANO IS 40764 WHILE SAMPLE OF COHORT1 CASES IN REGISTRY IS 4065*/
PROC SQL;
CREATE TABLE TEST AS 
SELECT * FROM REGISTRY WHERE (COHORT=1 AND STUDYID  IN (SELECT STUDYID FROM PAN.PANO));QUIT;  
*/ ######################  */


/* #####################################################
            END OF REGISTRY DATA
   ######################################################*/



/* #####################################################
                       PANORAMA 
#######################################################*/
; 

/*data pan.pano;
set pan.pano;
where substr(studyid,1,1) ne "u"; /* These are cases in Panoram that had no info in Registery data 
rename popdata_studyid=studyid;
run;*/ 

/* THE NUMBER OF INDIVIDUALS WITH AT LEAST ONE FBI   */
proc sql ;
select  count(distinct studyid) from pan.pano as sample;
quit;
/* GET THE NUMBER OF OBSERVATIONS PER INDIVIDUALS */
proc sql;
create table counts as
select studyid, count (*) as IDcount from pan.pano
group by studyid; 
quit;
proc freq data=counts order=freq;
title "The number of multiple records in PANORAMA";
tables idcount/plots=freqplot(type=bar scale=percent) ;
run;
/*   SELECT CASES WITH MORE THAN ONE FBI */
proc sql;
create table MULT_INF as
select * from pan.pano
group by studyid 
having count(studyid)>1;
quit;
proc sql ;
select count (distinct studyid) from MULT_INF as sample;
quit;
/* BEFORE CONTINUE, WE NEED TO SKIP THE SAME FBIs WERE REPORTED A YEAR APART. ACCORDING TO OUR GROUP DISCUSSIONS, WE DECIDED TO SKIP SUBSEQUESNT THE SAME FBIs WITHIN A YEAR.  
/* TO CALCULATE THE TIME BETWEEN TWO SAME FBIs  */ 
/*  FLAG THOSE WITH THE SAME FBIS WITHIN A YEAR  */ 
proc sql ;
create table PAN.pano_flag as 
select n.* 
, case when exists ( select f.studyid from pan.pano f 
where f.studyid=n.studyid and f.surv_condition=n.surv_condition and f.date_surv_reported_date<n.date_surv_reported_date and 0<=n.date_surv_reported_date-f.date_surv_reported_date<365) then 1 else 0 end as FLAG from pan.pano n; quit;  
proc freq data=PAN.pano_flag;
tables flag;
run;
proc sql ;
select count (distinct studyid) from pan.pano_flag as sample;
quit;
/* REMOVE THOSE RECORDS WITH FLAG=1 */
data pan.pano_flag2;
set pan.pano_flag;
if flag=0;
if age_at_surv_reported_date_year<1 then age_grp=1; 
if 1<=age_at_surv_reported_date_year<5   then age_grp=2;
if 5<=age_at_surv_reported_date_year<10 then age_grp=3;
if 10<=age_at_surv_reported_date_year<20 then age_grp=4;
if 20<=age_at_surv_reported_date_year<30 then age_grp=5;
if 30<=age_at_surv_reported_date_year<40 then age_grp=6;
if 40<=age_at_surv_reported_date_year<50 then age_grp=7;
if 50<=age_at_surv_reported_date_year<60 then age_grp=8;
if 60<=age_at_surv_reported_date_year<70 then age_grp=9;
if 70<=age_at_surv_reported_date_year<80 then age_grp=10;
if 80<=age_at_surv_reported_date_year then age_grp=11;
run;
/* ADD A COUNTER TO COUNT THE NUMBER OIF FBIs IN EAXH INDIVIDUAL  */
data pan.pano_flag2;
set pan.pano_flag2;
fbi_count+1;
by studyid;
if first.studyid then fbi_count=1;
run;
/*  COMBINE PANORAMA DATA WITH REGISTERY DATA */ 
proc sort data=pan.pano_flag2 ;
by studyid;
run; 
proc sort data=reg_coh1.dem_registery_date;
by studyid;
run; 
data pan.panorama (drop = surv_region_HA classification disease etiologic_agent_level_1 etiologic_agent_level_2 Date_onset_symptom startday_05 startday_06 startday_07 startday_08 startday_09 startday_10 startday_11 startday_12 startday_13 startday_14
                     daysreg_05 daysreg_06 daysreg_07 daysreg_08 daysreg_09 daysreg_10 daysreg_11 daysreg_12 daysreg_13 daysreg_14 source version linefeed seqno startday_03_date startday_04_date startday_05_date startday_06_date startday_07_date startday_08_date startday_09_date startday_10_date
                      startday_11_date startday_12_date startday_13_date startday_14_date startday_15_date startday_16_date DOBYYYY DOBMM );
merge pan.pano_flag2 (in=A) reg_coh1.dem_registery_date  (in=B); 
by studyid;
if B;
run; /* reads 42606 records from panorama3 that belong to 40764 individual (in the dem_registery). the rest (42606-40764=) are multiple FBIs. */
/* some individuals in   */ 
proc freq data=reg_coh1.dem_registery_date;  /* WOOOORK   total registery for some cases (32) is zeroo. who are those ??????   */
tables tot_reg;
run; 
data test;
set reg_coh1.dem_registery;
if tot_reg=0;
run; 
/*   MULTIPLE INFECTIONS (THE DIFFERENCE BETWEEN THE BELOW 'MULTIPLE' WITH THE PREVIOUS ONE (MULT_INF) IS THAT IN MULT_INF WE HAD SOME CASES WITH FLAG=1 THAT ARE REMOVED IN MULTIPLE)*/ 
proc sql;
create table MULTIPLE as
select * from panorama
group by studyid 
having count(studyid)>1;
quit;
proc sql ;
select count (distinct studyid) from MULTIPLE as sample;
quit;
data multiple;
set multiple;
length tnext_cat $ 20;
by studyid ;
time2next_inf=date_surv_reported_date-lag(date_surv_reported_date); /* time2next is actualy from the previous */ 
past_surv_condition=lag(Surv_condition);
if first.studyid then do ;
time2next_inf=.; past_surv_condition=.;

if time2next_inf =. then tnext_cat='.'; else 
if time2next_inf <=7 then tnext_cat='0-7'; else 
if 7<time2next_inf <=14 then tnext_cat='8-14'; else 
if 14<time2next_inf <=21 then tnext_cat='15-21'; else 
if 21<time2next_inf <=31 then tnext_cat='22-31'; else 
if 31<time2next_inf <=60 then tnext_cat='within month 2 (31-60)'; else 
if 60<time2next_inf <=90 then tnext_cat='within month 3'; else
if 90<time2next_inf <=120 then tnext_cat='within month 4'; else
if 120<time2next_inf <=150 then tnext_cat='within month 5 (120-150)'; else
if 150<time2next_inf <=180 then tnext_cat='within month 6' ; else
if 180<time2next_inf <=365 then tnext_cat='between 6 and 12 months'; else 
if 365<time2next_inf <=720 then tnext_cat='between 1 to 2 years'; else 
if time2next_inf >720 then tnext_cat='after 2 years' ; 
end;
run;
/* multiple infections WITH ALL DIFFERENT   */
/* GET SEPERATE FILES */
%MACRO ALL_DIFF (START,GAPDAYS);
proc sql ;
create table all_dif_inf as 
select * from panorama 
group by studyid
having (count(studyid)>1 and count(distinct surv_condition)=count(*) and &start<=max(date_surv_reported_date)-min(date_surv_reported_date)<=&gapdays ) 
; quit;
proc sql ;
select distinct count(distinct studyid) from all_dif_inf; Quit;
%mend;
%all_diff (0,5000);
/* multiple infections WITH ALL EQUALL INFECTIONS */
/* GET SEPERATE FILES */
%macro same_dis_time (start, gapdays);
proc sql ;
create table all_same_inf as 
select * from panorama
group by studyid
having (count(studyid)>1 and count(distinct surv_condition)=1 and &start<=max(date_surv_reported_date)-min(date_surv_reported_date)<=&gapdays  )
; quit;
proc sql ;
select distinct count(distinct studyid) from all_same_inf; Quit;
%MEND ;
%same_dis_time (0,5000);
/*  CASES WITH MULTIPLE MIXED PATTERNS OF INFECTIONS */  
/*    DIRECT WAY  */ 
%macro mix_pattern_time (start, gapdays);
proc sql ;
create table mix_pattern as 
select * from panorama
group by studyid
having (count(studyid)>1 and 1<count(distinct surv_condition)<count(*) and &start<=max(date_surv_reported_date)-min(date_surv_reported_date)<=&gapdays  )
; quit;
proc sql ;
select distinct count(distinct studyid) from mix_pattern; Quit;
%MEND ;
%mix_pattern_time (0,5000);
  /* INDIRECT WAY   */ 
proc sql;
create table mult_inf_mix as
select * from multiple 
where studyid not in (select studyid from all_dif_inf ) and
      studyid not in (select studyid from all_same_inf );
quit;  
proc sql ;
select count (distinct studyid) from MULT_INF_MIX as sample;
quit;
/*  #######################  */

/*   ##################################     */ 
proc freq data=panorama order=freq;
tables surv_condition /nocol ;
run;
proc freq data=panorama order=freq;
tables surv_condition*sex /nopercent nocol ;*/plots=freqplot(twoway=stacked scale=percent);
run;
proc freq data=panorama ;
tables surv_condition*age_grp /nopercent nocol nofreq ;*/plots=freqplot(twoway=stacked scale=percent);
run;
 proc sort data=panorama;
 by studyid date_surv_reported_date;
 run; 

/*  Time to next event regardles of the same or not  */
proc means data=multiple median min max order=freq maxdec=0 ;
where time2next_inf ne .;/* these . are first.id that had no previous time2next   */
class past_surv_condition;
var  time2next_inf;
run;
/*  This is to calculate time to next the same FBI. This created according to Shannon's email on 28_11_2019. */ 
/* THIS IS BASES OMN rEZA'S SUGGESTION ON HS EMAIL. iT WORKS FOR THREE BUT WE NEED TO DEVELOPE IT FOR MORE THE SAME. ALSO WE NEED TO WOTK TO FIND IF IT PULLS UP ALL CASES WE NEED. WWWOOOOOOOOOOOOOOOOOOOOOOOOK   */ 
/*  FIRST CREATE A TABLE INCLUDES ALL THE SAME OR MIX PATTERNS WITH AT LEAST TWO THE SAME. */ 
proc sql ;
create table NOT_ALL_DIFF as 
select * from panorama
group by studyid
having count(studyid)>1 and 1<=count(distinct surv_condition)<count(*) 
; quit;
proc sql ;
select distinct count(distinct studyid) from NOT_ALL_DIFF; Quit;
PROC SQL; CREATE TABLE time2next_same_fbi AS 
SELECT f.* , n.date_surv_reported_date, n.date_surv_reported_date-F.date_surv_reported_date AS TIME2_SAMEFBI
FROM NOT_ALL_DIFF F, NOT_ALL_DIFF N
WHERE F.STUDYID=N.STUDYID AND F.SURV_CONDITION=N.SURV_CONDITION AND F.date_surv_reported_date<n.date_surv_reported_date AND 
NOT EXISTS (SELECT B.date_surv_reported_date FROM NOT_ALL_DIFF B 
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date AND
			B.SURV_CONDITION=F.SURV_CONDITION)
			; 
QUIT; 
 proc sql ;
select distinct count(distinct studyid) from time2next_same_fbi; Quit;     /*  why sample size of this file is not 359 as the sample of not_all_diff  WOOOOrrrrkkkkkkkkkkk
PROC SQL ;CREATE TABLE TEST AS 
SELECT * FROM TIME_SAME_FBI WHERE STUDYID NOT IN (SELECT STUDYID FROM MIX_PATTERN); /* THERE ARE 1-5 PERSON NOT IN THE SAM_FBI XXXXX WWOOOORRRRRRRRRRRRRRRRRRRK */

proc sql ;
select count (distinct studyid) from same_fbi as sample;
quit;
/*    */
/* THE FOLLOWING FORMAT COMMAND WORKS ONLY WITH proc TABULATE AND IT DOES NOT WORK WITH proc FREQUENCY ;*/  
PROC FORMAT; 
value maskk 
1-4="<5";
run;
proc TABULATE data=same_fbi;
CLASS PAST_SURV_CONDITION SURV_CONDITION ;
TABLE PAST_SURV_CONDITION,SURV_CONDITION*f=maskk. ; /* Woooork * this format does not show 3digit numbers. it shows 88 for those. */ 
RUN; 
proc freq data=multiple;
tables tnext_cat;
run;
/* ##############################*/
proc freq data=multiple ;
tables past_surv_condition* surv_condition;
run;
/* CASES WITH ZERO REGESTIRATION DATE BUT INFECTIONS IN PANORAMA. THESE CASES WILL BE REMOVED  */
data test;
set panorama;
if TOT_DAYS=0;
run;
proc means data=panorama3;
var tot_reg;
run;
/* bacteria and PARAsite  */
data bac_para;
set multiple;
if past_surv_condition ="Campylobacter Infection" or past_surv_condition ="Escherichia coli Infection (shiga-toxigenic)" or past_surv_condition='Listeria Infection (invasive)' or
                   past_surv_condition="Paratyphoid Fever" or past_surv_condition='Salmonella Infection' or past_surv_condition='Shigella Infection' or past_surv_condition="Typhoid Fever" or past_surv_condition="Yersinia infection" then path="bacteria";else
if past_surv_condition='Giardia Infection' or past_surv_condition= "Cryptosporidium Infection" or past_surv_condition="Cyclospora Infection" then path="parasite";
if path="bacteria" then bacteria=1; else bacteria=0;
if path="parasite" then parasite=1; else parasite=0;
run;
proc freq data=bac_para;
table past_surv_condition*path;
run;




