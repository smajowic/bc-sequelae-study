
*** Purpose: Create new data sets for cohort 1 with added CKD codes N18.1, N18.2, N18.4, and added dialysis MSP fee item 33759 for peritoneal dialysis chronic after discussion with Doug Matsell
***          Create hospital data set containing ONLY the visits that have code N18.9 in the years 2005-2014 
***          And create MSP data set containing ONLY the visits that have codes 585.1, or 585.2, or 585.3, or 585.4, 585.5 
*** For CKD analysis 
*** Author: Bryn Crandles
*** SAS version: 9.0.4 
*** Date: Jan 18 2023 ;


libname coh1_dad "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\Hospital\Cohort1" ;
libname coh3_dad "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\Hospital\Cohort3" ;
libname savelib "R:\bcrandles-15-180\Revised-CKD-Analysis\Data";


**** I commented out the computations for cohort 1 and cohort 3 combined because for this part of the kidney analysis, we are only interested in those with FBI

*** Load hospital data ; 

data hospital_coh1 ;
set coh1_dad.hospital_coh1;
run;

/*data hospital_coh3 ;*/
/*set coh3_dad.hospital_coh3;*/
/*run;*/

*** Put coh1 and coh3 together ;

/*data savelib.hosp_coh1_coh3_jan_2023 ;*/
/*set hospital_coh1 hospital_coh3 ;*/
/*run;*/
/**/
/**** Keep hospitalizations in the years 2005-2014 ;*/
/**/
/*data savelib.hosp_coh1_coh3_jan_2023 ;*/
/*set savelib.hosp_coh1_coh3_jan_2023;*/
/*date = addate;*/
/*run;*/
/**/
/*data savelib.hosp_coh1_coh3_jan_2023 ;*/
/*set savelib.hosp_coh1_coh3_jan_2023 ;*/
/*year=year(date);*/
/*run;*/

/*proc print data = savelib.hosp_coh1_coh3_jan_2023 (obs = 20);*/
/*run;*/

/*data hosp_coh1_coh3 ;*/
/*set hosp_coh1_coh3 (where=(year>=2005 and year<=2014 and year ne .)); **** ;*/
/*run; *** 7.9 billion ;*/

*** Flag those that have hospitalization with code N18.9 for CKD ;
/*data savelib.hosp_coh1_coh3_jan_2023 ;  * functionnal simple array ;*/
/*	set savelib.hosp_coh1_coh3_jan_2023 ; */
/*	ckd_flag = 0;*/
/*	eskd_flag = 0;*/
/*	trans_flag = 0;*/
/*	aki_flag = 0;*/
/*	hus_flag = 0;*/
/**/
/*	array icd $ diag1-diag25 diagx1-diagx25 ;*/
/*	*/
/*	do i = 1 to dim (icd) ;*/
/*	**** add new codes to CKD definition ;*/
/*		if substr(icd(i), 1, 4) in ('N189', 'N181', 'N182', 'N183', 'N184') then ckd_flag = 1 ;*/
/*		if substr(icd(i), 1, 4) in ('N185') then eskd_flag = 1 ;*/
/*		if substr(icd(i), 1, 4) in ('Z940') then trans_flag = 1 ;*/
/*		if substr(icd(i), 1, 5) in ('D593') then hus_flag = 1;*/
/*		if substr(icd(i), 1, 5) in ('N170', 'N178', 'N179') then aki_flag = 1;*/
/*	end;*/
/*run ;*/


*** Save data set for flag = 1;
/*data savelib.hosp_kidney_flag_jan_2023 ; */
/*set savelib.hosp_coh1_coh3_jan_2023 (where = (ckd_flag = 1 or eskd_flag = 1 or trans_flag = 1 or aki_flag = 1 or hus_flag = 1));*/
/*run;*/
/**/
/*proc export data = savelib.hosp_kidney_flag_jan_2023*/
/*outfile = "R:\bcrandles-15-180\Revised-CKD-Analysis\Data\hosp_kidney_flag_jan_2023.csv"*/
/*dbms = csv ;*/
/*run;*/



proc print data = hospital_coh1 (obs = 20);
run;

proc freq data = hospital_coh1;
table diag1 diagx1 ;
run;

proc freq data = hospital_coh1;
table diagx2 ;
run;

*** check how many times each code appears;

