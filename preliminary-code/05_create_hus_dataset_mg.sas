/* This SAS code is used for HUS analysis. Survuval analysis of AKI.  
Author: Mahmood Gohari
Importance: High  */

libname dad_coh1 "R:\mgohari-15-180\Data_trans\hospital\cohort1";
libname dad_coh3 "R:\mgohari-15-180\Data_trans\hospital\cohort3";
libname pan "U:\DATA_trans\Panorama";
libname reg_coh1 "R:\mgohari-15-180\Data_trans\registry\cohort1";
libname reg_coh3 "R:\mgohari-15-180\Data_trans\registry\cohort3";
libname derived "R:\mgohari-15-180\Data_trans\derived_data";
libname dad_coh1 "R:\mgohari-15-180\Data_trans\hospital\cohort1";
libname dad_coh3 "R:\mgohari-15-180\Data_trans\hospital\cohort3";
libname pan "U:\DATA_trans\Panorama";
libname reg_coh1 "R:\mgohari-15-180\Data_trans\registry\cohort1";
libname reg_coh3 "R:\mgohari-15-180\Data_trans\registry\cohort3";
libname derived "R:\mgohari-15-180\Data_trans\derived_data";
libname msp_coh1  "R:\mgohari-15-180\Data_trans\msp\cohort1";
libname msp_coh3  "R:\mgohari-15-180\Data_trans\msp\cohort3";
libname reg_coh1 "R:\mgohari-15-180\Data_trans\derived_data";


proc format ;
value age_grpf
value maskk 
1-4="1-4"
other=[comma8.];
value sexf
1='F'
2='M';
value  $surv_conditionf
'Botulism'='Botulism'
'Campylobacter Infection'='Campylobacter'
'Cryptosporidium Infection'='Cryptosporidium'
'Cyclospora Infection'='Cyclospora'
'Escherichia coli Infection (shiga-toxigenic)'='STEC'
'Giardia Infection'='Giardia'
'Hepatitis A'='Hepatitis A'
'Listeria Infection (invasive)'='Listeria'
'Paratyphoid Fever'='Paratyphoid Fever'
'Salmonella Infection'='Nontyphoidal Salmonella'
'Shigella Infection'='Shigella'
'Typhoid Fever'='Typhoid Fever'
'Vibrio parahaemolyticus'='Vibrio'
'Yersinia infection'='Yersinia'
;
value age_grp4f
-1-0.9999="<1"
1-9.9999="1-9"
10-19.999="10-19"
20-29.999="20-29"
30-39.999="30-39"
40-49.999="40-49"
50-59.999="50-59"
60-64.999="60-64"
65-69.999="65-69"
70-74.999="70-74"
75-79.999="75-79"
80-84.9999="80-85"
85-89.9999="85-89"
90-120="90+";
run;
/*  make sure that everybody from now on has registery in study period.    work KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK   find which coh1 or coh3 has comes with missings on daysreg*/
data hospital_fullreg;
set dad_coh3.hospital;  /* This file includes both Cohort1 and Cohort3   */
if tot_reg ne . and tot_reg ne 0; 
run;  
               
/* HUS from Hospital data  */

proc sql;   /*  this includes rows for other sequela   */
create table HUS as 
select studyid, sex,add_age, addate, sequela,tdays,add_year, tot_reg, dis ,cohort, rownum, birth_date from hospital_fullreg 
where studyid in (select studyid from hospital_fullreg where (sequela="HUS" )) 
order by studyid;
quit; 
/* the number of HUS originaly recorded in DAD before removing cases due to incomplete registry data n one year  */
proc sql; select count(distinct studyid ) as sample from hus where sequela='HUS'  ; quit; 
proc sql; select count(* ) as sample from hus where sequela='HUS' ; quit; 

proc sort data =HUS; by studyid ; run; 
/*  WOOOOOOOOOOOOOOOOOOOORRRRRRRRRRRRRRRRRRRRRRRRRKKKKKKKKKKKKKKKKKKK    TEST: which of these person with AKI had AKI in wash in period  */
proc sql; 
create table wash_in_hus as 
select studyid, addate, sequela,dis from hus3 
where studyid in (select studyid from hus_orig ) and (sequela="HUS" and year(addate) in (2003,2004)) 
order by studyid;
quit; 
proc sql; select count(distinct studyid ) as sample from wash_in_hus; quit; 
proc sql; select count(*) as sample from wash_in_hus where sequela="HUS"; quit;
/*       REMOVE INDIVIDUALS WITH HUS IN WASH IN PERIOD           */
proc sql; create table hus4 as 
select * from hus3 where studyid not in (select studyid from wash_in_hus);
quit;
proc sql; select count(distinct studyid ) as sample from hus4; quit; 
proc sql; select count(*) as sample from hus4; quit;

