*** Purpose: Create data sets containing visits with codes for IBS 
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
	ibs_flag = 0;

	array icd $ diag1-diag25 diagx1-diagx25 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 4) in ('5641') then ibs_flag = 1 ;
		if substr(icd(i), 1, 4) in ('K580', 'K589', 'F453') then ibs_flag = 1 ;
	end;
run ;


proc print data = savelib.hosp_coh1_coh3 (obs = 20);
run;

*** Save data set for flag = 1;
data savelib.hosp_ibs_flag ; 
set savelib.hosp_coh1_coh3 (where = (ibs_flag = 1));
run;

proc export data = savelib.hosp_ibs_flag replace
outfile = "R:\bcrandles-15-180\Gastro\hosp_IBS_flag.csv"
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

data savelib.msp_coh1_coh3 ;
set msp_coh1 msp_coh3 ;
run;

proc print data = msp_coh1_coh3 (obs = 10) ;
run;

proc print data = savelib.msp_coh1_coh3 (obs = 20);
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
	ibs_flag = 0;

	array icd $ icd9 icd9_1-icd9_4 icd_5 ;

	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 4) in ('5641') then ibs_flag = 1 ;
		if substr(icd(i), 1, 4) in ('K580', 'K589', 'F453') then ibs_flag = 1 ;
	end;
run ;


proc print data = savelib.msp_coh1_coh3 (obs = 20);
run;


*** Save data sets where at least 1 flag = 1;
data savelib.msp_ibs_flag ; 
set savelib.msp_coh1_coh3 (where = (ibs_flag = 1) );
run;

proc export data = savelib.msp_ibs_flag
outfile = "R:\bcrandles-15-180\Gastro\msp_IBS_flag.csv"
dbms = csv ;
run;

