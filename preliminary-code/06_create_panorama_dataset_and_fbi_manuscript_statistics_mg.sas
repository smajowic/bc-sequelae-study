/* This SAS code is used for the FBI paepr .  
Author: Mahmood Gohari
Importance: High  */


libname reg_coh1 "R:\mgohari-15-180\Data_trans\registry\cohort1";
libname reg_coh3 "R:\mgohari-15-180\Data_trans\registry\cohort3";
libname reg_coh  "R:\mgohari-15-180\Data_trans\registry\";
libname msp_coh1  "R:\mgohari-15-180\Data_trans\msp\cohort1";
libname msp_coh3  "R:\mgohari-15-180\Data_trans\msp\cohort3";
libname death_1  "R:\mgohari-15-180\Data_trans\death\cohort1";
libname derived "R:\mgohari-15-180\Data_trans\derived_data";

/* TOTAL NUMBER OF COHORTS POPULATION   */
data demog;
set reg_coh3.Dem_registery_3 reg_coh1.Dem_registery_1;
tot_reg_days=sum(of daysreg_05-daysreg_14);
birth_date=mdy(DOBMM,15,DOBYYYY); /* since there are some error reports of age in Panorama, I used birth date as ref for age calculation.   */
age=(mdy(01,01,2005)-birth_date)/365;
run; 
proc sql ;
select count(distinct studyid) from DEMOG;
quit ;
proc freq data=demog;
tables sex;
run; 
proc means data=demog n mean median qrange sum std p25 p75;
var tot_reg_days age;
run; 

/* THE SIZE OF THE ORIGINAL PANORAMA FILE  */ 
proc sql ;
select count(*) from pan.pano_original as sample;
quit;  /* 43,311 -108 records that had onset data in 2004 and removed in Pano_tem2 */ 
/*    */ 
proc sql ;
select count(distinct popdata_studyid) from pan.pano_original as sample;
quit ; /* 41,233-100  individual*/ ; 
/*RENAME THE POPDATA_STUDYID TO STUDYID TO BE CONSISTENT WITH OTHER DATABASES  */
/*data pan.pano_original_temp1;
set pan.pano_original;
rename popdata_studyid=studyid;
run; */

/*                #######################  */
/*proc sort data=pan.pano_original_temp1; by studyid date_surv_reported_date; run; 
proc sort data=reg_coh1.DEMOGRAPHIC; by studyid; run;
proc sort data=reg_coh1.combine_registery; by studyid; run;*/
data demnotfull_regfull (drop = startday_03-startday_16  daysreg_03-daysreg_04 daysreg_15-daysreg_16 tot_reg DOBYYYY DOBMM seqno linefeed source version  LHA );
merge reg_coh1.combine_registery (in=A) reg_coh1.DEMOGRAPHIC (in=B); 
BY STUDYID;
if A;
if tot_reg ne 0 and tot_reg ne .; 
birth_date=mdy(DOBMM,15,DOBYYYY); /* since there are some error reports of age in Panorama, I used birth date as ref for age calculation.   */
format birth_date mmddyy8.;
run;
proc sql ;
select count(distinct studyid) as sample from demnotfull_regfull ;
quit;
 /* merge Panorama and registry-demographic data */
data pano_temp (drop = age_at_surv_reported_date_year classification disease etiologic_agent_level_1  etiologic_agent_level_2   ); 
merge pan.pano_original_temp1 (in=A) demnotfull_regfull  (in=B); 
by studyid;
if B;
run;
proc sql ;
select count(distinct studyid) from pano_temp as sample;
quit ;
/* TEST: cases with FBI record but not registry data in the study period */
proc sql; create table test as 
select * from pan.pano_original_temp1 where studyid not in (select studyid from pano_temp) ;
quit;
/*  */
/*  TEST: Before filling the mising onset dates with the numbers from MArsha, see how may have onset nonmissing */
data test;
set pano_temp;
if Date_onset_symptom ne .;
run; 
proc sql; select count (*) from test;
 quit; 


data pano_temp2 ;
set pano_temp;
rownum=_n_;  /* needed for later selections of cases   */
years=year(date_surv_reported_date); 
fbi_age=(date_surv_reported_date-birth_date)/365;
*age_beginstudy= ;   /* for the exposed group we reported fbi_age. if we want t oreport the age at the begining of the study as we did for unexposed group we will loose, peobably, many cases because they  */
if fbi_age<1      then fbi_age_grp=1; 
if 1<=fbi_age<5   then fbi_age_grp=2;
if 5<=fbi_age<10  then fbi_age_grp=3;
if 10<=fbi_age<15 then fbi_age_grp=4;
if 15<=fbi_age<20 then fbi_age_grp=5;
if 20<=fbi_age<25 then fbi_age_grp=6;
if 25<=fbi_age<30 then fbi_age_grp=7;
if 30<=fbi_age<40 then fbi_age_grp=8;
if 40<=fbi_age<60 then fbi_age_grp=9;
if 60<=fbi_age    then fbi_age_grp=10;
/*  introducing ONSET date     */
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
*if onset_year in (2005,2006,2007,2008,2009,2010,2011,2012,2013,2014);
run; 

/*proc sql; create table pano_temp2_temp as select * from pano_temp2 where studyid not in (select studyid from pano_temp2 where onset_year=2004);
quit;*/
data pano_temp2_temp;
set pano_temp2;
if onset_year ne 2004;
n=_n_;
run;
 
data pano_temp2_temp2;
set pano_temp2_temp;
if n not in (16096,16097);
run;
proc sql;
select count (*) from pano_temp2_temp2;
quit;
proc sql;
select count (distinct studyid) from pano_temp2_temp2;
quit;
/* DATA Removed */
data removed;
set pano_temp2;
if onset_year eq 2004;
run;
data removed_temp;
set  pano_temp2_temp;
if n in (16096,16097);
run;

data removed2;
set removed removed_temp;
run;

proc sql;
select count (*) from removed2;
quit;
proc sql;
select count (distinct studyid) from removed2;
quit;


/* ######################################
                                             TEST  WHO have infection in 2004 
   ######################################                                            */

proc sql; create table test as select * from pano_temp2 where studyid  in (select studyid from pano_temp2 where onset_year=2004);
quit;
proc sql; select count (*) from test; quit; 

/* who had more than one infection. these people have at least one infection in 2004 but they may have other infections in the study period.  */
proc sql;
create table test2 as select studyid, date_surv_reported_date, surv_condition, onset_data_estimate,onset_year from test 
group by studyid 
having count(studyid) >1;
quit;
data test3;
set test2;
nrow=_n_;
run; 
/* THe rows of people that should be deleted from the data because their onset date is in 2004. these are rows of the individuas wo had other (or the same infection) 
in the study period too. */
proc sql; create table test4 as select * from test3 as a, test3 as b where 
(a.surv_condition=b.surv_condition and 
 a.onset_year=b.onset_year=2004);
 quit;
 /* people in TEST5 are those people who had both in 2004 and  sometime between 2005-14. The rows in 2005 are those in thestudy
 period and needs to be returned to the data except for one with Giardia that will be removed manualy.  */
proc sql; create table test5 as select * from test3 where nrow not in (select nrow from test4);
quit; 
/*  I m removin this person manually and then I will do it automatically WWWWWWWWWWWWWWOOOOOOOOORRRRRRKkkkkkkk  */ 
proc sql; create table test6 as select * from test5 where nrow not in (7,8);
quit;

data pano_temp2a;
set pano_temp2_temp test6;
run;

proc sql; select count (distinct studyid) from pano_temp2a; quit; 
proc sql; select count (*) from pano_temp2a; quit; 

/* how many infections have deleted because the onset date was in 2004 : the response is test-test6*/
proc sql; select count (*) from test; quit; 
proc sql; select count (*) from test6; quit; 
data removed_2;
set test test6;
run;
 

/* 110 infections have removed from howm many persons */
proc sql; select count (distinct studyid) from test; quit; 
proc sql; select count (distinct studyid) from test6; quit; 

/*         END  TEST   */


/*   ###################################################

               SUPPLEMENTARY TABLE S-3      FIRST COLUMN */
data supplA2;
set pan.pano_original_temp1;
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
onset_year=year(onset_data_estimate); 
run; 
proc freq data=supplA2 ;
tables surv_condition;
run; 
proc freq data=removed2;
tables surv_condition;
run; 


/*   #######################################################           */


/* #######################  */
proc format ;
value age_grpf
1="<1 y"
2="1-4"
3="5-9"
4="10-14"
5="15-19"
6="20-24"
7="25-29"
8="30-39"
9="40-59"
10=">=60";
value age_grp2f
-1-0.99999999="<1 y"
1-4.999999999="1-4"
5-9.999999999="5-9"
10-14.9999999="10-14"
15-19.9999999="15-19"
20-24.9999999="20-24"
25-29.9999999="25-29"
30-39.9999999="30-39"
40-59.9999999="40-59"
60-120=">=60";
value HAf
1="Interior"
2="Fraser"
3="Vancouver Coastal"
4="Vancouver Island"
5="Northern";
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
'Salmonella Infection'='non-Ttyphoidal Salmonella'
'Shigella Infection'='Shigella'
'Typhoid Fever'='Typhoid Fever'
'Vibrio parahaemolyticus'='Vibrio'
'Yersinia infection'='Yersinia'
;
run;
/*  ##############################################    WOOOOOOOOOOOOOOORKKKKKKKKKKKKKKKK     HEpatitis A exclusianry period is life long correct this code*/
/* BEFORE CONTINUE, WE NEED TO SKIP THE SAME FBIs REPORTED WITHIN IMMUNITY PERIOD, including those reported at the same date.   */ 
/*proc sql ;
create table pan.pano_temp_flag2 as 
select n.* 
, case when exists ( select f.studyid from pano_temp2a f 
where (f.studyid=n.studyid and 
f.rownum<n.rownum and
f.surv_condition in ("Botulism", "Vibrio parahaemolyticus", "Shigella Infection","Campylobacter Infection","Salmonella Infection", "Yersinia infection",
                     "Escherichia coli Infection (shiga-toxigenic)",'Listeria Infection (invasive)',"Paratyphoid Fever","Typhoid Fever",
                     "Cryptosporidium Infection", "Cyclospora Infection","Hepatitis A") AND
f.surv_condition=n.surv_condition and 
f.date_surv_reported_date<=n.date_surv_reported_date and 
n.date_surv_reported_date-f.date_surv_reported_date<=90) OR ((f.studyid=n.studyid and 
f.rownum<n.rownum and
f.surv_condition in ("Giardia Infection") AND
f.surv_condition=n.surv_condition and 
f.date_surv_reported_date<=n.date_surv_reported_date and 
n.date_surv_reported_date-f.date_surv_reported_date<=730))) then 1 else 0 end as FLAG from pano_temp2a n; quit;  

/*  BASED on ONSET date    */
proc sort data=pano_temp2_temp2; by studyid onset_data_estimate; run; 
data pano_temp22;
set pano_temp2_temp2;
rownum_onset=_n_;  /*             VERYYYYYY IMPORTANT to redefine the rownum. if not you wiill miss some individuals in calculating the tie between inf because when they are sorted based on reported date they might not be identified a person with
  multiple infections in the time2_next  */
run; 
/*proc sql ;
create table pan.pano_temp_flag2_onset  as 
select n.* 
, case when exists ( select f.studyid from pano_temp22 f 
where (f.studyid=n.studyid and 
f.rownum_onset<n.rownum_onset and
f.surv_condition in ("Botulism", "Vibrio parahaemolyticus", "Shigella Infection","Campylobacter Infection","Salmonella Infection", "Yersinia infection",
                     "Escherichia coli Infection (shiga-toxigenic)",'Listeria Infection (invasive)',"Paratyphoid Fever","Typhoid Fever",
                     "Cryptosporidium Infection", "Cyclospora Infection","Hepatitis A") AND
f.surv_condition=n.surv_condition and 
f.onset_data_estimate<=n.onset_data_estimate and 
n.onset_data_estimate-f.onset_data_estimate<=90) OR ((f.studyid=n.studyid and 
f.rownum_onset<n.rownum_onset and
f.surv_condition in ("Giardia Infection") AND
f.surv_condition=n.surv_condition and 
f.onset_data_estimate<=n.onset_data_estimate and 
n.onset_data_estimate-f.onset_data_estimate<=730))) then 1 else 0 end as FLAG from pano_temp22 n; quit;  

/* Number of individuals who had removed rows */