/*  #################################
                                             Remove subsequesnt HUS after the first one               */
 
proc sql; 
create table hus_norepeat_10y as 
select * from HUS f
where f.sequela="HUS" and 
(
0<= (select count(*)
     from HUS n 
	 where n.studyid=f.studyid AND n.sequela=f.sequela="HUS" AND
     n.addate>f.addate AND (n.addate-f.addate)<4000 )
and 
     not exists (select *
                 from   HUS b
				 where  b.studyid=f.studyid AND b.sequela=f.sequela="HUS"   AND b.addate < f.addate AND (f.addate-b.addate)<4000 AND 
                       1<=(select count(*) from HUS a 
				      where  a.studyid=b.studyid AND a.addate>b.addate AND (a.addate-b.addate)<4000))
);quit;  

/*  Add an AKI ORDER INDICATOR   */ 
proc sql;create table HUS2 as 
select f.* ,1+(select count(*) from hus_norepeat_10y n where n.sequela="HUS" and n.studyid=f.studyid and n.addate<f.addate) as rank from HUS_norepeat_10y f
where f.sequela='HUS' 
union
select b.* from HUS_norepeat_10y b 
where b.sequela<>'HUS';
quit; 
proc sort data=HUS2;
by studyid addate;
run; 
proc sql; create table HUS3 as  
select *, sum(sequela="HUS") as HUS_counter from HUS2 
group by studyid;
quit;

/*   HUS from MSP data set                   

##################################################       */

/*  COHORT 1 DEFINE SEQUELA AND CREATE A ROW FOR EACH SEQUELA ICD CODE. SINCE FILES OF COHORT 1 AND COHORT 3 ARE BIG, THE PROCESS IS SEPERATED FOR SAKE OF OPERATIONAL TIME AND PERFORMANCE */ 

/*data derived.msp_coh1_seq;
set msp_coh1.msp_coh1_tot;
rename icd_5=icd9_5;
array diag icd9_1-icd9_5;
array  icd{22} $ 7 _temporary_ ("584" 
                                  "28311"
                                  '2873' 
                                  "356" '357' 
								  "35781" 
                                  "720" '7200' 
                                  "711" "696" "714"  
                                  "364" 
                                 "555"  
                                "556" 
                                "5641"  
                                '6952' '7293'
                                '7712' 
                                 '579' 
                                 '2420' '24201' '24291');
num_seq_pervisit=0;
do i=1 to dim (diag);
    if whichc(diag[i],of icd(*))>0 THEN DO;
       num_seq_pervisit+1;
	   dis=diag[i];
       output;
	 end;
	 END;
	 IF TOT_REG NE 0 OR TOT_REG NE .;             /*    this is necessary? should nt be AND?                */
	 /*run;*/

data msp_coh1_seqlabel ; /* note that we define sequela for codes 356 and 357 later  */
length sequela $30;
set derived.msp_coh1_seq;
retain studyid; 
if dis="584"   then sequela="AKI" ;
if dis="28311" then sequela="HUS";
if dis='2873'  then sequela= "TTP";
if dis="357"  then sequela='GBS/MF';
if dis="35781"  then sequela='CIDP';
if dis='720' OR dis='7200' then sequela="Ankylosing spondylitis";
if dis="711" OR dis="696"  OR dis="714" then sequela="Reactive Arthritis";
if dis="364" then sequela="Anterior uveitis";
if dis="555" then sequela="Crohn's disease";
if dis="556" then sequela="Ulcerative Colits";
if dis="5641" then sequela="IBS";
if dis='6952' OR dis='7293' then sequela="Erythema Nodosum";
if dis="7712" then sequela="Neonatal Listeriosis";
if dis='579'  then sequela= "Celiac disease";
if dis='2420' OR dis='24201' OR dis='24291' then sequela= "Graves' disease";
row_num=_n_;
*if datayr in (2005,2006,2007,2008,2009,2010,2011,2012,2013,2014);
run; 
proc sql;
 create table hus_msp_coh1 as 
 select * from msp_coh1_seqlabel where studyid in (select studyid from msp_coh1_seqlabel where sequela="HUS");
