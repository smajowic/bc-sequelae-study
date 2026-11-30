*** Purpose: create dataset flagging IBS exclusions
*** I noticed that the latest date in my current hospital data is March of 2016;
*** Author: Bryn Crandles
*** SAS version: 9.4
*** Date: July 2023;



libname savelib "R:\bcrandles-15-180\Gastro\Gastro-V2\Data";
*** Flag those that have hospitalization with codes for the diagnoses we are excluding from IBS cohort ;
data savelib.hosp_coh1_coh3_2016_17_IBS_excl;  * functionnal simple array ;
	set savelib.hosp_coh1_coh3_2016_2017 ; 
	CD_flag = 0;
	UC_flag = 0;
	celiac_flag = 0;
	disease_panc_flag = 0;
	col_an_cancer_flag = 0;
	panc_cancer_flag = 0;
	ov_ut_cancer_flag = 0;
	chr_liver_disease_cirrh_flag = 0;

	array icd $ diag1-diag25 diagx1-diagx25 ;
	
	do i = 1 to dim (icd) ;
		if substr(icd(i), 1, 3) in ('555', 'K50') then CD_flag = 1 ;
		if substr(icd(i), 1, 3) in ('556', 'K51') then UC_flag = 1 ;
		if substr(icd(i), 1, 3) in ('579') then celiac_flag = 1 ;
		if substr(icd(i), 1, 4) in ('K900') then celiac_flag = 1 ;
		if substr(icd(i), 1, 3) in ('577', 'K85', 'K86') then disease_panc_flag = 1;
		if substr(icd(i), 1, 3) in ('153', '154', 'C18', 'C19', 'C20', 'C21') then col_an_cancer_flag = 1;
		if substr(icd(i), 1, 3) in ('157', 'C25') then panc_cancer_flag = 1;
		if substr(icd(i), 1, 3) in ('183') then ov_ut_cancer_flag = 1;
		*if substr(icd(i), 1, 4) in ('C570', 'C571', 'C572', 'C573', 'C574') then ov_ut_cancer_flag = 1;
		if substr(icd(i), 1, 3) in ('C56', 'C57') then ov_ut_cancer_flag = 1; * new codes;
		if substr(icd(i), 1, 3) in ('571') then chr_liver_disease_cirrh_flag = 1;
		if substr(icd(i), 1, 3) in ('B18', 'K73', 'K74') then chr_liver_disease_cirrh_flag = 1;
		if substr(icd(i), 1, 4) in ('K700', 'K701', 'K702', 'K703', 'K709', 'K713', 'K714', 'K715', 'K717', 'K760', 'K762', 'K763', 'K764', 'K768', 'K769', 'Z944') then chr_liver_disease_cirrh_flag = 1;
	end;
run ;


proc print data = hosp_coh1_coh3_2016_17_IBS_excl(obs = 20);
run;

*** Save data set for flag = 1;
data savelib.hosp_excl_IBS_flag_2016_17; 
set savelib.hosp_coh1_coh3_2016_17_IBS_excl (where = (CD_flag = 1 or UC_flag = 1 or celiac_flag = 1 or disease_panc_flag = 1 or col_an_cancer_flag = 1 or panc_cancer_flag = 1 or ov_ut_cancer_flag = 1 or chr_liver_disease_cirrh_flag = 1));
run;

proc export data = savelib.hosp_excl_IBS_flag_2016_17 replace
outfile = "R:\bcrandles-15-180\Gastro\Gastro-V2\Data\hosp_exclusions_IBS_flag_2016_2017.csv"
dbms = csv ;
run;
