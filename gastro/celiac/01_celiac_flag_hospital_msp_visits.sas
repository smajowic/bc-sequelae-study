*** Purpose: create data sets containing visits with codes for celiac disease
***          Celiac disease: EITHER (1) 1 or more hospitalizations with code K90.0 AND/OR (2) 1 or more physician claims with code 579
*** Author: Bryn Crandles
*** SAS version: 9.0.4 
*** Date: Oct 14 2022 ;


libname coh1_dad "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\Hospital\Cohort1" ;
libname coh3_dad "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\Hospital\Cohort3" ;
libname savelib "R:\bcrandles-15-180\Gastro";


*** Load hospital data ; 

data hospital_coh1 ;
set coh1_dad.hospital_coh1;
run;

data hospital_coh3 ;
set coh3_dad.hospital_coh3;
run;

*** Put coh1 and coh3 together ;

data savelib.hosp_coh1_coh3 ;
set hospital_coh1 hospital_coh3 ;
run;

*** Keep hospitalizations in the years 2005-2014 ;

data savelib.hosp_coh1_coh3 ;
set savelib.hosp_coh1_coh3;
date = addate;
run;

data savelib.hosp_coh1_coh3 ;
set savelib.hosp_coh1_coh3 ;
year=year(date);
run;

/*data hosp_coh1_coh3 ;*/
/*set hosp_coh1_coh3 (where=(year>=2005 and year<=2014 and year ne .)); **** ;*/
/*run; *** 7.9 billion ;*/

*** Flag those that have hospitalization with code celiac ;
data savelib.hosp_coh1_coh3 ;  * functionnal simple array ;
	set savelib.hosp_coh1_coh3 ; 
	celiac_flag = 0;

	array icd $ diag1-diag25 diagx1-diagx25 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 3) in ('579') then celiac_flag = 1 ;
		if substr(icd(i), 1, 4) in ('K900') then celiac_flag = 1 ;
	end;
run ;


*** Save data set for flag = 1;
data savelib.hosp_celiac_flag ; 
set savelib.hosp_coh1_coh3 (where = (celiac_flag = 1));
run;

proc export data = savelib.hosp_celiac_flag
outfile = "R:\bcrandles-15-180\Revised-CKD-Analysis\Data\hosp_celiac_flag.csv"
dbms = csv ;
run;

/**** only do cohort 1 ;*/
/*data savelib.hosp_coh1 ;*/
/*set savelib.hosp_coh1;*/
/*date = addate;*/
/*run;*/
/**/
/*data savelib.hosp_coh1;*/
/*set savelib.hosp_coh1 ;*/
/*year=year(date);*/
/*run;*/

/**** Flag those that have hospitalization with code N18.9 for CKD ;*/
/*data savelib.hosp_coh1 ;  * functionnal simple array ;*/
/*	set savelib.hosp_coh1 ; */
/*	ckd_flag = 0;*/
/*	eskd_flag = 0;*/
/*	trans_flag = 0;*/
/*	aki_flag = 0;*/
/*	hus_flag = 0;*/
/**/
/*	array icd $ diag1-diag25 diagx1-diagx25 ;*/
/*	*/
/*	do i = 1 to dim (icd) ;*/
/*		if substr(icd(i), 1, 4) in ('N189') then ckd_flag = 1 ;*/
/*		if substr(icd(i), 1, 4) in ('N185') then eskd_flag = 1 ;*/
/*		if substr(icd(i), 1, 4) in ('Z940') then trans_flag = 1 ;*/
/*		if substr(icd(i), 1, 5) in ('D593') then hus_flag = 1;*/
/*		if substr(icd(i), 1, 5) in ('N170', 'N178', 'N179') then aki_flag = 1;*/
/*	end;*/
/*run ;*/
/**/
/**/
/**** Save data set for flag = 1;*/
/*data savelib.hosp_coh1_kidney_flag ; */
/*set savelib.hosp_coh1 (where = (ckd_flag = 1 or eskd_flag = 1 or trans_flag = 1 or aki_flag = 1 or hus_flag = 1));*/
/*run;*/
/**/
/*proc export data = savelib.hosp_coh1_kidney_flag*/
/*outfile = "R:\bcrandles-15-180\Revised-CKD-Analysis\Data\hosp_coh1_kidney_flag.csv"*/
/*dbms = csv ;*/
/*run;*/


*** Load MSP data ;

libname coh3_msp "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\MSP\Cohort3" ;
libname coh1_msp "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\MSP\Cohort1" ;


data msp_coh1 ;
set coh1_msp.msp_coh1_tot;
run;

data msp_coh3 ;
set coh3_msp.msp_coh3_tot ;
run;



*** Put coh1 and coh3 together ;

data savelib.msp_coh1_coh3 ;
set msp_coh1 msp_coh3 ;
run;

proc print data = msp_coh1_coh3 (obs = 10) ;
run;


***  Keep visits in the years 2005-2014 ;

data savelib.msp_coh1_coh3 ;
set savelib.msp_coh1_coh3;
date2=input(servdate,YYMMDD10.); *** create variable date2 with servdate and format is YYMMDD10 ;
format date2 YYMMDD10.;
*** drop date;
rename date2=date;
run;

/*data savelib.msp_coh1_coh3 ;*/
/*set savelib.msp_coh1_coh3 ;*/
/*year=year(date);*/
/*run;*/

/*data msp_coh1_coh3 ;*/
/*set msp_coh1_coh3 (where=(year>=2005 and year<=2014 and year ne .)); **** ;*/
/*run;*/

data savelib.msp_coh1_coh3 ;  * functionnal simple array ;
	set savelib.msp_coh1_coh3 ; 
	celiac_flag = 0;

	array icd $ icd9 icd9_1-icd9_4 icd_5 ;

	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 3) in ('579') then celiac_flag = 1 ;
		if substr(icd(i), 1, 4) in ('K900') then celiac_flag = 1 ;
	end;
run ;


*** Save data sets where at least 1 flag = 1;
data savelib.msp_celiac_flag ; 
set savelib.msp_coh1_coh3 (where = (celiac_flag = 1) );
run;

proc export data = savelib.msp_celiac_flag
outfile = "R:\bcrandles-15-180\Gastro\msp_celiac_flag.csv"
dbms = csv ;
run;