quit; 
/* SINCE THERE ARE MULTIPLE ROWS FOR EACH VISIT DUE TO FEEITEMS, TO HAVE SAMPLE SIZEs OR OTHER CALCULATIONS, WE FIRST SELECT ONLY ONE ROW FOR EACH PERSON-VISIT  */

proc sort data=hus_msp_coh1 out=hus_msp_coh1_2 nodupkey dupout=hus_msp_coh1_removed; by studyid servdate dis  ; run; 

proc sql; select count(distinct studyid ) from hus_msp_coh1_2; quit;
proc sql; select count(*) from hus_msp_coh1_2 where sequela="HUS"; quit;


/*data derived.msp_coh3_seq;
set msp_coh3.msp_coh3_tot;
rename icd_5=icd9_5;
array diag icd9_1-icd9_5;
array  icd{22} $ 7 _temporary_ ("584" 
                                  "28311"
                                  '2873' 
                                  "356" '357' 
								  "35781" 
                                  "720" '7200' 
                                  "711" "696" "714"  
                                  "364" 
                                 "555"  
                                "556" 
                                "5641"  
                                '6952' '7293'
                                '7712' 
                                 '579' 
                                 '2420' '24201' '24291');
num_seq_pervisit=0;
do i=1 to dim (diag);
    if whichc(diag[i],of icd(*))>0 THEN DO;
       num_seq_pervisit+1;
	   dis=diag[i];
       output;
	 end;
	 END;
	 IF TOT_REG NE 0 OR TOT_REG NE .;            
	 run;*/
data msp_coh3_seqlabel ; /* note that we define sequela for codes 356 and 357 later  */
length sequela $30;
set derived.msp_coh3_seq;
retain studyid; 
if dis="584"   then sequela="AKI" ;
if dis="28311" then sequela="HUS";
if dis='2873'  then sequela= "TTP";
if dis="357"  then sequela='GBS/MF';
if dis="35781"  then sequela='CIDP';
if dis='720' OR dis='7200' then sequela="Ankylosing spondylitis";
if dis="711" OR dis="696"  OR dis="714" then sequela="Reactive Arthritis";
if dis="364" then sequela="Anterior uveitis";
if dis="555" then sequela="Crohn's disease";
if dis="556" then sequela="Ulcerative Colits";
if dis="5641" then sequela="IBS";
if dis='6952' OR dis='7293' then sequela="Erythema Nodosum";
if dis="7712" then sequela="Neonatal Listeriosis";
if dis='579'  then sequela= "Celiac disease";
if dis='2420' OR dis='24201' OR dis='24291' then sequela= "Graves' disease";
row_num=_n_;
*if datayr in (2005,2006,2007,2008,2009,2010,2011,2012,2013,2014);
run; 
proc sql;
 create table hus_msp_coh3 as 
 select * from msp_coh3_seqlabel where studyid in (select studyid from msp_coh3_seqlabel where sequela="HUS");
quit; 
/* FLAGG CASES WITH THE SAME DISEASE REPORTED AT THE SAME DATE. there is zero record    */
*proc sort data=hus_msp_coh3 out=hus_msp_coh3_2_1 nodupkey dupout=hus_msp_coh3_removed_1; *by studyid servdate feeitem icd9 icd9_1 icd9_2 icd9_3 icd9_4  ; *run; 
proc sort data=hus_msp_coh3 out=hus_msp_coh3_2 nodupkey dupout=hus_msp_coh3_removed_2; by studyid servdate dis  ; run; 

proc sql; select count(distinct studyid ) from hus_msp_coh3_2; quit;
proc sql; select count(*) from hus_msp_coh3_2 where sequela="HUS"; quit;

data hus_msp_orig;
set hus_msp_coh1_2 hus_msp_coh3_2;
servdate2= input (servdate, yymmdd8.);
format servdate2 yymmdd8.;
if year(servdate2) in (2005,2006,2007,2008,2009,2010,2011,2012,2013,2014);
run; 

data hus_msp_demog;
merge hus_msp_orig (in=a) reg_coh1.demographic (in=b) reg_coh3.demographic (in=c);
by studyid;
if a;
birth_date=mdy(DOBMM,15,DOBYYYY);
msp_age=(servdate2-birth_date)/365;
format birth_date mmddyy8.;
if sex='F' then sex2=1; else if sex='M' then sex2=2; else if sex='U' then sex2=.;
run; 
proc sql; select count(distinct studyid) from hus_msp_demog ; quit; 
proc sql; select count(*) from hus_msp_demog where sequela="HUS"; quit; 