/*    Number of non-incident infections   Text and Table Supplementary A.1               */
proc sql ;
select count(*) from pan.pano_temp_flag2_onset as sample where flag=1;
quit ;
/* NUMBER OF individuals with removed records  */
proc sql ;
select count(distinct studyid) as sample from pan.pano_temp_flag2_onset where studyid in ( select studyid from pan.pano_temp_flag2_onset where flag=1);
quit ;
data removed_nonincident ;
set pan.pano_temp_flag2_onset;
if flag=1;
run; 
proc freq data=removed_nonincident;
tables surv_condition;
run; 
proc sql ;
select count(distinct studyid) as sample from removed_nonincident where surv_condition="Giardia Infection" ;
quit ;
proc sql ;
select count(*) as sample from removed_nonincident where surv_condition="Giardia Infection" ;
quit ;

proc freq data=pan.pano_temp_flag2_onset (where=(flag=0));
tables surv_condition;
run; 
proc sql ; select count(distinct studyid) from pan.pano_temp_flag2_onset where (flag=0 );
quit;

proc sql; create table explor1 as select * from removed 
group by studyid 
having count(studyid)>1;
quit;


proc sql; select count(distinct studyid) from removed where surv_condition="Giardia Infection";
quit; 

proc sql; select count(distinct studyid) from removed where surv_condition ne "Giardia Infection";
quit; 
proc sort data=removed; by studyid; run; 
data removed_freq;
set removed;
by studyid;
if first.studyid;
run; 
proc freq data=removed_freq;
tables sex;
run; 
proc means data=removed_freq n meadian mean qrange;
var onset_age;
run; 

/*         DESCRIPTION OF AGE AND SEX OF INDIVIDUALS WITH INCOMPLETE REGISTRY DATA WHO WERE REMOVED FROM THE ANALYSIS (610 IND.) ARE TAKEN FROM FILE:
    "COMPARSION OF REGITRED_AND_NOT_17_10 , LINE 323)                         */


/* ############################## */
data panorama;
set pan.pano_temp_flag2_onset;
if flag=0;
*format onset_data_estimate mmddyy8.;
tot_reg_days=sum(of daysreg_05-daysreg_14);
onset_year=year(onset_data_estimate);
*if onset_year in (2005,2006,2007,2008,2009,2010,2011,2012,2013,2014);
run;
/*  Final number of exposed individuals   */
proc sql; select count (distinct studyid) from panorama; quit; 
proc sql; select count (*) from panorama; quit; 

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
proc sort data=panorama3; by studyid onset_data_estimate; run; 
/*   FU and  DEMOGRAPHCS of exposed     */
data panorama_freq;
set panorama3;
by studyid;
if first.studyid;
run; 
/*      Table 1 ages          */
proc freq data=panorama;
tables sex onset_age HA;
format onset_age  age_grp2f.;
run; 
proc means data=panorama_freq n median mean qrange std sum min max ;
var tot_reg_days onset_age ;
run; 
proc means data=panorama_freq median min max ;
class surv_condition;
var onset_age ;
run; 
proc freq data=panorama_freq;
tables sex;
run; 
PROC FREQ DATA=PANORAMA3 ; 
TABLES SURV_CONDITION;
RUN; 

/*  SUPPLEMENTARY TABLE A.4    */
PROC FREQ DATA=PANORAMA3 (WHERE=(YEARS=2005)); 
TABLES SURV_CONDITION;
RUN; 
data Panorama3;
set panorama3;
onset_month=month(onset_data_estimate);
run;

PROC FREQ DATA=PANORAMA3 (WHERE=(YEARS IN (2005) and onset_month<4)); 
TABLES SURV_CONDITION;
RUN; 
proc means data=panorama3 median min max maxec=1;
class surv_condition;
var onset_age ;
run;

/*  TIME TO NEXT FBI, REGRDLESS OF THE SAME OR NOT  */
proc sort data=panorama3;
 by studyid date_surv_reported_date;
 run; 
/*PROC SQL; CREATE TABLE time2_next AS 
SELECT f.* , n.date_surv_reported_date as next_date,n.surv_condition as next_fbi, n.date_surv_reported_date-F.date_surv_reported_date AS TIME2_NEXTFBI
FROM panorama3 F, panorama3 N
WHERE F.STUDYID=N.STUDYID AND   F.date_surv_reported_date<=n.date_surv_reported_date AND F.ROWNUM<N.ROWNUM; 
/* AND  NOT EXISTS (SELECT B.date_surv_reported_date FROM panorama3 B  
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date )
			; this removed part removes times between reports if they are not in a row (adjacent subsequent reports). */
QUIT; */;
/*  BASED on the symptom ONSET date   */
PROC SQL; CREATE TABLE time2_next_onset AS 
SELECT f.* , n.onset_data_estimate as next_date,n.surv_condition as next_fbi, n.onset_data_estimate-F.onset_data_estimate AS TIME2_NEXTFBI_onset
FROM panorama3 F, panorama3 N
WHERE F.STUDYID=N.STUDYID AND   F.onset_data_estimate<=n.onset_data_estimate AND F.ROWNUM_ONSET<N.ROWNUM_ONSET; 
/* AND  NOT EXISTS (SELECT B.date_surv_reported_date FROM panorama3 B  
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date )
			; this removed part removes times between reports if they are not in a row (adjacent subsequent reports). */
QUIT; 
proc sql; select count(distinct studyid)from time2_next_onset where TIME2_NEXTFBI_onset=0;
quit;
proc sql; 
create table test as select * from time2_next_onset where surv_condition="Hepatitis A";
quit;

/*  Time to next the same FBI*/ 
/*PROC SQL; CREATE TABLE time2next_same_fbi AS 
SELECT f.* , n.date_surv_reported_date, n.date_surv_reported_date-F.date_surv_reported_date AS TIME2_SAMEFBI
FROM panorama3 F, panorama3 N
WHERE F.STUDYID=N.STUDYID AND F.SURV_CONDITION=N.SURV_CONDITION AND F.date_surv_reported_date<=n.date_surv_reported_date AND F.ROWNUM<N.ROWNUM ; /*AND
NOT EXISTS (SELECT B.date_surv_reported_date FROM panorama3 B 
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date AND
			B.SURV_CONDITION=F.SURV_CONDITION)
			; */
QUIT; */;

/*  Time to next the same FBI based on the estimate of symptom onset date*/ 
PROC SQL; CREATE TABLE time2next_same_fbi_onset AS 
SELECT f.* , n.onset_data_estimate, n.onset_data_estimate-F.onset_data_estimate AS TIME2_SAMEFBI_onset
FROM panorama3 F, panorama3 N
WHERE F.STUDYID=N.STUDYID AND F.SURV_CONDITION=N.SURV_CONDITION AND F.onset_data_estimate<n.onset_data_estimate AND F.ROWNUM_onset<N.ROWNUM_onset ; /*AND
NOT EXISTS (SELECT B.date_surv_reported_date FROM panorama3 B 
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date AND
			B.SURV_CONDITION=F.SURV_CONDITION)
			; */
QUIT; 
/*  ################################      */
/*  TIME TO NEXT FBI, REGRDLESS OF THE SAME OR NOT  only SUBSEQUENT infections */
PROC SQL; CREATE TABLE pan.time2_next_subseq AS 
SELECT f.* , n.date_surv_reported_date as next_date,n.surv_condition as next_fbi, n.date_surv_reported_date-F.date_surv_reported_date AS TIME2_NEXTFBI
FROM panorama3 F, panorama3 N
WHERE F.STUDYID=N.STUDYID AND   F.date_surv_reported_date<=n.date_surv_reported_date AND F.ROWNUM<N.ROWNUM 
 AND  NOT EXISTS (SELECT B.date_surv_reported_date FROM panorama3 B  
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date )
			; /*this removed part removes times between reports if they are not in a row (adjacent subsequent reports). */
QUIT; 

data time2next_same_fbi_subseq;
set time2next_same_fbi_subseq;
drop daysreg_05-daysreg_14;
run; 

/*  */

/*         these graphs and data are before removing nonincident          */
/*  Time to next the same FBI*/ 
PROC SQL; CREATE TABLE time2next_same_fbi_subseq_noninc AS 
SELECT f.* , n.onset_data_estimate as next__date, n.surv_condition as next_fbi, n.onset_data_estimate-F.onset_data_estimate AS TIME2_SAMEFBI
FROM pano_temp22 F, pano_temp22 N
WHERE F.STUDYID=N.STUDYID AND F.SURV_CONDITION=N.SURV_CONDITION AND F.onset_data_estimate<=n.onset_data_estimate AND F.ROWNUM_onset<N.ROWNUM_onset  AND
NOT EXISTS (SELECT B.onset_data_estimate FROM pano_temp22 B 
            WHERE B.STUDYID=F.STUDYID AND
            B.onset_data_estimate>F.onset_data_estimate AND B.onset_data_estimate< N.onset_data_estimate AND
			B.SURV_CONDITION=F.SURV_CONDITION)
			; 
QUIT; 
data  time2next_same_fbi_subseq_noninc ;
set time2next_same_fbi_subseq_noninc;
label time2_samefbi="Time (each bin 30 days)";
run; 
title "Distribution of timproc freq data=time2next_same_fbi_subseq_noninc;
tables surv_condition;
run; 
e to next Non-typhoid Salmonella ";
proc sgplot data=time2next_same_fbi_subseq_noninc;
title "Non-typhoidal Salmonella spp";
where surv_condition="Salmonella Infection" and TIME2_SAMEFBI<365;
histogram TIME2_SAMEFBI /binwidth=30 binstart=15;
xaxis label="Time to next Salmonella (each bin 30 days)" values=(0 to 365 by 30);
run; 
title "Distribution of time to next Campyobacter";
proc sgplot data=time2next_same_fbi_subseq_noninc;
title "Campylobacter";
where surv_condition="Campylobacter Infection" and TIME2_SAMEFBI<365;
histogram TIME2_SAMEFBI /binwidth=30 binstart=15;
xaxis label="Time to next Campylobacter (each bin 30 days)" values=(0 to 365 by 30);
run; 
title "Distribution of time to next Giardia";
proc sgplot data=time2next_same_fbi_subseq_noninc;
title "Giardia";
where surv_condition="Giardia Infection" and TIME2_SAMEFBI<1800;
histogram TIME2_SAMEFBI /binwidth=180 binstart=15;
xaxis label="Time to next Giardia (each bin 180 days)";
run; 
title "Distribution of time to next Shigella";
proc sgplot data=time2next_same_fbi_subseq_noninc;
title 'Shigella';
where surv_condition="Shigella Infection" and TIME2_SAMEFBI<365;
histogram TIME2_SAMEFBI /binwidth=30 binstart=15;
xaxis label="Time to next Shigella (each bin 30 days)" values=(0 to 365 by 30);
run; 
odstitle="Time to next Non-typhoidal Salmonella";
proc sgplot data=time2next_same_fbi_subseq_noninc;
title "Yersinia";
where surv_condition="Yersinia infection" and TIME2_SAMEFBI<365;
histogram TIME2_SAMEFBI /binwidth=30 binstart=15 ;
xaxis label="Time to next Yersinia (each bin 90 days)" values=(0 to 365 by 30);
run; 




PROC univariate DATA=time2next_same_fbi_subseq_noninc noprint ; 
*class surv_condition;
where surv_condition="Salmonella Infection" and TIME2_SAMEFBI<760;
VAR TIME2_SAMEFBI ;
histogram TIME2_SAMEFBI / vscale=percent nrows=1 ncols=1  endpoints=(0 to 760 by 30)   odstitle="Time to next Non-typhoidal Salmonella" vaxisLabel="Percent";* midpoints=15 to 365 by 30 *endpoints=(0 to 1825 by 30); *  ;*endpoints=(-1200 to 1200 by 90);
title " ";

label TIME="Time between Vibrio reports and other FBIs report";
RUN; 