data hospital_coh1;
set hospital_coh1;
n181 = 0;
n182 = 0;
n183 = 0;
n184 = 0;
array icd $ diag1-diag25 diagx1-diagx25 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 4) in ('N181') then n181 = 1 ;
		if substr(icd(i), 1, 4) in ('N182') then n182 = 1 ;
		if substr(icd(i), 1, 4) in ('N183') then n183 = 1 ;
		if substr(icd(i), 1, 5) in ('N184') then n184 = 1;
	end;
run ;


proc sql ;
create table new_ckd_icd_sum as select * , 
sum(n181) as sum_n181 , sum(n182) as sum_n182, sum(n183) as sum_n183, sum(n184) as sum_n184
from hospital_coh1;
quit; 

proc print data = new_ckd_icd_sum (obs = 20);
run;


data n181;
set hospital_coh1;
where n181 = 1;
run;


data n182;
set hospital_coh1;
where n182 = 1;
run;

data n183;
set hospital_coh1;
where n183 = 1;
run;

proc print data = n183;
run;

proc sql;
select count(distinct studyid) as distinct_studyid
from n183;
quit;

data n184;
set hospital_coh1;
where n184 = 1;
run;

proc sql;
select count(distinct studyid) as distinct_studyid
from n184;
quit;



*** only do cohort 1 ;
data savelib.hosp_coh1_jan_2023;
set hospital_coh1;
date = addate;
run;

data savelib.hosp_coh1_jan_2023;
set savelib.hosp_coh1_jan_2023;
year=year(date);
run;

*** Flag those that have hospitalization with code N18.9 for CKD ;
data savelib.hosp_coh1_jan_2023 ;  * functionnal simple array ;
	set savelib.hosp_coh1_jan_2023 ; 
	ckd_flag = 0;
	eskd_flag = 0;
	trans_flag = 0;
	aki_flag = 0;
	hus_flag = 0;

	array icd $ diag1-diag25 diagx1-diagx25 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 4) in ('N189', 'N181', 'N182', 'N183', 'N184') then ckd_flag = 1 ;
		if substr(icd(i), 1, 4) in ('N185') then eskd_flag = 1 ;
		if substr(icd(i), 1, 4) in ('Z940') then trans_flag = 1 ;
		if substr(icd(i), 1, 5) in ('D593') then hus_flag = 1;
		if substr(icd(i), 1, 5) in ('N170', 'N178', 'N179') then aki_flag = 1;
	end;
run ;


*** Save data set for flag = 1;
data savelib.hosp_coh1_kidney_flag_jan_2023 ; 
set savelib.hosp_coh1_jan_2023 (where = (ckd_flag = 1 or eskd_flag = 1 or trans_flag = 1 or aki_flag = 1 or hus_flag = 1));
run;

proc export data = savelib.hosp_coh1_kidney_flag_jan_2023
outfile = "R:\bcrandles-15-180\Revised-CKD-Analysis\Data\hosp_coh1_kidney_flag_jan_2023.csv"
dbms = csv ;
run;


*** Load MSP data ;

libname coh3_msp "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\MSP\Cohort3" ;
libname coh1_msp "R:\bcrandles-15-180\FBI-Manuscript\Revised-ICD-9-Codes\Data\MSP\Cohort1" ;


data msp_coh1 ;
set coh1_msp.msp_coh1_tot;
run;

*** look at new dialysis code in MSP;

data msp_coh1;
set msp_coh1;
flag_33759 = 0;
if feeitem in (33759) then flag_33759 = 1;
run;

data msp_33759 ;
set msp_coh1;
where flag_33759 = 1;
run;

proc sql;
select count(distinct studyid) as distinct_studyid
from msp_33759;
quit;

/*data msp_coh3 ;*/
/*set coh3_msp.msp_coh3_tot ;*/
/*run;*/



/**** Put coh1 and coh3 together ;*/
/**/
/*data savelib.msp_coh1_coh3 ;*/
/*set msp_coh1 msp_coh3 ;*/
/*run;*/
/**/
/*proc print data = msp_coh1_coh3 (obs = 10) ;*/
/*run;*/
/**/
/**/
/****  Keep visits in the years 2005-2014 ;*/
/**/
/*data savelib.msp_coh1_coh3 ;*/
/*set savelib.msp_coh1_coh3;*/
/*date2=input(servdate,YYMMDD10.); *** create variable date2 with servdate and format is YYMMDD10 ;*/
/*format date2 YYMMDD10.;*/
/**** drop date;*/
/*rename date2=date;*/
/*run;*/