/* IMPORTANT : the definition in the previous file was wrong . this is correct  */
proc sql; 
create table hus_msp as 
select * from hus_msp_demog f
where 
(
0< (select count(*)
     from hus_msp_demog n 
	 where n.studyid=f.studyid AND n.sequela=f.sequela="HUS" AND
     n.servdate2>f.servdate2 AND (n.servdate2-f.servdate2)<4000 )
and 
     not exists (select *
                 from   hus_msp_demog b
				 where  studyid=f.studyid AND b.sequela=f.sequela   AND b.servdate2 < f.servdate2 AND (f.servdate2-b.servdate2)<720 AND 2<=(select count(*) from hus_msp_demog a 
				      where  a.studyid=b.studyid AND a.servdate2>b.servdate2 AND (a.servdate2-b.servdate2)<4000))
);
quit;

proc sql; select count(distinct studyid) from hus_msp ; quit; 

/* COMBINE HUS from hospital and MSP datasets   */
proc sql;create table hus_msp_final_dem as
 select studyid, cohort, servdate2 as Hus_date, msp_age as hus_age , sequela, sex,birth_date from hus_msp;
 quit; 
proc sql;create table hus_hos_dem as
 select studyid, cohort, addate as Hus_date, add_age as hus_age , sequela, sex,birth_date from hus3;
 quit; 
data hus_comb;
set hus_msp_final_dem hus_hos_dem;
run;
proc sort data=hus_comb;
by studyid hus_Date;
run; 
proc sql; select count(distinct studyid) from hus_comb ; quit; 
/* Some people have both HUS in hospital and msp data. So keep only the first one and remove others */
data hus_comb_freq;
set hus_comb;
by studyid;
if first.studyid;
hus_year=year(hus_date);
run; 
proc sql; select count(distinct studyid) from hus_comb_freq ; quit; 

/* LiNK WITH PPANORAMA DATA   */
/* from MANUSCRIPTE_1_panorama code  */

data panorama;
set pan.pano_temp_flag2_onset;
if flag=0;
if Date_onset_symptom ne . then onset_data_estimate=Date_onset_symptom; else 
if Date_onset_symptom = . then do;
if surv_condition="Salmonella Infection" then onset_data_estimate=date_surv_reported_date-10;
if surv_condition="Campylobacter Infection" then onset_data_estimate=date_surv_reported_date-9;
if surv_condition="Cryptosporidium Infection" then onset_data_estimate=date_surv_reported_date-14;
if surv_condition="Cyclospora Infection" then onset_data_estimate=date_surv_reported_date-18.5;
if surv_condition="Escherichia coli Infection (shiga-toxigenic)" then onset_data_estimate=date_surv_reported_date-11;
if surv_condition="Giardia Infection" then onset_data_estimate=date_surv_reported_date-26;
if surv_condition="Hepatitis A" then onset_data_estimate=date_surv_reported_date-11;
if surv_condition="Listeria Infection (invasive)" then onset_data_estimate=date_surv_reported_date-5;
if surv_condition="Paratyphoid Fever" then onset_data_estimate=date_surv_reported_date-19;
if surv_condition="Shigella Infection" then onset_data_estimate=date_surv_reported_date-12;
if surv_condition="Typhoid Fever" then onset_data_estimate=date_surv_reported_date-11;
if surv_condition="Vibrio parahaemolyticus" then onset_data_estimate=date_surv_reported_date-9;
if surv_condition="Yersinia infection" then onset_data_estimate=date_surv_reported_date-26;
if surv_condition="Botulism" then onset_data_estimate=date_surv_reported_date-8;
end;
onset_age=(onset_data_estimate-birth_date)/365;
onset_year=year(onset_data_estimate); 
format onset_data_estimate mmddyy8.;

run;
/* GET THE NUMBER OF OBSERVATIONS PER INDIVIDUALS (or number of FBIs for each person) */
proc sql;
create table panorama2 as
select *, count (*) as row_perperson , count(distinct surv_condition) as No_distinct_FBI_perperson from panorama
group by studyid; 
quit;
/* ADD A COUNTER TO REPORT THE ORDER OF EACH FBI */ 
proc sort data=panorama2; by studyid onset_data_estimate; run; 
data panorama3;
set panorama2;
Report_order_perperson+1;
by studyid;
if first.studyid then Report_order_perperson=1;
run; 
proc sql; select count(distinct studyid) from panorama3; quit; 

