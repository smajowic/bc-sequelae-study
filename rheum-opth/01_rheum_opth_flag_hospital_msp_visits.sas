*** Purpose: Create data sets containing visits with codes for rheum/opth sequelae
*** Author: Bryn Crandles
*** SAS version: 9.0.4 
*** Date: 


libname coh1_dad "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\Hospital\Cohort1" ;
libname coh3_dad "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\Hospital\Cohort3" ;
libname savelib "R:\bcrandles-15-180\Rheumatological\Data";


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

/*data savelib.hosp_coh1_coh3 ;*/
/*set savelib.hosp_coh1_coh3;*/
/*date = addate;*/
/*run;*/
/**/
/*data savelib.hosp_coh1_coh3 ;*/
/*set savelib.hosp_coh1_coh3 ;*/
/*year=year(date);*/
/*run;*/

/*data savelib.hosp_coh1_coh3 ;*/
/*set savelib.hosp_coh1_coh3 (where=(year>=2005 and year<=2014 and year ne .)); **** ;*/
/*run; *** 7.9 billion ;*/

*** Flag those that have hospitalization with codes for ankylosing spondylitis ;
data savelib.hosp_coh1_coh3_flag_rheum ;  * functionnal simple array ;
	set savelib.hosp_coh1_coh3 ; 
	AS_flag = 0;
	RA_flag = 0; ***** reactive arthritis not defined by hospital visits ;
	AU_flag = 0; 

	array icd $ diag1-diag25 diagx1-diagx25 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 3) in ('M45', '720') then AS_flag = 1 ;
		if substr(icd(i), 1, 4) in ('7200') then AS_flag = 1 ;
		if substr(icd(i), 1, 4) in ('H200') then AU_flag = 1;
		if substr(icd(i), 1, 3) in ('364') then AU_flag = 1;
	end;
run ;


*** Save data set for AS_flag = 1;
data savelib.hosp_AS ; 
set savelib.hosp_coh1_coh3_flag_rheum (where = (AS_flag = 1));
run;

*** Save data set for AU_flag = 1;
data savelib.hosp_AU ; 
set savelib.hosp_coh1_coh3_flag_rheum (where = (AU_flag = 1));
run;


proc export data = savelib.hosp_AS replace
outfile = "R:\bcrandles-15-180\Rheumatological\Data\hosp_AS.csv"
dbms = csv ;
run;

proc export data = savelib.hosp_AU replace
outfile = "R:\bcrandles-15-180\Rheumatological\Data\hosp_AU.csv"
dbms = csv ;
run;


*** Load MSP data ;

libname coh3_msp "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\MSP\Cohort3" ;
libname coh1_msp "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\MSP\Cohort1" ;


data savelib.msp_coh1 ;
set coh1_msp.msp_coh1_tot;
run;

data savelib.msp_coh3 ;
set coh3_msp.msp_coh3_tot ;
run;



*** Put coh1 and coh3 together ;

data savelib.msp_coh1_coh3 ;
set savelib.msp_coh1 savelib.msp_coh3 ;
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

data savelib.msp_coh1_coh3 ;
set savelib.msp_coh1_coh3 ;
year=year(date);
run;

/*data msp_coh1_coh3 ;*/
/*set msp_coh1_coh3 (where=(year>=2005 and year<=2014 and year ne .)); **** ;*/
/*run;*/

data savelib.msp_coh1_coh3_rheum ;  * functionnal simple array ;
	set savelib.msp_coh1_coh3 ; 
	AS_flag = 0;
	RA_flag = 0;
	AU_flag = 0; 

	array icd $ icd9 icd9_1-icd9_4 icd_5 ;

	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 3) in ('M45', '720') then AS_flag = 1 ;
		if substr(icd(i), 1, 4) in ('7200') then AS_flag = 1 ;
		if substr(icd(i), 1, 3) in ('711', '696', '714') then RA_flag = 1;
		if substr(icd(i), 1, 4) in ('H200') then AU_flag = 1;
		if substr(icd(i), 1, 3) in ('364') then AU_flag = 1;
	end;
run ;


*** Save data sets where flag = 1;
data savelib.msp_AS ; 
set savelib.msp_coh1_coh3_rheum (where = (AS_flag = 1) );
run;

proc export data = savelib.msp_AS
outfile = "R:\bcrandles-15-180\Rheumatological\Data\msp_AS.csv"
dbms = csv ;
run;




*** Save data sets where flag = 1;
data savelib.msp_RA ; 
set savelib.msp_coh1_coh3_rheum (where = (RA_flag = 1) );
run;

proc export data = savelib.msp_RA
outfile = "R:\bcrandles-15-180\Rheumatological\Data\msp_RA.csv"
dbms = csv ;
run;

data savelib.msp_AU;
set savelib.msp_coh1_coh3_rheum (where = (AU_flag = 1) );
run;

proc export data = savelib.msp_AU
outfile = "R:\bcrandles-15-180\Rheumatological\Data\msp_AU.csv"
dbms = csv ;
run;
