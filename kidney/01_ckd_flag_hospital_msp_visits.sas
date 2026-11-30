*** Purpose: Create hospital data set containing ONLY the visits that have code N18.9 in the years 2005-2014 
*** And create MSP data set containing ONLY the visits that have codes 585.1, or 585.2, or 585.3, or 585.4, 585.5 
*** For CKD analysis 
*** Author: Bryn Crandles
*** SAS version: 9.0.4 
*** Date: Oct 14 2022 ;


libname coh1_dad "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\Hospital\Cohort1" ;
libname coh3_dad "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\Hospital\Cohort3" ;
libname savelib "R:\bcrandles-15-180\Revised-CKD-Analysis\Data";


*** Load hospital data ; 

data hospital_coh1 ;
set coh1_dad.hospital_coh1;
run;

data hospital_coh3 ;
set coh3_dad.hospital_coh3;
run;

*** Put coh1 and coh3 together ;

data hosp_coh1_coh3 ;
set hospital_coh1 hospital_coh3 ;
run;

*** Keep hospitalizations in the years 2005-2014 ;

data hosp_coh1_coh3 ;
set hosp_coh1_coh3;
date = addate;
run;

data hosp_coh1_coh3 ;
set hosp_coh1_coh3 ;
year=year(date);
run;

data hosp_coh1_coh3 ;
set hosp_coh1_coh3 (where=(year>=2005 and year<=2014 and year ne .)); **** ;
run; *** 7.9 billion ;

*** Flag those that have hospitalization with code N18.9 for CKD ;
data hosp_coh1_coh3 ;  * functionnal simple array ;
	set hosp_coh1_coh3 ; 
	ckd_flag = 0;

	array icd $ diag1-diag25 diagx1-diagx25 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 4) in ('N189') then ckd_flag = 1 ;
	end;
run ;


*** Save data set for flag = 1;
data savelib.hosp_ckd ; 
set hosp_coh1_coh3 (where = (ckd_flag = 1));
run;

proc export data = savelib.hosp_ckd 
outfile = "R:\bcrandles-15-180\Revised-CKD-Analysis\Data\hosp_ckd.csv"
dbms = csv ;
run;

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

data msp_coh1_coh3 ;
set msp_coh1 msp_coh3 ;
run;

proc print data = msp_coh1_coh3 (obs = 10) ;
run;


***  Keep visits in the years 2005-2014 ;

data msp_coh1_coh3 ;
set msp_coh1_coh3;
date2=input(servdate,YYMMDD10.); *** create variable date2 with servdate and format is YYMMDD10 ;
format date2 YYMMDD10.;
*** drop date;
rename date2=date;
run;

data msp_coh1_coh3 ;
set msp_coh1_coh3 ;
year=year(date);
run;

data msp_coh1_coh3 ;
set msp_coh1_coh3 (where=(year>=2005 and year<=2014 and year ne .)); **** ;
run;

data msp_coh1_coh3 ;  * functionnal simple array ;
	set msp_coh1_coh3 ; 
	flag_5851 = 0;
	flag_5852 = 0;
	flag_5853 = 0;
	flag_5854 = 0;
	flag_5855 = 0;

	array icd $ icd9 icd9_1-icd9_4 icd_5 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 4) in ('5851') then flag_5851 = 1 ;
		if substr(icd(i), 1, 4) in ('5852') then flag_5852 = 1;
		if substr(icd(i), 1, 4) in ('5853') then flag_5853 = 1;
		if substr(icd(i), 1, 4) in ('5854') then flag_5854 = 1;
		if substr(icd(i), 1, 4) in ('5855') then flag_5855 = 1;
	end;
run ;


*** Save data sets where at least 1 flag = 1;
data savelib.msp_ckd ; 
set msp_coh1_coh3 (where = (flag_5851 = 1 or flag_5852 = 1 or flag_5853 = 1 or flag_5854 = 1 or flag_5855 = 1) );
run;

proc export data = savelib.msp_ckd 
outfile = "R:\bcrandles-15-180\Revised-CKD-Analysis\Data\msp_ckd.csv"
dbms = csv ;
run;