/*  Merge the HUS_comb_freq with panorama  */
DATA HUS_comb_freq_pan;
merge HUS_comb_freq (in=A) panorama3 (in= B);
by studyid;
if A;
if cohort=1;
run; 
proc sql; select count (distinct studyid) from HUS_comb_freq_pan where cohort=1; run; 
proc sort data=HUS_comb_freq_pan; by studyid;run; 
/* SELECT CASES WHO HAD HUS AFTER FBI */
data hus_comb_pan_time;
set HUS_comb_freq_pan;
onsettimefbi_seq=hus_date-onset_data_estimate;
if date_surv_reported_date ne . and onsettimefbi_seq>0 ;*and sequela="HUS";  /* or cohort =1   */
if 0<=onsettimefbi_seq <=45 then cause_window=1 ; else if onsettimefbi_seq >45 then cause_window=0 ;else if onsettimefbi_seq <0 then cause_window=-1;
run; 
proc sql; select count(distinct studyid) from hus_comb_pan_time where cause_window=1; quit;  /* individuals with AKI after an FBI     */
proc freq data=hus_comb_pan_time;
tables cause_window;
run; 
/* SOME of these people had Established FBI before HUS and some not established before HUS */
/*  people with established FBI  */
data pan_estb4_hus; 
set panorama3;
if surv_condition in ('Escherichia coli Infection (shiga-toxigenic)', 'Shigella Infection');
 format onset_data_estimate mmddyy.;
 age_fbi=round((onset_data_estimate-birth_date)/365);
 if sex="F" then sex2 =1 ; else if sex="M" then sex2=2;
 run; 
proc sql; select count(distinct studyid) from pan_estb4_hus; quit; 
/*  within causal windows   */ 
proc sql; create table HUS_estab_causal_w as select * from hus_comb_pan_time where studyid in (select studyid from pan_estb4_hus) and cause_window=1;
quit;
/* outside causal window  */
proc sql; create table HUS_estab_outcausal_w as select * from hus_comb_pan_time where studyid in (select studyid from pan_estb4_hus) and cause_window=0;
quit;
/* People with no established FBI */
proc sql; create table nonestab4_Hus as select * from panorama3 where studyid not in (select studyid from pan_estb4_hus);
quit;
proc sql; select count(distinct studyid) from nonestab4_Hus; quit; 



 

proc sql; select count(distinct studyid) from hus_estab_fbi; quit; 

proc format;
value daysf
1-4='1-4 days'
5-9='5-9 days'
10-14='10-14 days'
15-45='15-45 days'
46-2000='>45';
value days2f
1-7='1-7 days'
8-14='8-14 days'
15-45='15-45 days'
46-2000='>45';
run; 
proc freq data=hus_comb_pan_time;
tables surv_condition onsettimefbi_seq;
run; 

data hus_comb_pan_time_cause_window;
set hus_comb_pan_time;
if onsettimefbi_seq in (1:45) ;
run; 
proc sql; create table HUS_notwondow as select * from hus_comb_pan_time where studyid not in (select studyid from hus_comb_pan_time_cause_window);
quit; /* WORKOOOOOOOOOOOORK. why there is two here it should be zero.   */

proc freq data=hus_comb_pan_time_cause_window;
tables surv_condition onsettimefbi_seq hus_age;
format hus_age age_grp4f.;
run; 
proc sql; create table HUS_notwondow as select * from hus_comb_freq where studyid not in (select studyid from hus_comb_pan_time_cause_window);
quit; 
proc freq data=HUS_notwondow;
tables hus_age ;
format hus_age age_grp4f.;
run;

ods graphics / width=1000 height=1000;
proc sgplot data=hus_comb_pan_time_cause_window (where=(surv_condition in ('Escherichia coli Infection (shiga-toxigenic)')));
title "Time from" ITALIC BOLD "STEC" FONT=Times BOLD "to HUS (either hospitalization or physician visit) after STEC (n=48)";
where surv_condition in ('Escherichia coli Infection (shiga-toxigenic)');
vbar onsettimefbi_seq /datalabel ;
xaxis label="Days";
format onsettimefbi_seq days2f.;
RUN;
proc freq data=hus_comb_pan_time_cause_window;* (where=(surv_condition in ('Escherichia coli Infection (shiga-toxigenic)')));
tables onsettimefbi_seq;
format onsettimefbi_seq days2f.;
run;
 