PROC univariate DATA=time2next_AKI_orig ; 
title "Relative frequency of AKI reoccurance within 5 years from previous AKI";
where time2_same_seq<1825; 
VAR time2_same_seq ;
histogram time2_same_seq /   endpoints=(0 to 365 by 30) odstitle="Relative frequency of AKI reoccurance within 5 years from previous AKI";
title " ";
label time2_same_seq="Time between two subsequent AKI (each bin represents 30 days)";
RUN;


/*          ########################                              */



/*   MULTIPLE INFECTIONS */ 
proc sql;
create table single as
select * from panorama3
group by studyid 
having count(studyid)=1;
quit; 
proc sql ;
select count (distinct studyid) from single as sample;
quit;  

proc freq data=single;
tables sex;
run;
proc means data=single median mean qrange;
var onset_age;
run; 
proc sql;
create table MULTIPLE as
select * from panorama3
group by studyid 
having count(studyid)>1;
quit; 
proc sql ;
select count (distinct studyid) from MULTIPLE as sample;
quit;  
proc sql ;
select count (*) from MULTIPLE as sample;
quit;  

/*  CHaracteristics of individuals with multiple  */
proc sort data= multiple ;
by studyid onset_date_estimate ;
run; 
data multiple_freq;
set multiple;
by studyid;
if first.studyid;
run; 
proc freq data=multiple_freq;
tables sex ;
run; 
proc means data=multiple_freq median qrange;
var onset_age;
run; 
/*  */
proc sql ;
create table double as 
select * from panorama3 
group by studyid
having count(studyid)=2 ;
quit;
proc sql ;
select count(distinct studyid) from double; Quit;

proc means data=double median min max qrange;
var onset_age ;
run; 
proc freq data=double;
tables sex;
run;


proc sql ;
create table triple as 
select * from panorama3 
group by studyid
having (count(studyid)=3) ;
quit;
proc sql ;
select count(distinct studyid) from triple; Quit;
proc sql ;
create table quadruple as 
select * from panorama3 
group by studyid
having (count(studyid)=4) ;
quit;
proc sql ;
select count(distinct studyid) from quadruple; Quit;
proc sql ;
create table quintuple as 
select * from panorama3 
group by studyid
having (count(studyid)=5) ;
quit;
proc sql ;
select count(distinct studyid) from quintuple; Quit;
/*%macro double_pattern; /*              work how to make it in a loop for all FBIs
looping or using array within Proc sql 
*/ 
/*  Table 3 of the incidence paper:  co-infections for those with only two reports. here, we are working on individuals,instead of reports            */
proc sql; create table temp_f as 
select * from double where studyid in (select studyid from double where surv_condition="Campylobacter Infection");
run; 
proc freq data=temp_f;
tables surv_condition/out=tout;
run; 
/* this part of code is just for creating a macro to do the above code for all FBIs and creating one file for all frequencies.  */
proc format ;
value survf
1='Botulism' 
2='Campylobacter Infection'  
3='Cryptosporidium Infection' 
4='Cyclospora Infection'  
5='Escherichia coli Infection (shiga-toxigenic)'  
6='Giardia Infection' 
7='Hepatitis A'  
8='Listeria Infection (invasive)'  
9='Paratyphoid Fever'  
10='Salmonella Infection'  
11='Shigella Infection'  
12='Typhoid Fever'  
13='Vibrio parahaemolyticus'  
14='Yersinia infection'; 
run;

/* TABLE  4 */
PROC SQL; CREATE TABLE time2_next_onset AS 
SELECT f.* , n.onset_data_estimate as next_date,n.surv_condition as next_fbi, n.onset_data_estimate-F.onset_data_estimate AS TIME2_NEXTFBI_onset
FROM panorama3 F, panorama3 N
WHERE F.STUDYID=N.STUDYID AND   F.onset_data_estimate<=n.onset_data_estimate AND F.ROWNUM_ONSET<N.ROWNUM_ONSET; 
/* AND  NOT EXISTS (SELECT B.date_surv_reported_date FROM panorama3 B  
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date )
			; this removed part removes times between reports if they are not in a row (adjacent subsequent reports). */
QUIT; 


proc sql ;
create table all_dif_multiple as 
select * from multiple  
group by studyid
having count(distinct surv_condition)=count(*) 
; quit;

proc sql;
create table t as select * from time2_next_onset where studyid in (select studyid from all_dif_multiple);
quit;

proc sql;
create table all_dif_sametime_temp as select * from t where TIME2_NEXTFBI_onset<31;
quit;
proc sql ;
select count(distinct studyid) from all_dif_sametime_temp; Quit;

proc sql;
create table all_dif_diftime_temp as select * from t where TIME2_NEXTFBI_onset>30;
quit;
proc sql ;
select count(distinct studyid) from all_dif_diftime_temp; Quit;
/* test */
/* there are some people who are in both. these are the people with who had at the same time infections (<31 days) and also had other(s) in >30 days from the previous ones. 
So, these are all have at least three infections*/
proc sql;
create table common as select * from all_dif_diftime_temp where studyid in (select studyid from all_dif_sametime_temp);
quit;
proc sql ;
select count(distinct studyid) from common; Quit;

/* Lets take them out from  */
proc sql;
create table all_dif_sametime as select * from all_dif_sametime_temp where studyid not in (select studyid from common);
quit;
proc sql ;
select count(distinct studyid) from all_dif_sametime; Quit;

proc sql;
create table all_dif_diftime as select * from all_dif_diftime_temp where studyid not in (select studyid from common);
quit;
proc sql ;
select count(distinct studyid) from all_dif_diftime; Quit;
/* ALL the same  */
proc sql ;
create table all_same_multiple as 
select * from multiple  
group by studyid
having count(distinct surv_condition)=1 
; quit;
proc sql ;
select count(distinct studyid) from all_same_multiple; Quit;

/* MIX pattern */
proc sql;
create table mix_pat as select * from multiple where studyid not in (select studyid from all_dif_sametime) and studyid not in (select studyid from all_dif_diftime)
                                                 and studyid not in (select studyid from all_same_multiple)  ;
quit;
proc sql ;
select count(distinct studyid) from mix_pat; Quit;

proc sort data=mix_pat;
by studyid onset_data_estimate;
run;
data mix_pat_freq ;
set mix_pat;
by studyid;
if first.studyid;
run; 
proc means data=mix_pat_freq median qrange;
var onset_age;
run; 
proc freq data=mix_pat_freq;
tables sex;
run; 
proc format ;
value survf
1='Botulism' 
2='Campylobacter Infection'  
3='Cryptosporidium Infection' 
4='Cyclospora Infection'  
5='Escherichia coli Infection (shiga-toxigenic)'  
6='Giardia Infection' 
7='Hepatitis A'  
8='Listeria Infection (invasive)'  
9='Paratyphoid Fever'  
10='Salmonella Infection'  
11='Shigella Infection'  
12='Typhoid Fever'  
13='Vibrio parahaemolyticus'  
14='Yersinia infection'; 
run;


proc freq data=all_dif_diftime;
tables surv_condition*next_fbi;
run;

proc freq data=all_dif_sametime;
tables surv_condition*next_fbi;
run;

proc sql;
create table mix_pat_2 as select * from time2_next_onset where studyid not in (select studyid from all_dif_sametime) and studyid not in (select studyid from all_dif_diftime)
                                                 and studyid not in (select studyid from all_same_multiple)  ;
quit;
proc sql; select count (distinct studyid ) from mix_pat_2; quit; 
proc freq data=mix_pat_2;
tables surv_condition*next_fbi;
run;






/* END of code for TAble 4  */




/*  CHANGE SURV_CONDITION TO A NUMERIC VARIABLE. THIS MAKES CREATING SPECIFIC NAMES FOR EACH SURV_CONDITION MUCH EASIER */
/* IN group with MULTIPLE infections (Table 4 the upper part */
data temp_ff_overall;
set Multiple ;
if surv_condition='Botulism' then surv_condition2=1;else 
if surv_condition='Campylobacter Infection' then surv_condition2=2;else 
if surv_condition='Cryptosporidium Infection' then surv_condition2=3;else 
if surv_condition='Cyclospora Infection' then surv_condition2=4;else 
if surv_condition='Escherichia coli Infection (shiga-toxigenic)' then surv_condition2=5;else 
if surv_condition='Giardia Infection' then surv_condition2=6;else 
if surv_condition='Hepatitis A' then surv_condition2=7;else 
if surv_condition='Listeria Infection (invasive)' then surv_condition2=8;else 
if surv_condition='Paratyphoid Fever' then surv_condition2=9;else 
if surv_condition='Salmonella Infection' then surv_condition2=10;else 
if surv_condition='Shigella Infection' then surv_condition2=11;else 
if surv_condition='Typhoid Fever' then surv_condition2=12;else 
if surv_condition='Vibrio parahaemolyticus' then surv_condition2=13;else 
if surv_condition='Yersinia infection' then surv_condition2=14; 
run;  
%macro inff_overall (fbi);
proc sql; create table temp_f2_overall_&fbi as 
select * from temp_ff_overall where studyid in (select studyid from temp_ff_overall where surv_condition2=&fbi);
quit; 
proc freq data=temp_f2_overall_&fbi;
tables surv_condition2/out=tout_overall;
format surv_condition2 survf.;
run; 
data tout_overall_&fbi;
set tout_overall;
fbi_n=&fbi;
run; 
%mend; 
%inff_overall(10);


/* IN group with DOUBLE infections (Table 4 the lower part */

%macro inff (fbi);
proc sql; create table temp_f2_&fbi as 
select * from temp_ff where studyid in (select studyid from temp_ff where surv_condition2=&fbi);
quit; 
proc freq data=temp_f2_&fbi;
tables surv_condition2/out=tout;
format surv_condition2 survf.;
run; 
data tout_&fbi;
set tout;
fbi_n=&fbi;
run; 
%mend; 
%macro testt(fbilist);
%local i;
%do i=1 %to 14;
%let fbi&i=%scan(&fbilist, &i);
 %inff(&&fbi&i);
 %end;
 
 data all_coinf;
 set 
    %do i=1 %to 14;
    tout_&i
	%end; 
 ; 
 run;
 %mend testt;
 %testt(1 2 3 4 5 6 7 8 9 10 11 12 13 14);
 %testt(2);


/*     ############################################             */

/* Table 3 of the incidence paper: the same infections among double reporteds*/
%macro coinf_same (fbi);
proc sql ;
create table all_same_given&fbi as 
select * from temp_ff
group by studyid
having (count(studyid)>1 and count(distinct surv_condition2)=1 and surv_condition2=&fbi);
quit;
proc sql ;
select count(distinct studyid) as sampl_&fbi from all_same_given&fbi; 
Quit;
%mend coinf_same;
%coinf_same (3);

%macro coinf_same2(fbilist);
%local i;
%do i=1 %to 14;
%let fbi&i=%scan(&fbilist, &i);
%coinf_same(&&fbi&i);
%end;
run;
%mend coinf_same2;
%coinf_same2(1 2 3 4 5 6 7 8 9 10 11 12 13 14);
/*  */
proc freq data =double ;
tables surv_condition*report_order_perperson;
run; 
/*        */
/*  Times to next FBIs among double group      */
proc sql; create table temp_time2 as 
select * from pan.time2_next where studyid in (select studyid from double)and time2_nextfbi=0 ;
quit; 
proc sql ;
select count(distinct studyid) from temp_time2; Quit;
/* Based on Onset date  */
proc sql; create table temp_time2_onset as 
select * from time2_next_onset where studyid in (select studyid from double)and time2_nextfbi_onset=0 ;
quit; 
proc sql; create table temp_time2_onset as 
select * from time2_next_onset where studyid in (select studyid from double) and time2_nextfbi_onset<31;
quit; 

proc sql ;
select count(distinct studyid) from temp_time2_onset; Quit;
/* #########################################
get the number of coninfections at the same day   */  /* WOOOOOOOOOOOOOOOOOOOOOOrk how to get it eaiser without hand calulation  */
proc freq data=temp_time2_onset;tables surv_condition*next_fbi/nopercent nocol norow; run; 