/*data savelib.msp_coh1_coh3 ;*/
/*set savelib.msp_coh1_coh3 ;*/
/*year=year(date);*/
/*run;*/

/*data msp_coh1_coh3 ;*/
/*set msp_coh1_coh3 (where=(year>=2005 and year<=2014 and year ne .)); **** ;*/
/*run;*/

/*data savelib.msp_coh1_coh3 ;  * functionnal simple array ;*/
/*	set savelib.msp_coh1_coh3 ; */
/*	ckd_flag = 0;*/
/*	eskd_flag = 0;*/
/*	dia_flag = 0;*/
/*	aki_flag = 0;*/
/*	pot_hus_flag = 0;*/
/*/**/*/
/*/*	flag_5851 = 0;*/*/
/*/*	flag_5852 = 0;*/*/
/*/*	flag_5853 = 0;*/*/
/*/*	flag_5854 = 0;*/*/
/*/*	flag_5855 = 0;*/*/
/**/
/*	array icd $ icd9 icd9_1-icd9_4 icd_5 ;*/
/*	*/
/*	do i = 1 to dim (icd) ;*/
/*		if substr(icd(i), 1, 4) in ('5851', '5852', '5853', '5854', '5859') then ckd_flag = 1 ;*/
/*		if substr(icd(i), 1, 4) in ('5855') then eskd_flag = 1;*/
/*		if substr(icd(i), 1, 5) in ('33750', '33751', '33723', '33758', '33761') then dia_flag = 1;*/
/*		if substr(icd(i), 1, 5) in ('28311') then pot_hus_flag = 1;*/
/*	end;*/
/*run ;*/
/**/
/**/
/**** Save data sets where at least 1 flag = 1;*/
/*data savelib.msp_kidney_flag ; */
/*set msp_coh1_coh3 (where = (ckd_flag = 1 or eskd_flag = 1 or dia_flag = 1 or pot_hus_flag = 1) );*/
/*run;*/
/**/
/*proc export data = savelib.msp_kidney_flag*/
/*outfile = "R:\bcrandles-15-180\Revised-CKD-Analysis\Data\msp_kidney_flag.csv"*/
/*dbms = csv ;*/
/*run;*/

*** do only cohort 1;

data savelib.msp_coh1_jan_2023;
set msp_coh1;
run;

data savelib.msp_coh1_jan_2023 ;
set savelib.msp_coh1_jan_2023;
date2=input(servdate,YYMMDD10.); *** create variable date2 with servdate and format is YYMMDD10 ;
format date2 YYMMDD10.;
*** drop date;
rename date2=date;
run;


data savelib.msp_coh1_jan_2023 ;  * functional simple array ;
	set savelib.msp_coh1_jan_2023; 
	ckd_flag = 0;
	eskd_flag = 0;
	aki_flag = 0;
	pot_hus_flag = 0;
/**/
/*	flag_5851 = 0;*/
/*	flag_5852 = 0;*/
/*	flag_5853 = 0;*/
/*	flag_5854 = 0;*/
/*	flag_5855 = 0;*/

	array icd $ icd9 icd9_1-icd9_4 icd_5 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 4) in ('5851', '5852', '5853', '5854', '5859') then ckd_flag = 1 ;
		if substr(icd(i), 1, 4) in ('5855') then eskd_flag = 1;
		if substr(icd(i), 1, 5) in ('28311') then pot_hus_flag = 1;
	end;
run ;


proc contents data = savelib.msp_coh1_jan_2023;
run;


**** dialysis - one of the following fee item codes: 33750, 33751, 33723, 33758, 33759, 33761;
data savelib.msp_coh1_jan_2023;
set savelib.msp_coh1_jan_2023;
dia_flag = 0;
if feeitem in (33750, 33751,33723, 33758, 33759, 33761) then dia_flag=1 ; 
run ;

*** Save data sets where at least 1 flag = 1;
data savelib.msp_coh1_kidney_flag_jan_2023 ; 
set savelib.msp_coh1_jan_2023 (where = (ckd_flag = 1 or eskd_flag = 1 or dia_flag = 1 or pot_hus_flag = 1) );
run;

proc export data = savelib.msp_coh1_kidney_flag_jan_2023
outfile = "R:\bcrandles-15-180\Revised-CKD-Analysis\Data\msp_coh1_kidney_flag_jan_2023.csv"
dbms = csv ;
run;