/*   #####################################       
   
                 number of HUS per 100,000 persons
*/
proc freq data=HUS_comb_freq ;
tables hus_year/out=nom (rename=(count=hus_num));
run;
/*  total registry time for the population in each year */
proc sql; create table denom_coh1 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh1.dem_registery_1;
quit; 
proc transpose data=denom_coh1 out=denom_coh1_2;run; 
data denom_coh1_2;
set denom_coh1_2;
year=_n_;
rename col1=p_time_coh1;
run; 
/* person times of Cohort 3 */
proc sql; create table denom_coh3 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh3.dem_registery_3;
quit; 
proc transpose data=denom_coh3 out=denom_coh3_2;run; 
data denom_coh3_2;
set denom_coh3_2;
year=_n_;
rename col1=p_time_coh3;
run; 
data denom_tot;
merge denom_coh3_2 denom_coh1_2;
by year;
tot_reg=p_time_coh1+p_time_coh3;
run; 
data hus_year;
merge denom_tot nom;
hus_prev=round(hus_num*100000/tot_reg,0.1);
run; 
PROC sgplot DATA=hus_year noautolegend ; 
title "Frequency of HUS per 100,000 person-year";
vline  hus_year/ response=hus_prev stat=sum limitstat=stderr markers lineattrs=(thickness=2) legendlabel="" datalabel=hus_prev ;
yaxis label='No. of HUS per 100,000 person-year';
xaxis label=" ";
RUN;
/* COMPARION OF COHORT 1 AND COHORT 3 */
/*   #####################################       
   
                 number of HUS per 100,000 persons
*/

/*  total registry time for the population in each year */
/* For the exposed individuals we are looking for the persons who had established/possible FBIs . then I will look how many of them had AKI */
proc sql; create table hus_estab_fbi as select * from panorama3 where surv_condition in ('Escherichia coli Infection (shiga-toxigenic)', 'Shigella Infection'); quit; 

proc sql; create table hus_denom_exposed_temp as select * from reg_coh1.dem_registery_1 where studyid in (select studyid from  hus_estab_fbi);
quit; 
proc sql; create table hus_denom_exposed as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from hus_denom_exposed_temp;
quit; 
proc transpose data=hus_denom_exposed out=hus_denom_coh1_2;run; 
data hus_denom_coh1_2;
set hus_denom_coh1_2;
year=_n_;
rename col1=p_time_coh1;
run; 

proc sql; create table hus_denomtemp1 as select * from reg_coh1.dem_registery_1 where studyid not in (select studyid from hus_estab_fbi); quit; 
proc sql; create table hus_denom_unexposed_1 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from hus_denomtemp1;
quit; 

/* person times of Cohort 3 and those in coghort 1 who had not established AKI orFBI was out of causal window*/
proc sql; create table hus_denom_unexposed_3 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh3.dem_registery_3;
quit; 

data hus_denom_coh3;
set hus_denom_unexposed_3 hus_denom_unexposed_1;
run; 
proc transpose data=hus_denom_coh3 out=hus_denom_coh3_2;run; 
data hus_denom_coh3_2;
set hus_denom_coh3_2;
p_time_coh3=col1+col2;
year=_n_;
*rename col1=p_time_coh3;
run; 



/* Nominals  */
proc sql; create table nom_hus_exposed as select * from hus_comb_freq where sequela="HUS" and studyid in (select studyid from hus_estab_fbi); quit; 
proc freq data=nom_hus_exposed;* (where=(cohort=1));
tables  hus_year/out=hus_nom_coh1 (RENAME= (count=hus_num_coh1));
run; 

proc sql; create table ttemp2 as select * from hus_comb_freq where cohort=1 and studyid not in (select studyid from hus_estab_fbi); quit; 

proc sql; create table hus_comb_freq_coh3 as select * from hus_comb_freq where (cohort=3 or studyid in (select studyid from ttemp2)) ;
quit; 

proc freq data=hus_comb_freq_coh3 ;
tables hus_year/out=hus_nom_coh3 (RENAME= (count=hus_num_coh3));
run; 

data hus_year_coh1;
merge hus_denom_coh1_2  hus_nom_coh1;
hus_prev_coh1=round(hus_num_coh1*100000/p_time_coh1,0.1);
*by year;
run; 
data hus_year_coh3;
merge hus_denom_coh3_2  hus_nom_coh3;
*by year;
hus_prev_coh3=round(hus_num_coh3*100000/p_time_coh3,.1);
run; 
data hus_year_coh;
merge hus_year_coh1 hus_year_coh3 ;
*by year;
run; 