/*  co-infections at the same day among triple group      */
proc sql; create table temp_time3 as   /* this includes those with ony two at the same timeand the other one at another date */
select * from pan.time2_next where studyid in (select studyid from triple time2_nextfbi=0 ;
quit; 
proc sql; create table test as select * from temp_time3 
group by studyid
having count(studyid)=3;
quit; 
proc sql ;
select count(distinct studyid) from temp_time3 ; Quit;

/* NUmber of individuals with all different infections  */
proc sql ;
create table all_dif_multiple as 
select * from multiple  
group by studyid
having count(distinct surv_condition)=count(*) 
; quit;
proc sql ;
select count(distinct studyid) from all_dif_multiple; Quit;
proc sql;
create table double_dif as select * from all_dif_multiple
group by studyid 
having count(studyid)=2;
quit; 
proc sql ;
select count(distinct studyid) from double_dif; Quit;

proc sql;
create table triple_dif as select * from all_dif_multiple
group by studyid 
having count(studyid)=3;
quit; 
proc sql ;
select count(distinct studyid) from triple_dif; Quit;
proc sql;
create table quadruple_dif as select * from all_dif_multiple
group by studyid 
having count(studyid)=4;
quit; 
proc sql ;
select count(distinct studyid) from quadruple_dif; Quit;
/* This table includes those individuals who have two fbi on the same day but the third in nother day. We don't this table for the results of Paper 1.
So, need to change to get those who have all their FBIs at the same day.   */
/*  TIME TO NEXT FBI, REGRDLESS OF THE SAME OR NOT  only SUBSEQUENT infections */
PROC SQL; CREATE TABLE pan.time2_next_subseq AS 
SELECT f.* , n.date_surv_reported_date as next_date,n.surv_condition as next_fbi, n.date_surv_reported_date-F.date_surv_reported_date AS TIME2_NEXTFBI
FROM panorama3 F, panorama3 N
WHERE F.STUDYID=N.STUDYID AND   F.date_surv_reported_date<=n.date_surv_reported_date AND F.ROWNUM<N.ROWNUM 
 AND  NOT EXISTS (SELECT B.date_surv_reported_date FROM panorama3 B  
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date<= N.date_surv_reported_date and F.ROWNUM<N.ROWNUM )
			; /*this removed part removes times between reports if they are not in a row (adjacent subsequent reports). */
QUIT; 
proc sql; create table temp_time2 as 
select * from pan.time2_next where studyid in (select studyid from double_dif)and time2_nextfbi<31 ;
quit; 
proc sql ;
select count(distinct studyid) from temp_time2; Quit;
proc sql ;
select count(distinct studyid) from pan.time2_next_subseq; Quit;

proc freq data=temp_time2;tables surv_condition*next_fbi;
run ;
proc sql; create table temp_time3 as 
select * from pan.time2_next where studyid in (select studyid from triple_dif)and time2_nextfbi=0 
group by studyid 
having count(studyid)=3;  /* this means that these people had 3 rows which is esential fro those that have three at the same day. otherwise we will have mix patterns people like the two bellow */
quit; 
proc sql ;
select count(distinct studyid) from temp_time3; Quit;
proc freq data=temp_time3;tables surv_condition*next_fbi;
run ;

proc sql; create table temp_time4 as 
select * from pan.time2_next where studyid in (select studyid from quadruple_dif)and time2_nextfbi=0 
group by studyid 
having count(studyid)=6;  /* this means that these people had 3 rows which is esential fro those that have three at the same day. otherwise we will have mix patterns people like the two bellow */
quit; 
proc sql ;
select count(distinct studyid) from temp_time4; Quit;
/*  to make sure groups are distinct */
proc sql ;select studyid from temp_time3 where studyid in (select studyid from temp_time2); quit; 
/* put them together for age and gender dist. */
data all_dif_sameday_des;
set temp_time2 temp_time3 temp_time4;
run;
proc sort data=all_dif_sameday_des ;by studyid onset_data_estimate; run; 
data all_dif_sameday_des_freq ;
set all_dif_sameday_des;
by studyid;
if first.studyid;
run; 
proc freq data=all_dif_sameday_des_freq;
tables sex;
run; 
proc means data=all_dif_sameday_des_freq n median qrange ;
var onset_age;
run; 


/*         PATTERN 2 ALL DIFFERENT AND DIFFERENT DAYS           */
/* OVERALL  */
proc sql; create table temp_time22 as 
select * from pan.time2_next_onset where  time2_nextfbi>30 ;
quit; 
proc sql ;
select count(distinct studyid) from temp_time22; Quit;
proc freq data=temp_time22;tables surv_condition*next_fbi;
run ;

/* Double people */

proc sql; create table temp_time22 as 
select * from pan.time2_next where studyid in (select studyid from double_dif)and time2_nextfbi>30 ;
quit; 
proc sql ;
select count(distinct studyid) from temp_time22; Quit;
proc freq data=temp_time22;tables surv_condition*next_fbi;
run ;
proc sql; create table temp_time32 as 
select * from pan.time2_next where studyid in (select studyid from triple_dif)and time2_nextfbi ne 0 
group by studyid 
having count(studyid)=3;  /* this means that these people had 3 rows which is esential fro those that have three at the same day. otherwise we will have mix patterns people like the two bellow */
quit; 
proc sql ;
select count(distinct studyid) from temp_time32; Quit;
proc freq data=temp_time32;tables surv_condition*next_fbi;
run ;

proc sql; create table temp_time42 as 
select * from pan.time2_next where studyid in (select studyid from quadruple_dif)and time2_nextfbi ne 0 
group by studyid 
having count(studyid)=6;  /* this means that these people had 3 rows which is esential fro those that have three at the same day. otherwise we will have mix patterns people like the two bellow */
quit; 
proc sql ;
select count(distinct studyid) from temp_time42; Quit;
proc sql; create table temp_time52 as 
select * from pan.time2_next where studyid in (select studyid from quadruple_dif)and time2_nextfbi ne 0 
group by studyid 
having count(studyid)>8;  /* this means that these people had 3 rows which is esential fro those that have three at the same day. otherwise we will have mix patterns people like the two bellow */
quit; 
proc sql ;
select count(distinct studyid) from temp_time52; Quit;
/* put them together for age and gender dist. */
data all_dif_sameday_des2;
set temp_time22 temp_time32 temp_time42;
run;
proc sort data=all_dif_sameday_des2 ;by by studyid onset_data_estimate; run; 
data all_dif_sameday_des2_freq ;
set all_dif_sameday_des2;
by studyid;
if first.studyid;
run; 
proc freq data=all_dif_sameday_des2_freq;
tables sex;
run; 
proc means data=all_dif_sameday_des2_freq n median qrange ;
var onset_age;
run; 

/*   Pattern 3: all different but two on the same day  **                 */
data mix_diff; set all_dif_sameday_des all_dif_sameday_des2; run; 
proc sql; create table mix_diff2 as select * from all_dif_multiple where studyid not in (select studyid from mix_diff); quit; 
proc sql; select count(distinct studyid) from mix_diff2; quit; 
proc sql; create table test13 as select * from mix_diff2
group by studyid 
having count(studyid)=3;
run; 
proc sort data=mix_diff2 ;by by studyid onset_data_estimate; run; 
data mix_diff2_freq ;
set mix_diff2;
by studyid;
if first.studyid;
run; 
proc freq data=mix_diff2_freq ;
tables sex;
run; 
proc means data=mix_diff2_freq n median qrange ;
var onset_age;
run; 

/* PATTERN 3 : All the same   */
proc sql ;
create table all_same_inf2 as 
select * from double  
group by studyid
having count(distinct surv_condition)=1; 
quit;
proc sql ;
select count(distinct studyid) from all_same_inf2; Quit;

proc sql ;
create table all_same_inf3 as 
select * from triple  
group by studyid
having count(distinct surv_condition)=1; 
quit;
proc sql ;
select count(distinct studyid) from all_same_inf3; Quit;

proc sql ;
create table all_same_inf4 as 
select * from Quadruple  
group by studyid
having count(distinct surv_condition)=1; 
quit;
proc sql ;
select count(distinct studyid) from all_same_inf4; Quit;
data all_same;
set all_same_inf2 all_same_inf3 all_same_inf4;
run; 
proc sort data=all_same; by by studyid onset_data_estimate; run; 
data all_same_freq ;set all_same; by studyid ; if first.studyid ; run; 
proc freq data=all_same_freq ;
tables surv_condition sex;
run; 
proc means data=all_same_freq n median qrange ;
var onset_age;
run; 
proc means data=all_same n median qrange ;
class surv_condition; 
var onset_age;
run; 



/*  PATTERN 4 mix   */
/*  Time to next the same FBI*/ 
PROC SQL; CREATE TABLE time2next_same_fbi_subseq AS 
SELECT f.* , n.date_surv_reported_date as next_date, n.date_surv_reported_date-F.date_surv_reported_date AS TIME2_SAMEFBI
FROM panorama3 F, panorama3 N
WHERE F.STUDYID=N.STUDYID AND F.SURV_CONDITION=N.SURV_CONDITION AND F.date_surv_reported_date<=n.date_surv_reported_date AND F.ROWNUM<N.ROWNUM  AND
NOT EXISTS (SELECT B.date_surv_reported_date FROM panorama3 B 
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date AND
			B.SURV_CONDITION=F.SURV_CONDITION)
			; 
QUIT; 
proc means data=time2next_same_fbi_subseq n median qrange ; 
class surv_condition; 
var TIME2_SAMEFBI;
run; 

proc sql; create table mix_pat3 as 
select * from triple where studyid not in (select studyid from triple_dif ) and 
                           studyid not in (select studyid from all_same_inf3 ) ;
quit; 
proc sql; select count(distinct studyid ) from mix_pat3; quit; 

proc sql; create table mix_pat4 as 
select * from quadruple where studyid not in (select studyid from quadruple_dif ) and 
                           studyid not in (select studyid from all_same_inf4 ) ;
quit; 
proc sql; select count(distinct studyid ) from mix_pat4; quit; 

proc sql; create table mix_pat5 as 
select * from quintuple where studyid not in (select studyid from quadruple_dif ) and 
                           studyid not in (select studyid from all_same_inf4 ) ;
quit; 
proc sql; select count(distinct studyid ) from mix_pat5; quit; 

data mix_pat;
set mix_pat3 mix_pat4 quintuple;
run;
proc sort data=mix_pat;by by studyid onset_data_estimate; run ;
proc sql; select count(distinct studyid) from double; quit; 
data mix_pat_freq;
set mix_pat;
by studyid;
if first.studyid;
run; 
proc freq data=mix_pat_freq;
tables sex;
run; 
proc means data=mix_pat_freq n median qrange ;
var onset_age;
run; 

/*   ########         */

proc sql; create table temp_time3 as 
select * from pan.time2_next where studyid in (select studyid from triple)and time2_nextfbi=0 ;
quit; 
proc sql ;
select count(distinct studyid) from temp_time3; Quit;
proc sql; create table temp_time4 as 
select * from pan.time2_next where studyid in (select studyid from quadruple)and time2_nextfbi=0 ;
quit; 
proc sql ;
select distinct count(distinct studyid) from temp_time4; Quit;
proc sql; create table temp_time5 as 
select * from pan.time2_next where studyid in (select studyid from quintuple)and time2_nextfbi=0 ;
quit; 
proc sql ;
select distinct count(distinct studyid) from temp_time5; Quit;

/* multiple infections WITH ALL DIFFERENT   */
/* GET SEPERATE FILES */
%MACRO ALL_DIFF (START,GAPDAYS);
proc sql ;
create table all_dif_inf as 
select * from panorama3 
group by studyid
having (count(studyid)>1 and count(distinct surv_condition)=count(*) and &start<=max(date_surv_reported_date)-min(date_surv_reported_date)<=&gapdays )
/* time frame in case we need to specify time window  */ 
; quit;
proc sql ;
select distinct count(distinct studyid) from all_dif_inf; Quit;
%mend;
%all_diff (0,5000);  

/* MULTIPLE INFECTIONS WITH ALL EQUALL INFECTIONS. NOTE THAT WE REMMOVED THE REPETETIVE THE SAME FBIS WITHIN 90 DAYS AND KEPT ONLY THE FIRST ONE */
%macro same_dis_time (start, gapdays);
proc sql ;
create table all_same_inf as 
select * from panorama3
group by studyid
having (count(studyid)>1 and count(distinct surv_condition)=1 and &start<=max(date_surv_reported_date)-min(date_surv_reported_date)<=&gapdays  )
; quit;
proc sql ;
select distinct count(distinct studyid) from all_same_inf; Quit;
%MEND ;
%same_dis_time (0,5000);   
proc sort data=all_same_inf; by studyid date_surv_reported_date; run; 
data all_same_inf_freq;
set all_same_inf;
by studyid ;
if first.studyid;
run; 
proc freq data=all_same_inf_freq ;
tables sex surv_condition;
run; 
proc means data=all_same_inf_freq median qrange;
var fbi_age;
run; 

proc sql; create table all_same_inf_2i as
select * from all_same_inf 
group by studyid 
having count(studyid)=2;
quit; 
 proc sql ;
select distinct count(distinct studyid) from all_same_inf_2i; Quit;
data all_same_inf_2i_freq ;
set all_same_inf_2i;
by studyid ;
if first.studyid;
run; 
proc freq data=all_same_inf_2i_freq;
tables surv_condition sex;
run; 
proc means data=all_same_inf_2i_freq n mean median qrange ;
var onset_age;
run; 

proc sql; create table all_same_inf_3i as
select * from all_same_inf 
group by studyid 
having count(studyid)=3;
quit; 
 proc sql ;
select distinct count(distinct studyid) from all_same_inf_3i; Quit;
proc freq data=all_same_inf_3i;
tables surv_condition;
run; 
proc sql; create table all_same_inf_4i as
select * from all_same_inf 
group by studyid 
having count(studyid)=4;
quit; 
 proc sql ;
select distinct count(distinct studyid) from all_same_inf_4i; Quit;
proc freq data=all_same_inf_4i;
tables surv_condition;
run; 

proc sql; create table all_same_inf_5i as
select * from all_same_inf 
group by studyid 
having count(studyid)=5;
quit; 
 proc sql ;
select distinct count(distinct studyid) from all_same_inf_5i; Quit;


/*  CASES WITH MULTIPLE MIXED PATTERNS OF INFECTIONS */  
/*    DIRECT WAY  */ 
%macro mix_pattern_time (start, gapdays);
proc sql ;
create table mix_pattern as 
select * from panorama3
group by studyid
having (count(studyid)>1 and 1<count(distinct surv_condition)<count(*) and &start<=max(date_surv_reported_date)-min(date_surv_reported_date)<=&gapdays  )
; quit;
proc sql ;
select distinct count(distinct studyid) from mix_pattern; Quit;
%MEND ;
%mix_pattern_time (0,5000); 



/* DESCRIPTIVES */

/* the frequesncy of FBIs */

proc template;
edit base.freq.onewaylist;
    edit frequency;
	     format=comma6.;
		 end; 
    edit CumFrequency;
	     format=comma6.;
		 end;
		 Edit Percent;
		 Format=5.1;
		 End;
		Edit CumPercent;
		Format=5.1;
		end;
		end;
		run; 
		ods path reset;
		ods path (prepend) work.template(update);
proc template;
define crosstabs base.freq.crosstabfreqs;
    cellvalue frequency rowpercent ;
	     define frequency ;
		 format=8.;
		 end;  
    define rowPercent;
		 Format=5.1;
		 End;
	end;
		run; 
		proc format ;
		picture pctfmt (round) other="0009.9%";
		run;
		proc template;
define crosstabs base.freq.crosstabfreqs;
    cellvalue frequency rowpercent ;
	     define frequency ;
		 format=8.;
		 end;  
    define rowPercent;
		 Format=pctfmt.;
		 End;
	end;
		run;
PROC FORMAT; 
value maskk 
1-4="1-4"
other=[comma8.];
value percentf
0<-<0.01=" " 
other=[percent9.111];
run;
ods rtf file="u:results\testt.rtf";
/* FREQUENCY PLOTS BY SEX */
data panorama3_freq;
set panorama3;
by studyid;
if first.studyid;
run; 
proc sgplot data=panorama3_freq;
vbar sex /datalabel stat=percent;
xaxistable sex /location=inside stat=freq; 
run; 
/*  */
proc sgplot data=panorama3;
vbar age_grp /datalabel stat=percent;
xaxistable age_grp /location=inside stat=freq; 
run; 
proc sgplot data=panorama3;
vbar ha /datalabel stat=percent;
xaxistable ha /location=inside stat=freq; 
run; 
/* DISTRIBUTUION OF REMOVED fbi WERE IN THE IMMUNITY PERIOD   */
proc report data=pan.pano_temp_flag2 (where=(flag=1)) ;   
column surv_condition n pctn;
define surv_condition /group order=internal;
define pctn / f=percentf. order=internal;
define n /format=maskk. order=internal 'n of reports';
run; 
proc freq data=pan.pano_temp_flag2 (where=(flag=1));
title "The number of removed cases because reported within immmunity period (2 years for Giardia or 90 days otherwise)";
tables surv_condition /out=freqout0 ;
format surv_condition $surv_conditionf.; 
run;
data freqout01;
set freqout0;
if 0<count<5 then count=.;
run; 
proc sgplot data=freqout01;
vbarparm category=surv_condition response=count / datalabel ;
run; 
/* DISTRIBUTION OF FBIs  */
 proc report data=panorama3 ;
column surv_condition n pctn;
define surv_condition /group order=internal;
define pctn / f=percent9.1 order=internal;
define n /format=maskk. order=internal 'n of reports';
format surv_condition $surv_conditionf.; 
run; 
proc freq data=panorama3 order=freq;
TABLE SURV_CONDITION*ha /out=freqout14 nocol;  
RUN; 

/* graph of FBi distributions by sex   */ 
proc sgplot data=panorama3;
vbar surv_condition /group=sex  stat=percent groupdisplay=cluster;
title "The frequency of FBI reports by sex";
*xaxistable surv_condition /location=inside stat=freq; 
format surv_condition  $surv_conditionf.;
xaxis label='FBI';
run; 
data panorama3_temp;
set panorama3;
if ha ne 9;
run; 
proc sgplot data=panorama3_temp;
vbar surv_condition /group=ha  stat=percent groupdisplay=cluster;
title "The frequency of FBI reports by Health Autorithy";
*xaxistable surv_condition /location=inside stat=freq; 
xaxis label='FBI';
format surv_condition  $surv_conditionf. ha haf.;
run; 
proc freq data=panorama3_temp;
tables ha*surv_condition/ plots=freqplot(groupby=row twoway=cluster scale=rowpercent);
format ha haf.;
run; 
proc freq data=panorama3_temp;
tables sex*surv_condition/ plots=freqplot(groupby=row twoway=cluster scale=rowpercent);
run; 
proc freq data=panorama3_temp ;
tables sex*surv_condition/ out=testpers outpct ;
run; 
data testpers2 (drop=percent pct_col);
set testpers;
run;
proc sgplot data=testpers2;
vbarparm category=surv_condition response=pct_row/ groupdisplay=cluster ;
run; 
/*  */
proc sgplot data=panorama3;
vbar age_grp /datalabel stat=percent;
xaxistable age_grp /location=inside stat=freq; 
run; 
proc sgplot data=panorama3;
vbar ha /datalabel stat=percent;
xaxistable ha /location=inside stat=freq; 
run; 
/*  */
proc freq data=panorama3 ;
tables surv_condition*age_grp /nopercent nocol nofreq  format=comma8.1 format=maskk. plots=freqplot(twoway=stacked scale=percent);
run;
/* the number of multipl reports for each individual  */
proc freq data=panorama3 ; 
tables row_perperson /nocum;
where report_order_perperson=1; /* helps to count everyone just once and not more  */
run; 
proc means data=pan.time2next_same_fbi mean min max median ;
var time2_samefbi;
run; 
     /* Time to next FBI  */ 
proc means data=pan.time2_next mean min max median ;
var time2_nextfbi;
run; 
proc sort data=time2_next_temp;
by surv_condition;
run; 
/* this is not corect because does not consider co-infections. the one from the single profiles are correct  */
proc means data=time2_next_temp maxdec=0;
class surv_condition; 
var time2_nextfbi ;
run;
data pan.time2_next;
set pan.time2_next;
if time2_nextfbi =. then tnext_cat=.; else 
if 0<=time2_nextfbi <=31 then tnext_cat=0; else 
if 31<time2_nextfbi <91 then tnext_cat=1; else 
if 91<=time2_nextfbi <181 then tnext_cat=2; else 
if 181<=time2_nextfbi <366 then tnext_cat=3; else
if 366<=time2_nextfbi <721  then tnext_cat=4;else
if 721<=time2_nextfbi  then tnext_cat=5;
run;
proc format ;
value t
0="Within a month"
1="During months 2-3"
2="During months 4-6"
3="During months 7-12"
4="During year 2"
5="After year 2" ;
run; 
proc freq data=time2_next  ;
title "Time to next FBI";
tables tnext_cat/nocum;
format tnext_cat t.;
run; 
 

/*  ###############################  */
/*  LOST TO FOLLOWUP CASES.     */
data demnotfull_regfull_temp (drop = startday_03-startday_16  daysreg_03-daysreg_04 daysreg_15-daysreg_16 tot_reg DOBYYYY DOBMM seqno linefeed source version HA LHA );
merge reg_coh1.combine_registery (in=A) reg_coh1.DEMOGRAPHIC (in=B); 
BY STUDYID;
if A;
if tot_reg ne 0 and tot_reg ne .; 
run;
data lost2_follow_temp ;
merge pan.pano_original_temp1 (in=A) demnotfull_regfull_temp  (in=B); 
by studyid;
if B;
run;
data lost2_follow (drop=mval1-mval10 mvar1-mvar10 );
	 set lost2_follow_temp;
	 array mval {10} (2005,2006,2007,2008,2009,2010,2011,2012,2013,2014);
	 array mvar {10} daysreg_05 daysreg_06 daysreg_07 daysreg_08 daysreg_09 daysreg_10 daysreg_11 daysreg_12 daysreg_13 daysreg_14;
	 do i=1 to dim(mval);
	 if year(date_surv_reported_date)=mval(i) then 
	 do x=i to dim(mval); start=i;
	 totalsum=sum(totalsum,mvar(x));
	 end; 
	 if totalsum<(dim(mval)-start+1)*365 then flag=1;else flag=0;
	 end;
	 run; 
proc freq data=lost2_follow;
tables flag;
run; 
data test;
set lost2_follow;
if flag=1;
run; 
/* HERE WE HAVE SPOME CASES THAT HAVE MISSING REGISTERY INTHEIR EVENT DATE   woooooooooooooork.  */
	data test;
	 set pano_temp;
	 x=substrn(year(date_surv_reported_date),3,2);
	 array mvar {10} daysreg_05 daysreg_06 daysreg_07 daysreg_08 daysreg_09 daysreg_10 daysreg_11 daysreg_12 daysreg_13 daysreg_14;
	          if mvar(x-4)=. then missing_reg_flag=1;
	     	 run; 
   data test2;
   set test;
   if missing_reg_flag=1;
   run; 


/*           *   *******************************                    
####################################################

       CHECK THE NUMBER OF REMOVED FBIs IN EACH STAGE OF DATA PROCESSING

#################################################### */
/* Original  */
data test_original_panorama;
set pan.pano_original_temp1;
years=year(date_surv_reported_date);
run; 
proc freq data=test_original_panorama;
tables surv_condition*years/nopercent nocol norow;
run; 
/* AFTER REMOVING NOT REGISTERED INDIVIDUALS  */
data test_pano_temp (drop = age_at_surv_reported_date_year classification disease etiologic_agent_level_1  etiologic_agent_level_2  Date_onset_symptom ); 
merge pan.pano_original_temp1 (in=A) demnotfull_regfull  (in=B); 
by studyid;
if B;
years=year(date_surv_reported_date);
run;
proc freq data=test_pano_temp;
tables surv_condition*years/nopercent nocol norow;
run; 
/*  */
/* aFTER REMOVING CASES WITHIN 90 (OR FOR GIARDIA 720 ) DAYS.   */ 
data panorama;
set pan.pano_temp_flag2;
if flag=0;
run;
proc freq data=panorama;
tables surv_condition*years/nopercent nocol norow;
run; 

/* ##########################################################

 OVERALL INCIDENCE RATE  

##################################################  */
proc freq data=panorama3;
tables surv_condition*onset_year/out=fr ;
run; 
proc sql; create table nom_tot as 
select sum(count) as fbi_tot from fr
group by onset_year;quit; 
/* calculate the days of immunity periods (except for Giardia) for individuals who had an FBI report. we can subtract these times from the overall person_times of the population*/
data nom_tot2;
set nom_tot;
subtract=(fbi_tot*90)/365;/* Except Giardia */
year=_n_;
run;
proc sql; create table denom_coh1 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3;
quit; 
proc transpose data=denom_coh1 out=denom_coh1_2;run; 
data denom_coh1_2;
set denom_coh1_2;
year=_n_;
run; 
data denom_coh1_tot (drop=col1);/* Col1 was used in the definition of P-time_coh1 */
merge denom_coh1_2 nom_tot2; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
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
merge denom_coh3_2 denom_coh1_tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3;
inc_tot=fbi_tot*100000/p_time_tot;
run; 
/*     OVERALL incidence rates and by YEARS*/
proc means data=denom_tot; var inc_tot;run; 
proc print data=denom_tot; run; 

/*         INCIDENCE RATES of PATHOGEN SPECFIC INFECTIONS      */
proc freq data=panorama3 (where=(surv_condition eq "Salmonella Infection"));
tables surv_condition*onset_year/out=fr ;
run; 


proc sql; create table nom_tot as 
select sum(count) as fbi_tot from fr
group by onset_year;quit; 
/* calculate the days of immunity periods (except for Giardia) for individuals who had an FBI report. we can subtract these times from the overall person_times of the population*/
data nom_tot2;
set nom_tot;
subtract=(fbi_tot*90)/365;/* Except Giardia */
year=_n_;
run;
proc sql; create table denom_coh1 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3;
quit; 
proc transpose data=denom_coh1 out=denom_coh1_2;run; 
data denom_coh1_2;
set denom_coh1_2;
year=_n_;
run; 
data denom_coh1_tot (drop=col1);/* Col1 was used in the definition of P-time_coh1 */
merge denom_coh1_2 nom_tot2; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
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
merge denom_coh3_2 denom_coh1_tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3;
inc_tot=fbi_tot*100000/p_time_tot;
run; 
/*     OVERALL incidence rates and by YEARS*/
proc means data=denom_tot; var inc_tot;run; 
proc print data=denom_tot; run; 


/*     */
/*         GiARDIA SPECFIC INCIDENCE	
thisis different from others as we need to excludee 2 years of at risk from GIardia compared to 90 days for other infections. */
proc freq data=panorama3 (where=(surv_condition eq "Giardia Infection"));
tables surv_condition*onset_year/out=fr ;
run; 


proc sql; create table nom_tot as 
select sum(count) as fbi_tot from fr
group by onset_year;quit; 
/* calculate the days of immunity periods (except for Giardia) for individuals who had an FBI report. we can subtract these times from the overall person_times of the population*/
data nom_tot2;
set nom_tot;
subtract=(fbi_tot*720)/365;
year=_n_;
run;
proc sql; create table denom_coh1 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3;
quit; 
proc transpose data=denom_coh1 out=denom_coh1_2;run; 
data denom_coh1_2;
set denom_coh1_2;
year=_n_;
run; 
data denom_coh1_tot (drop=col1);/* Col1 was used in the definition of P-time_coh1 */
merge denom_coh1_2 nom_tot2; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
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
merge denom_coh3_2 denom_coh1_tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3;
inc_tot=fbi_tot*100000/p_time_tot;
run; 
/*     OVERALL incidence rates and by YEARS*/
proc means data=denom_tot; var inc_tot;run; 
proc print data=denom_tot; run; 



/* ###########################################  */



/* *******************************                */

/* OVERALL BY SEX  */
proc freq data=panorama3 ;
tables surv_condition*sex;
run; 

proc freq data=panorama3 ;
tables surv_condition*onset_year*sex/out=fr_sex;
run; 
proc sql; create table nom_tot_sex as 
select sex,onset_year,  sum(count) as fbi_tot from fr_sex
group by onset_year,sex;quit; 
/* calculate the total days of imunity periods for individuals who had an FBI report. we can subtract these times from the overall person_times of the population*/
data nom_tot_sex2;   /*    WOOOOOOOOOOOOORkkkkkkkkk   except for Giardia      */
set nom_tot_sex;
subtract=(fbi_tot*90)/365;   /*  90 days of imunity period           */
run;
/* male */
data nom_tot_m;
set nom_tot_sex2;
if sex='M';
run; 
data panorama3_m;
set panorama3;
if sex='M';
run; 

proc sql; create table denom_coh1_m as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_m;
quit; 
proc transpose data=denom_coh1_m out=denom_coh1_m2;run; 
data denom_coh1_m2;
set denom_coh1_m2;
year=_n_;
run; 
data denom_coh1_mtot (drop=col1);
merge denom_coh1_m2 nom_tot_m; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* female  */
data nom_tot_f;
set nom_tot_sex2;
if sex='F';
run; 
data panorama3_f;
set panorama3;
if sex='F';
run; 

proc sql; create table denom_coh1_f as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_f;
quit; 
proc transpose data=denom_coh1_f out=denom_coh1_f2;run; 
data denom_coh1_f2;
set denom_coh1_f2;
year=_n_;
run; 
data denom_coh1_ftot (drop=col1);
merge denom_coh1_f2 nom_tot_f; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* person times of Cohort 3 */
/* first remove those with missing sex from the DAtaset. it will messed up with thr Col1 and COL2 related to denom of sex f and M in the transpose data */
/*data reg_coh3.dem_registery_3;
set reg_coh3.dem_registery_3;
if sex ne .;
run;*/

proc sql; create table denom_coh3_sex as 
select sex, sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh3.dem_registery_3 
group by sex;
quit; 
proc transpose data=denom_coh3_sex out=denom_coh3_sex2;run; 
data denom_coh3_sex2 (drop=col3);
set denom_coh3_sex2;
year=_n_;
rename col1=p_time_coh3_f;
rename col2=p_time_coh3_m;
run; 
data denom_tot_m;
merge denom_coh3_sex2 denom_coh1_mtot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_m;
inc_tot_m=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_m; var inc_tot_m;run; 
data denom_tot_f;
merge denom_coh3_sex2 denom_coh1_ftot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_f;
inc_tot_f=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_f; var inc_tot_f;run; 

/*  #######################################  */

/* Incidence of each FBIS BY SEX  */
%macro inc_fbi_sex (fbi);
proc freq data=panorama3 noprint;
tables surv_condition*onset_year*sex/out=fr_sex;
run; 
proc sql; create table nom_tot_sex as 
select sex,onset_year,  sum(count) as fbi_tot from fr_sex
where surv_condition="&fbi"
group by onset_year,sex;quit; 
/* calculate the total person time of each year that is created by individuals who had an FBI report. we can subtract these times from the overall person_times of the population*/
data nom_tot_sex2;
set nom_tot_sex;
subtract=(fbi_tot*90)/365;
run;
/* male */
data nom_tot_m;
set nom_tot_sex2;
if sex='M';
run; 
data panorama3_m;
set panorama3;
if sex='M';
run; 

proc sql; create table denom_coh1_m as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_m;
quit; 
proc transpose data=denom_coh1_m out=denom_coh1_m2;run; 
data denom_coh1_m2;
set denom_coh1_m2;
year=_n_;
run; 
data denom_coh1_mtot (drop=col1);
merge denom_coh1_m2 nom_tot_m; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* female  */
data nom_tot_f;
set nom_tot_sex2;
if sex='F';
run; 
data panorama3_f;
set panorama3;
if sex='F';
run; 

proc sql; create table denom_coh1_f as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_f;
quit; 
proc transpose data=denom_coh1_f out=denom_coh1_f2;run; 
data denom_coh1_f2;
set denom_coh1_f2;
year=_n_;
run; 
data denom_coh1_ftot (drop=col1);
merge denom_coh1_f2 nom_tot_f; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* person times of Cohort 3 */
proc sql; create table denom_coh3_sex as 
select sex, sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh3.dem_registery_3
group by sex;
quit; 
proc transpose data=denom_coh3_sex out=denom_coh3_sex2;run; 
data denom_coh3_sex2 (drop=col3);
set denom_coh3_sex2;
year=_n_;
rename col1=p_time_coh3_f;
rename col2=p_time_coh3_m;
run; 
data denom_tot_m;
merge denom_coh3_sex2 denom_coh1_mtot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_m;
inc_tot_m=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_m; var inc_tot_m;run; 
data denom_tot_f;
merge denom_coh3_sex2 denom_coh1_ftot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_f;
inc_tot_f=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_f; var inc_tot_f;run; 
%mend; 
%inc_fbi_sex(Campylobacter Infection);

'Botulism'='Botulism'
'Campylobacter Infection'='Campylobacter (n=)'
'Cryptosporidium Infection'='Cryptosporidium'
'Cyclospora Infection'='Cyclospora'
'Escherichia coli Infection (shiga-toxigenic)'='Escherichia'
'Giardia Infection'='Giardia (n=)'
'Hepatitis A'='Hepatitis A'
'Listeria Infection (invasive)'='Listeria'
'Paratyphoid Fever'='Paratyphoid Fever'
'Salmonella Infection'='Salmonella (n=)'
'Shigella Infection'='Shigella (n=)'
'Typhoid Fever'='Typhoid Fever'
'Vibrio parahaemolyticus'='Vibrio'
'Yersinia infection'='Yersinia (n=)'


/*  overall incidece by age groups      */ 
proc freq data= panorama3;
tables surv_condition*onset_age;
format onset_age age_grp2f.;
run; 



/*   #################################################

                      OVERALL BY HA  
     #################################################
*/

proc sql ;  
select ha, count(distinct studyid) from panorama3 
group by ha;
quit; 

proc freq data=panorama3 ;
tables surv_condition*ha/out=fr_ha;
run; 
proc freq data=panorama3 noprint;
tables surv_condition*onset_year*ha/out=fr_ha;
run; 
proc sql; create table nom_tot_ha as 
select ha,years,  sum(count) as fbi_tot_ha from fr_ha
group by years,ha;quit; 
/* calculate the total person time of each year that is created by individuals who had an FBI report. we can subtract these times from the overall person_times of the population*/
data nom_tot_ha2;
set nom_tot_ha;
subtract=(fbi_tot_ha*90)/365;
run;
/* ha= 1  */
data nom_tot_1;
set nom_tot_ha2;
if ha=1;
run; 
data panorama3_1;
set panorama3;
if ha=1;
run; 

proc sql; create table denom_coh1_1 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_1;
quit; 
proc transpose data=denom_coh1_1 out=denom_coh1_12;run; 
data denom_coh1_12;
set denom_coh1_12;
year=_n_;
run; 
data denom_coh1_1tot (drop=col1);
merge denom_coh1_12 nom_tot_1; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* ha= 2  */
data nom_tot_2;
set nom_tot_ha2;
if ha=2;
run; 
data panorama3_2;
set panorama3;
if ha=2;
run; 

proc sql; create table denom_coh1_2 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_2;
quit; 
proc transpose data=denom_coh1_2 out=denom_coh1_22;run; 
data denom_coh1_22;
set denom_coh1_22;
year=_n_;
run; 
data denom_coh1_2tot (drop=col1);
merge denom_coh1_22 nom_tot_2; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;

/* ha= 3  */
data nom_tot_3;
set nom_tot_ha2;
if ha=3;
run; 
data panorama3_3;
set panorama3;
if ha=3;
run; 

proc sql; create table denom_coh1_3 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_3;
quit; 
proc transpose data=denom_coh1_3 out=denom_coh1_32;run; 
data denom_coh1_32;
set denom_coh1_32;
year=_n_;
run; 
data denom_coh1_3tot (drop=col1);
merge denom_coh1_32 nom_tot_3; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* ha= 4  */
data nom_tot_4;
set nom_tot_ha2;
if ha=4;
run; 
data panorama3_4;
set panorama3;
if ha=4;
run; 

proc sql; create table denom_coh1_4 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_4;
quit; 
proc transpose data=denom_coh1_4 out=denom_coh1_42;run; 
data denom_coh1_42;
set denom_coh1_42;
year=_n_;
run; 
data denom_coh1_4tot (drop=col1);
merge denom_coh1_42 nom_tot_4; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* ha= 5  */
/*   */
data nom_tot_5;
set nom_tot_ha2;
if ha=5;
run; 
data panorama3_5;
set panorama3;
if ha=5;
run; 

proc sql; create table denom_coh1_5 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_5;
quit; 
proc transpose data=denom_coh1_5 out=denom_coh1_52;run; 
data denom_coh1_52;
set denom_coh1_52;
year=_n_;
run; 
data denom_coh1_5tot (drop=col1);
merge denom_coh1_52 nom_tot_5; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;


/* person times of Cohort 3 */
proc sql; create table denom_coh3_ha as 
select ha, sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh3.dem_registery_3
group by ha;
quit; 
/* we need toconvert the numeric var ha to character to have a correct transosed table. OW, we get a col of ha values that miess up the table*/
data denom_coh3_ha2;
set denom_coh3_ha;
ha2=put(ha,6.);  
drop ha;
rename ha2=ha;
run; 
proc transpose data=denom_coh3_ha2 out=denom_coh3_ha3;run; 
data denom_coh3_ha3 (drop=col6);
set denom_coh3_ha3;
year=_n_;
rename col1=p_time_coh3_1;
rename col2=p_time_coh3_2;
rename col3=p_time_coh3_3;
rename col4=p_time_coh3_4;
rename col5=p_time_coh3_5;
run; 
data denom_tot_1;
merge denom_coh3_ha3 denom_coh1_1tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_1;
inc_tot_1=fbi_tot_ha*100000/p_time_tot;
run; 
proc means data=denom_tot_1; var inc_tot_1;run; 
data denom_tot_2;
merge denom_coh3_ha3 denom_coh1_2tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_2;
inc_tot_2=fbi_tot_ha*100000/p_time_tot;
run; 
proc means data=denom_tot_2; var inc_tot_2;run; 
data denom_tot_3;
merge denom_coh3_ha3 denom_coh1_3tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_3;
inc_tot_3=fbi_tot_ha*100000/p_time_tot;
run; 
proc means data=denom_tot_3; var inc_tot_3;run; 
data denom_tot_4;
merge denom_coh3_ha3 denom_coh1_4tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_4;
inc_tot_4=fbi_tot_ha*100000/p_time_tot;
run; 
proc means data=denom_tot_4; var inc_tot_4;run; 
data denom_tot_5;
merge denom_coh3_ha3 denom_coh1_5tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_5;
inc_tot_5=fbi_tot_ha*100000/p_time_tot;
run; 
proc means data=denom_tot_5; var inc_tot_5;run; 

proc freq data=panorama3  ;
tables ha ;
run; 

/*WORK WOOOOOOOORRRRRRRRRRKKKKKKKKKKK   make the above code as a macro  */
%macro inc_ha(ha);
data denom_tot_&ha;
merge denom_coh3_ha&ha denom_coh1_&hatot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_&ha;
inc_tot_&ha=fbi_tot_ha*100000/p_time_tot;
run; 
proc means data=denom_tot_&ha; var inc_tot_&ha;run; 
%mend ;
%inc_ha(1);


/*    ###############################                  */

/*  OVERAL OF EACH fbi BY HA   */
 %macro inc_fbi_ha (fbi);
proc freq data=panorama3 noprint;
tables surv_condition*years*ha/out=fr_ha;
run; 
proc sql; create table nom_tot_ha as 
select ha,years,  sum(count) as fbi_tot from fr_ha
where surv_condition="&fbi"
group by years,ha;quit; 
/* calculate the total person time of each year that is created by individuals who had an FBI report. we can subtract these times from the overall person_times of the population*/
data nom_tot_ha2;
set nom_tot_ha;
subtract=(fbi_tot*90)/365;
run;
/* ha=1 */
data nom_tot_1;
set nom_tot_ha2;
if ha=1;
run; 
data panorama3_1;
set panorama3;
if ha=1;
run; 
proc sql; create table denom_coh1_1 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_1;
quit; 
proc transpose data=denom_coh1_1 out=denom_coh1_12;run; 
data denom_coh1_12;
set denom_coh1_12;
year=_n_;
run; 
data denom_coh1_1tot (drop=col1);
merge denom_coh1_12 nom_tot_1; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* ha=2  */
data nom_tot_2;
set nom_tot_ha2;
if ha=2;
run; 
data panorama3_2;
set panorama3;
if ha=2;
run; 
proc sql; create table denom_coh1_2 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_2;
quit; 
proc transpose data=denom_coh1_2 out=denom_coh1_22;run; 
data denom_coh1_22;
set denom_coh1_22;
year=_n_;
run; 
data denom_coh1_2tot (drop=col1);
merge denom_coh1_22 nom_tot_2; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* ha=3  */
data nom_tot_3;
set nom_tot_ha2;
if ha=3;
run; 
data panorama3_3;
set panorama3;
if ha=3;
run; 
proc sql; create table denom_coh1_3 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_3;
quit; 
proc transpose data=denom_coh1_3 out=denom_coh1_32;run; 
data denom_coh1_32;
set denom_coh1_32;
year=_n_;
run; 
data denom_coh1_3tot (drop=col1);
merge denom_coh1_32 nom_tot_3; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* ha=4 */
data nom_tot_4;
set nom_tot_ha2;
if ha=4;
run; 
data panorama3_4;
set panorama3;
if ha=4;
run; 
proc sql; create table denom_coh1_4 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_4;
quit; 
proc transpose data=denom_coh1_4 out=denom_coh1_42;run; 
data denom_coh1_42;
set denom_coh1_42;
year=_n_;
run; 
data denom_coh1_4tot (drop=col1);
merge denom_coh1_42 nom_tot_4; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* ha=5 */
data nom_tot_5;
set nom_tot_ha2;
if ha=5;
run; 
data panorama3_5;
set panorama3;
if ha=5;
run; 
proc sql; create table denom_coh1_5 as 
select sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from panorama3_5;
quit; 
proc transpose data=denom_coh1_5 out=denom_coh1_52;run; 
data denom_coh1_52;
set denom_coh1_52;
year=_n_;
run; 
data denom_coh1_5tot (drop=col1);
merge denom_coh1_52 nom_tot_5; 
p_time_coh1=col1-subtract; /* person time of Cohort1  */
run;
/* person times of Cohort 3 */
proc sql; create table denom_coh3_ha as 
select ha, sum(daysreg_05)/365 as reg05,sum(daysreg_06)/365 as reg06,sum(daysreg_07)/365 as reg07,sum(daysreg_08)/365 as reg08,sum(daysreg_09)/365 as reg09,
sum(daysreg_10)/365 as reg10,sum(daysreg_11)/365 as reg11,sum(daysreg_12)/365 as reg12,
sum(daysreg_13)/365 as reg13,sum(daysreg_14)/365 as reg14 from reg_coh3.dem_registery_3
group by ha;
quit; 
/* we need toconvert the numeric var ha to character to have a correct transosed table. OW, we get a col of ha values that messed up the table*/
data denom_coh3_ha2;
set denom_coh3_ha;
ha2=put(ha,6.);  
drop ha;
rename ha2=ha;
if ha ne 9 ;  /* remove ha with code 9  */
run; 
/*            */
proc transpose data=denom_coh3_ha2 out=denom_coh3_ha3;run; 
data denom_coh3_ha3 ;
set denom_coh3_ha3;
year=_n_;
rename col1=p_time_coh3_1;
rename col2=p_time_coh3_2;
rename col3=p_time_coh3_3;
rename col4=p_time_coh3_4;
rename col5=p_time_coh3_5;
*ha=input(ha,6.);/* return the HA variable to a numeric one to be match with the type o this variable in the denom_coh1 in the following merge command */
run; 

data denom_tot_1;
merge denom_coh3_ha3 denom_coh1_1tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_1;
inc_tot_1=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_1; var inc_tot_1;run; 

data denom_tot_2;
merge denom_coh3_ha3 denom_coh1_2tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_2;
inc_tot_2=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_2; var inc_tot_2;run; 

data denom_tot_3;
merge denom_coh3_ha3 denom_coh1_3tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_3;
inc_tot_3=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_3; var inc_tot_3;run; 

data denom_tot_4;
merge denom_coh3_ha3 denom_coh1_4tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_4;
inc_tot_4=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_4; var inc_tot_4;run; 

data denom_tot_5;
merge denom_coh3_ha3 denom_coh1_5tot;
by year;
p_time_tot=p_time_coh1+p_time_coh3_5;
inc_tot_5=fbi_tot*100000/p_time_tot;
run; 
proc means data=denom_tot_5; var inc_tot_5;run; 
%mend; 
%inc_fbi_ha(Campylobacter Infection);






/* ********************************               */


data lost2_follow;
	 set pano_temp;
	 array mval {10} (2005,2006,2007,2008,2009,2010,2011,2012,2013,2014);
	 array mvar {10} daysreg_05 daysreg_06 daysreg_07 daysreg_08 daysreg_09 daysreg_10 daysreg_11 daysreg_12 daysreg_13 daysreg_14;
	 do i=1 to dim(mval);
	 if year(date_surv_reported_date)=mval(i) then 
	  start=i;
	 totalsum=mvar(i)+10;
	 end; 
	 	 run; 

/* Test:SAS code . make a cross table  */
proc sql;
create table want as 
select momedlevel,sum(momsmoke=1) as smoke1, sum(momsmoke=0) as smoke0
from sashelp.bweight
group by momedlevel 
order by momedlevel;
quit;


/*               FIGURE 2 OF PAPER 1           */
/* box plot for time to next the same FBI  */

%macro time2next (fbi_name,fname);
/* Time from the given FBI to another FBI or time from another FBI to a given FBI,including the same given FBI.  */
proc sql ;
create table time_fromto_campy as 
select * from pan.time2_next /* taken from  script Manuscript_1 */
where (surv_condition=&fbi_name) or ( next_fbi=&fbi_name);
quit; 

data time_fromto_campy2;
set time_fromto_campy;
if surv_condition=&fbi_name then time=time2_nextfbi; else 
if next_fbi=&fbi_name then time=-time2_nextfbi; 
/* to be used to remove time from salmo to salmo  */
if next_fbi=&fbi_name then new_next_fbi=surv_condition ; else
if next_fbi ne &fbi_name then new_next_fbi=next_fbi ;
if next_fbi=&fbi_name then new_surv_condition=next_fbi ;else
if next_fbi ne &fbi_name then new_surv_condition=surv_condition ;
time2=abs(time);
run; 
proc sort data=time_fromto_campy2;
by studyid date_surv_reported_date;
run; 
/* to select only first row in order to get the box of time from first to second FBI 
data temp_box;
set time_fromto_campy2;
by studyid;
if first.studyid;
run; 
/* a file to create a box plot in the incidence paper   */
data box_&fname;
set time_fromto_campy2;
drop daysreg_:;
run; 
%mend;
%time2next("Salmonella Infection",salm);
%time2next("Campylobacter Infection",campy);
%time2next("Giardia Infection",giardia);
%time2next("Shigella Infection",shigella);
%time2next("Typhoid Fever",typhoid);
%time2next("Yersinia infection",yersinia);

data box;
set box_:;
time2=abs(time);
run; 
data test ;
set box;
if surv_condition="Typhoid Fever";
run; 
data box_same;
set box;
if new_surv_condition=new_next_fbi;
run; 
proc sort data=box_same;
by studyid date_surv_reported_date;
run; 
/* to have time only from first to second */
data box_same2;
set box_same;
by studyid;
if first.studyid;
run; 
proc freq data=box_same;
tables new_surv_condition new_next_fbi;
run; 
proc format ;
value  $surv_condition2f
'Botulism'='Botulism'
'Campylobacter Infection'='Campylobacter (n=)'
'Cryptosporidium Infection'='Cryptosporidium'
'Cyclospora Infection'='Cyclospora'
'Escherichia coli Infection (shiga-toxigenic)'='Escherichia'
'Giardia Infection'='Giardia (n=)'
'Hepatitis A'='Hepatitis A'
'Listeria Infection (invasive)'='Listeria'
'Paratyphoid Fever'='Paratyphoid Fever'
'Salmonella Infection'='Salmonella (n=)'
'Shigella Infection'='Shigella (n=)'
'Typhoid Fever'='Typhoid Fever'
'Vibrio parahaemolyticus'='Vibrio'
'Yersinia infection'='Yersinia (n=)'
;
run;
proc sgplot data=box_same2 (where=(new_surv_condition ne "Hepatitis A" and new_surv_condition ne "Listeria Infection (invasive)"));
vbox time2 /category= new_surv_condition; 
xaxis label=" ";
yaxis label="Time from first to second the same infection (days)";
format new_surv_condition $surv_condition2f.;
run; 
proc means data=box n mean median ;
where new_surv_condition="Salmonella Infection";
class new_next_fbi;
var time2 ;
run; 


data test_camp ;
set box;
if new_surv_condition = "Campylobacter Infection" ;
if (new_next_fbi eq "Hepatitis A" or new_next_fbi eq "Listeria Infection (invasive)") then time2=.;
run; 
proc means data=test_camp n mean median ;
where new_surv_condition="Campylobacter Infection";
class new_next_fbi;
var time2 ;
run; 
data test_salm;
set box;
if new_surv_condition = "Salmonella Infection" ;
if  (new_next_fbi="Hepatitis A" or new_next_fbi="Listeria Infection (invasive)" or new_next_fbi='Vibrio parahaemolyticus' or new_next_fbi='Paratyphoid Fever') then time2=.;
run; 
proc means data=test_salm n mean median ;
where new_surv_condition="Salmonella Infection";
class new_next_fbi;
var time2 ;
run; 
data test_giardia;
set box;
if new_surv_condition = "Giardia Infection" ;
if (new_next_fbi="Hepatitis A" or new_next_fbi="Cyclospora Infection" or new_next_fbi='Vibrio parahaemolyticus' or new_next_fbi='Escherichia coli Infection (shiga-toxigenic)') then time2=.;
run; 
proc means data=test_giardia n mean median ;
where new_surv_condition="Giardia Infection";
class new_next_fbi;
var time2 ;
run; 
data box2;
set test_camp test_salm test_giardia;
run; 
/*proc sgpanel data=box2; * (where=(new_surv_condition = "Campylobacter Infection" or new_surv_condition ="Salmonella Infection" or new_surv_condition ="Giardia Infection"));
panelby new_surv_condition/rows=1 columns=3; 
vbox time2 /category= new_next_fbi; 
*xaxis label=" ";
*yaxis label="Time from first to second the same infection (days)";
format new_surv_condition $surv_conditionf.; 
run; */

proc sgplot data=test_camp (where=(new_surv_condition = "Campylobacter Infection" ));
vbox time2 /category= new_next_fbi; 
xaxis label=" ";
yaxis label="Time between Campylobater and other FBIs (days)";
format new_next_fbi $surv_conditionf.; 
run; 
proc sgplot data=test_salm (where=(new_surv_condition = "Salmonella Infection" ));
vbox time2 /category= new_next_fbi; 
xaxis label=" ";
yaxis label="Time between Salmonella and other FBIs (days)";
format new_next_fbi $surv_conditionf.; 
run; 
proc sgplot data=test_giardia (where=(new_surv_condition = "Giardia Infection" ));
vbox time2 /category= new_next_fbi; 
xaxis label=" ";
yaxis label="Time between Giardia and other FBIs (days)";
format new_next_fbi $surv_conditionf.; 
run; 


proc sgplot data=box (where=(new_surv_condition = "Campylobacter Infection" or new_surv_condition ="Salmonella Infection" or new_surv_condition ="Giardia Infection"));
by new_surv_condition; 
vbox time2 /category= new_next_fbi; 
xaxis label=" ";
yaxis label="Time from first to second the same infection (days)";
run; 


/* MAtrix of time from/to other FBIs */
PROC univariate DATA=box noprint ; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
class new_surv_condition;
where -1200<TIME<1200 ;
*where new_surv_condition="Salmonella Infection";
VAR TIME ;
histogram TIME /vscale=percent nrows=2 ncols=4    odstitle="  " vaxisLabel="Percent"; *midpoints=30 to 1200 by 90   endpoints=(-1200 to 1200 by 90);
title " ";
label TIME="Time between Vibrio reports and other FBIs report";
RUN; 
PROC IMPORT OUT= WORK.BB    /*                                   read data directly from SAS outputs. WOOOOOOOOOOOOOOOOOOORKKKKKKKKKKKKKKKKKKKKKKKKKK                      */
            DATAFILE= "U:\results\annual rate4.csv" 
            DBMS=CSV REPLACE;
     GETNAMES=YES;
     DATAROW=2; 
RUN;
/*   FIGURE 1. INCIDENCE RATE GRAPHS     */
data graph1;
set bb;
if fbi='Campylobacter' or fbi='Salmonella' or fbi='Giardia' or fbi='Yersinia' ;
run;
data graph2;
set bb;
if  fbi='Shigella' OR FBI='E.coli' OR   fbi='cryptosporidium' OR FBI='Typhoid Fever';
run;
data graph3;
set bb;
if fbi = 'Cyclospora' or   fbi= 'Hepatitis A' or fbi='Listeria' or fbi= 'Typhoid Fever' or fbi='Vibrio';
run;
proc sgplot data=graph1 ;
title " ";
series x=_2006 y=incidence  /group=FBI lineattrs=(thickness=2) markers break datalabel=incidence;
xaxis label="Year" type=discrete discreteorder=data display=all grid ;
yaxis label="Incidence per 100,000 person-year";
legend label=none; 
*format percent comma8.1;
*format group groupf.;
run; 

proc sgplot data=graph2 ;
title " ";
series x=_2006 y=incidence  /group=FBI lineattrs=(thickness=2) markers break;
xaxis label="Year" type=discrete discreteorder=data display=all grid ;
yaxis label="Incidence per 100,000 person-year";
legend label=none; 
*format percent comma8.1;
*format group groupf.;
run; 
proc sgplot data=graph3;
title " ";
series x=_2006 y=incidence  /group=FBI lineattrs=(thickness=2) markers break;
xaxis label="Year" type=discrete discreteorder=data display=all grid ;
yaxis label="Incidence per 100,000 person-year";
legend label=none; 
*format percent comma8.1;
*format group groupf.;
run; 


/* number of registered persons in each year */
proc means data=reg_coh3.Combine_registery_3 n mean;
var daysreg_05-daysreg_14;
run; 



proc sql ;create table test as 
select * from pano_temp2
group by studyid
having count(studyid)>2;
quit; 


/* HISTOGRAMS OF TIME TO NEXT THE SAME fbi IN THE ORIGINAL DATA*/
PROC SQL; CREATE TABLE time2next_same_fbi AS 
SELECT f.* , n.date_surv_reported_date as next_date, n.date_surv_reported_date-F.date_surv_reported_date AS TIME2_SAMEFBI
FROM pano_temp2 F, pano_temp2 N
WHERE F.STUDYID=N.STUDYID AND F.SURV_CONDITION=N.SURV_CONDITION AND F.date_surv_reported_date<=n.date_surv_reported_date AND F.ROWNUM<N.ROWNUM AND
NOT EXISTS (SELECT B.date_surv_reported_date FROM pano_temp2 B 
            WHERE B.STUDYID=F.STUDYID AND
            B.date_surv_reported_date>F.date_surv_reported_date AND B.date_surv_reported_date< N.date_surv_reported_date AND
			B.SURV_CONDITION=F.SURV_CONDITION)
			; 
QUIT; 
DATA HIST;
label surv_condition="FBI";
SET time2next_same_fbi;
IF surv_condition IN ("Campylobacter Infection","Salmonella Infection", "Giardia Infection", "Yersinia infection", "Shigella Infection"); 
run;
DATA HIST2;
label surv_condition="FBI";
SET time2next_same_fbi;
IF surv_condition IN ("Campylobacter Infection","Salmonella Infection",  "Yersinia infection", "Shigella Infection"); 
run;

ods table histogram=want_count;
ods grahics on /height=1200px width=1200px; 
PROC univariate DATA=hist  ; 
class surv_condition;
*where 0<TIME2_SAMEFBI<365 ;
where surv_condition="Salmonella Infection" ;
VAR TIME2_SAMEFBI ;
histogram TIME2_SAMEFBI /vscale=count nrows=5 ncols=1 odstitle="  " vaxisLabel="Percent" endpoints=(0 to 365 by 30) ;
*where 0<TIME2_SAMEFBI<365 ;
inset  Median (8.1) STD (8.1) qrange (8.1)   /position=ne;  *N="Number of repeat";
label TIME2_SAMEFBI="Time to next the same FBIs (days)";
format surv_condition  $surv_conditionf.;
RUN; 

ods grahics on /height=1200px width=1200px; 
PROC univariate DATA=hist noprint ; 
*class surv_condition;
where 0<TIME2_SAMEFBI<720;
*where new_surv_condition="Salmonella Infection";
VAR TIME2_SAMEFBI ;
histogram TIME2_SAMEFBI /vscale=percent nrows=5 ncols=1 odstitle="  " vaxisLabel="Percent" endpoints=(0 to 720 by 9) ;
inset  Median (8.2) STD (8.2) qrange (8.2)   /position=ne;  *N="Number of repeat";
label TIME2_SAMEFBI="Time to next the same FBIs (days)";
format surv_condition  $surv_conditionf.;
RUN; 

Data test;
set hist;
if surv_condition="Salmonella Infection";
run;
proc format;
value t2f
0-365=1
366-720=2
720-10000=3;
value t2f2f
0-30=1
31-60=2
61-90=3
91-120=4
121-150=5
151-180=6
181-210=7
211-240=8
241-270=9
271-300=10
301-330=11
331-365=12
365-8000=.;
value t2f3f
0-60=1
61-120=2
121-180=3
181-240=4
241-300=5
301-365=6
;
value t2f3f_sal
0-60="1-60 d"
61-120="61-120 d"
121-180="121-1180 d"
181-240="181-240 d"
241-300="241-300 d"
301-8000=">300"
;
value t2f4f_sal
0-90="1-90 d"
91-180="91-180 d"
181-270="181-270 d"
271-365="271-365 d"
;
run ;
proc freq data=hist;
tables surv_condition*TIME2_SAMEFBI surv_condition;
*format TIME2_SAMEFBI t2f2f_sal.;
run;
proc freq data=hist (where=(surv_condition="Salmonella Infection"));
tables TIME2_SAMEFBI;
format TIME2_SAMEFBI t2f3f_sal.;
run;
PROC univariate DATA=hist2  ; 
class surv_condition;
where 0<TIME2_SAMEFBI<365 ;
*where  0<=TIME2_SAMEFBI<=365;
VAR TIME2_SAMEFBI ;
histogram TIME2_SAMEFBI /vscale=count nrows=5 ncols=1 odstitle="  " vaxisLabel="Percent" endpoints=(0 to 365 by 120) ;
*where 0<TIME2_SAMEFBI<365 ;
inset  Median (8.1) STD (8.1) qrange (8.1)   /position=ne;  *N="Number of repeat";
label TIME2_SAMEFBI="Time to next the same FBIs (days)";
format surv_condition  $surv_conditionf.;
RUN; 
 


/* POTENTIAL EXPOSURE */

proc sort data=panorama3; by studyid; run; 
proc sort data=derived.potexpFromBen; by studyid; run; 

data potexp2;
merge panorama3 (in=A keep= studyid onset_data_estimate surv_condition ) derived.potexpFromBen (in=b rename=( onset_data_estimate=admission_date));
by studyid;
if A;
dif_date=onset_data_estimate-admission_date;
run; 

proc sql; select count(distinct studyid )from potexp2 where admission_date ne .;
quit; 

/*  HISTOGRAM  */
proc sgplot data=potexp2;
where -1200<dif_date<1200; 
histogram dif_date / scale=percent datalabel=count  binwidth=100;
yaxis offsetmin=0;
xaxis  label="Each represents 100 days";
run; 