PROC sgplot DATA=hus_year_coh  ; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
title "Frequency of HUS per 100,000 person-year";
*vline  year/ response=aki_prev  limitstat=stderr markers lineattrs=(thickness=2 color='blue') legendlabel="Overall"  ;
vline  hus_year/ response=hus_prev_coh1  limitstat=stderr markers lineattrs=(thickness=2 color='red') legendlabel="Exposed, with established FBI"  datalabel=hus_prev_coh1;
vline  hus_year/ response=hus_prev_coh3  limitstat=stderr markers lineattrs=(thickness=2 color='black') legendlabel="Unexposed"  datalabel=hus_prev_coh3;
yaxis label='No. of HUS per 100,000 person-year';
xaxis label="";
keylegend /title='cohort: ';
RUN;


PROC sgplot DATA=hus_year_coh  ; 
title "Frequency of HUS per 100,000 person-year by cohorts";
*vline  year/ response=aki_prev  limitstat=stderr markers lineattrs=(thickness=2 color='blue') legendlabel="Overall"  ;
vline  hus_year/ response=hus_prev_coh1  limitstat=stderr markers lineattrs=(thickness=2 color='red') legendlabel="Exposed (Established/Possible FBI within 45 days)"  datalabel=hus_prev_coh1;
vline  hus_year/ response=hus_prev_coh3  limitstat=stderr markers lineattrs=(thickness=2 color='black') legendlabel="Unexposed"  datalabel=hus_prev_coh3;
yaxis label='No. of HUS per 100,000 person-year';
xaxis label="";
keylegend /title='cohort: ';
format cohort cohort2f.;
RUN;



/* FREQUENCY BY SEX   */


proc freq data=HUS_comb_freq (where=(sex='F'));
tables hus_year/out=nom_f (rename=(count=hus_num_f));
run;
proc freq data=HUS_comb_freq (where=(sex='M'));
tables hus_year/out=nom_m (rename=(count=hus_num_m));
run;

/*  total registry time for the population in each year */
proc sql; create table denom_coh1_f as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh1.dem_registery_1
where sex='F';
quit; 
proc sql; create table denom_coh1_m as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh1.dem_registery_1
where sex='M';
quit; 
proc transpose data=denom_coh1_f out=denom_coh1_f2;run; 
proc transpose data=denom_coh1_m out=denom_coh1_m2;run; 

data denom_coh1_f2;
set denom_coh1_f2;
year=_n_;
rename col1=p_time_coh1_f;
run; 
data denom_coh1_m2;
set denom_coh1_m2;
year=_n_;
rename col1=p_time_coh1_m;
run; 
/* person times of Cohort 3 */
proc sql; create table denom_coh3_f as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh3.dem_registery_3 
where sex='F';
quit; 
proc sql; create table denom_coh3_m as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh3.dem_registery_3 
where sex='M';
quit; 
proc transpose data=denom_coh3_f out=denom_coh3_f2;run; 
proc transpose data=denom_coh3_m out=denom_coh3_m2;run; 
data denom_coh3_f2;
set denom_coh3_f2;
year=_n_;
rename col1=p_time_coh3_f;
run; 
data denom_coh3_m2;
set denom_coh3_m2;
year=_n_;
rename col1=p_time_coh3_m;
run; 
data denom_tot;
merge denom_coh3_f2 denom_coh3_m2 denom_coh1_f2 denom_coh1_m2;
by year;
tot_reg_f=p_time_coh1_f+p_time_coh3_f;
tot_reg_m=p_time_coh1_m+p_time_coh3_m;
run; 
data hus_year_sex;
merge denom_tot nom_f nom_m;
hus_prev_f=round(hus_num_f*100000/tot_reg_f,0.1);
hus_prev_m=round(hus_num_m*100000/tot_reg_m,0.1);

run; 
PROC sgplot DATA=hus_year_sex noautolegend ; 
title "Frequency of HUS per 100,000 person-year";
vline  hus_year/ response=hus_prev_f stat=sum  markers lineattrs=(thickness=2) legendlabel="Female" datalabel=hus_prev_f ;
vline  hus_year/ response=hus_prev_m stat=sum  markers lineattrs=(thickness=2) legendlabel="Male" datalabel=hus_prev_m ;
yaxis label='No. of AKI per 100,000 person-year';
xaxis label=" ";
keylegend /title='SEX: ';
RUN;


proc freq data=hus_comb_pan_time;
tables surv_condition;
run; 




/*    SURVIVAL   ANALYSIS             */

/* SELECT CASES WHO HAD HUS AFTER FBI */
data hus_comb_pan_time;
set HUS_comb_freq_pan;
*timefbi_seq=hus_date-date_surv_reported_date;
onsettimefbi_seq=hus_date-onset_data_estimate;
if date_surv_reported_date ne . and onsettimefbi_seq>=0 ;*and sequela="HUS";  /* or cohort =1   */
run; 
proc sql; select count(distinct studyid) from hus_comb_pan_time; quit;  
/* TEST: TO SEE IF SOMEONE HAS MORE THAN ONE FBI BEFORE HUS* */
proc freq data=hus_comb_pan_time ;
tables studyid;
run; 

/* CREATING DATA  */

data temp;
set  hus_comb_pan_time;
keep  studyid hus_date onset_data_estimate birth_date hus_date onset_age onsettimefbi_seq hus_age;
run;

data surv_fbiseq;set temp;
start=0; stop=onset_age; exp=0; outcome=0  ;output;
start=onset_age; stop=onset_age+(120/365);  if onset_data_estimate<=hus_date<=onset_data_estimate+120 then exp=1; else exp=0; outcome=1; output;
run; 


/* SELECT CASES WHO HAD HUS AFTER FBI */
data hus_comb_pan_seqfbi;
set HUS_comb_freq_pan;
*timefbi_seq=hus_date-date_surv_reported_date;
onsettimefbi_seq=hus_date-onset_data_estimate;
if date_surv_reported_date ne . and onsettimefbi_seq<0 ;*and sequela="HUS";  /* or cohort =1   */
keep  studyid hus_date onset_data_estimate birth_date hus_date onset_age onsettimefbi_seq hus_age;
run; 
proc sql; select count(distinct studyid) from hus_comb_pan_seqfbi; quit;  /* individuals with AKI after an FBI     */
/* SELECT CASES WHO HAD HUS BEFORE  FBI */
data surv_seqfbi;set hus_comb_pan_seqfbi;
start=0; stop=hus_age; exp=0; outcome=1  ;output;
run; 

/* HUS but not FBI */
proc sql; create table surv_nofbi_temp as 
select * from HUS_comb_freq 
where studyid not in (select studyid from  HUS_comb_freq_pan); 
quit;
data surv_hus_nofbi;
set surv_nofbi_temp;
start=0; stop=hus_age; exp=0; outcome=1  ;output;
keep  studyid hus_date hus_date hus_age cohort exp outcome start stop;
run; 

data surv_hus_1;
set surv_hus_nofbi surv_seqfbi surv_fbiseq;
keep studyid start stop exp outcome;
run; 
proc sql; select count(distinct studyid) from surv_hus_1; quit; 

/* COHORT 3  */
data surv_coh3;
set reg_coh3.dem_registery_3;
tot_regist=sum(of daysreg_05-daysreg_14);
birth_date=mdy(DOBMM,15,DOBYYYY);
age_start=(mdy(01,01,2005)-birth_date)/365;
if age_start>=0 then age_stop=age_start+(tot_regist/365); else if age_start<0 then age_stop=(tot_regist/365); 
start=0; stop=age_stop; exp=0; outcome=0  ;output;
format birth_date mmddyy8.;
run; 

data surv_coh1_temp;
set reg_coh1.dem_registery_1;
tot_regist=sum(of daysreg_05-daysreg_14);
birth_date=mdy(DOBMM,15,DOBYYYY);
age_start=(mdy(01,01,2005)-birth_date)/365;
if age_start>=0 then age_stop=age_start+(tot_regist/365); else if age_start<0 then age_stop=(tot_regist/365); 
start=0; stop=age_stop; exp=0; outcome=0  ;output;
format birth_date mmddyy8.;
run; 
proc sql; create table surv_coh1 as 
select * from surv_coh1_temp where studyid not in (select studyid from surv_hus_1); quit; 

data surv_noHUS;
set surv_coh1 surv_coh3;
keep studyid start stop exp outcome;
run; 

data hus_surv;
set surv_noHUS surv_hus_1;
run; 

data hus_surv_coh1;
set surv_coh1 surv_hus_1;
keep studyid start stop exp outcome sex;
run; 
proc phreg data=hus_surv_coh1;
class exp sex;
model (start,stop)*outcome(0)=exp sex;
run; 

proc freq data=hus_surv_coh1;
tables sex exp outcome;
run;
