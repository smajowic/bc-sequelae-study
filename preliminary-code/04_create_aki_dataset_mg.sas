/* This SAS code is used for AKI - saving the data set (and preliminary analysis). MOre abstract analysis for AKI is in SAS file Hospital analysis 18June22.   
Author: Mahmood Gohari
created time: 2021
Importance: High  */

libname dad_coh1 "R:\mgohari-15-180\Data_trans\hospital\cohort1";
libname dad_coh3 "R:\mgohari-15-180\Data_trans\hospital\cohort3";
libname pan "U:\DATA_trans\Panorama";
libname reg_coh1 "R:\mgohari-15-180\Data_trans\registry\cohort1";
libname reg_coh3 "R:\mgohari-15-180\Data_trans\registry\cohort3";
libname derived "R:\mgohari-15-180\Data_trans\derived_data";


/* ######################  */
/*           ###########################    */
/* reports for single sequela */
/*   */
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
10=">=60"
11=">=60";
value age_grp2f
1="<20 y (n=724)"
2="20-59 y (n=14,979)"
3="60+ y (n=61,109)";
value maskk 
1-4="1-4"
other=[comma8.];
value aki_counterf
1="1 (n=11.261)"
2="2 (n=11,209)"
3="3 (n=3,152)"
4="4 (n=950)"
5="5 (n=325)"
6="6+ (n=298)";
value sexf
1='F'
2='M';
run;
proc sql;   /*  this includes rows for other sequela   */
create table aki as 
select studyid, sex,add_age, addate, sequela,tdays,add_year, tot_reg, dis ,cohort, rownum from dad_coh3.hospital 
where studyid in (select studyid from dad_coh3.hospital where sequela="AKI") 
order by studyid;
quit; 
/*data aki;   Later, i found that we don't nned to have records of patients on other FBI than AKI, so just working on AKIs and remove other FBIs of a person     
set aki_tempp;
if sequela='AKI';
run; */
proc sort data=aki;
by studyid addate;
run; 
data aki;
set aki; 
rownum=_n_; 
if add_age<1      then add_age_grp=1; 
if 1<=add_age<5   then add_age_grp=2;
if 5<=add_age<10  then add_age_grp=3;
if 10<=add_age<15 then add_age_grp=4;
if 15<=add_age<20 then add_age_grp=5;
if 20<=add_age<25 then add_age_grp=6;
if 25<=add_age<30 then add_age_grp=7;
if 30<=add_age<40 then add_age_grp=8;
if 40<=add_age<60 then add_age_grp=9;
if 60<=add_age    then add_age_grp=10;
/* I am not using "rownum" variable from the hospital data becauserownums are not sorted and align with addate. 
   meaning that an earlier addate can appear later (with biigger row num). this makes problem in time2 next file. */
run; 
/*  #################################
                                             SELECT REPEAT AKIs ONE MONTH or one year AFTER THE FIRST ONE                          */
proc sql ;
create table aki_temp as /* I need to select only AKI rows. otherwise flagging dates in the next proc sql will be wrong, if any FBI other than AKI be the first FBI reprt (first FBI date=first_ad column)  */
select *,min(addate) as first_ad from aki
where sequela="AKI"
group by studyid; quit;  
data aki_temp;
set aki_temp;
format first_ad mmddyy8.;
*dif=addate-first_ad;
run; 
/*  NO run bacause it takes time  */ 

/*proc sql; 
create table derived.aki_norepeat_1y as 
select * from aki f
where f.sequela="AKI" and 
(
0<= (select count(*)
     from aki n 
	 where n.studyid=f.studyid AND n.sequela=f.sequela="AKI" AND
     n.addate>f.addate AND (n.addate-f.addate)<365 )
and 
     not exists (select *
                 from   aki b
				 where  b.studyid=f.studyid AND b.sequela=f.sequela="AKI"   AND b.addate < f.addate AND (f.addate-b.addate)<365 AND 
                       1<=(select count(*) from aki a 
				      where  a.studyid=b.studyid AND a.addate>b.addate AND (a.addate-b.addate)<365))
);quit;   */

/* NO run bacause it takes time 
Add an AKI ORDER INDICATOR   */ 
/*proc sql;create table derived.aki2 as 
select f.* ,1+(select count(*) from derived.aki_norepeat_1y n where n.sequela="AKI" and n.studyid=f.studyid and n.addate<f.addate) as rank from derived.aki_norepeat_1y f
where f.sequela='AKI' 
union
select b.* from derived.aki_norepeat_1y b 
where b.sequela<>'AKI';
quit;   */
proc sort data=derived.aki2;
by studyid addate;
run; 
proc sql; create table aki3 as  
select *, sum(sequela="AKI") as AKI_counter from derived.aki2 
group by studyid;
quit;
/*  TEST: which of these person with AKI had AKI in wash in period  */
proc sql; 
create table wash_in_aki as 
select studyid, addate, sequela,dis from dad_coh3.hospital_temp 
where studyid in (select studyid from dad_coh3.hospital_temp where sequela="AKI" and year(addate)=2004) 
order by studyid;
quit; 
proc sql;  
create table WASH_IN_TEST as 
select * from aki3 where studyid in (select studyid from wash_in_aki) and year(addate)=2005  ;
quit; 
proc sql; select count(distinct studyid ) as sample from WASH_IN_TEST; quit; 
proc sql; select count(*) as sample from WASH_IN_TEST where sequela="AKI"; quit;
proc sql ;create table temp as 
select * from aki3  where studyid in (select studyid from WASH_IN_TEST); quit; 
proc sql; select count(*) from temp where sequela="AKI" ; quit; 
proc sql; create table temp2 as 
select * from temp 
group by studyid
having count(studyid)>1;
quit; 



/*   #############################          */

/*  */
proc sql; select count (distinct studyid) as sample from aki3 ;
proc sql; select count (*) as sample from aki3 where sequela="AKI"; quit; /* TOTAL RECORDS OF AKI that met the definition */ 

/*  individuals with Only one AKI.   */
proc sql ;create table temp as 
select * from aki3
where sequela="AKI" 
group by studyid
having count(studyid)=1;
quit;
proc sql; select count(distinct studyid) as sample from temp; quit; 
proc sql; select count(*) as sample from temp where sequela="AKI"; quit; 


/*  individuals with multiple AKI. in two ways: the data time2next_ibs is actually the cases with repeated IBS. or as follows   */
proc sql ;create table multiple_AKI as 
select * from aki3
where sequela="AKI" 
group by studyid
having count(studyid)>1;
quit;
proc sql; select count(distinct studyid) as sample from multiple_AKI; quit; 
proc sql; select count(*) as sample from multiple_AKI where sequela="AKI"; quit; 

/* create a file for FREquency tables  */
/*  */
data aki3;  /* this is temporariy to learn how to use sex as character in Proc report   */
set aki3;
if sex='F' then sex2=1; else if sex='M' then sex2=2; else if sex='U' then sex2=.;
if aki_counter>5 then aki_counter=6; /* 6+  */
run; 

/*  */

DATA TEMP_FREQ;
SET aki3;
BY STUDYID;
IF FIRST.STUDYID;
RUN; 
/* create a table that includes male%, age (mean,max),..  */
proc report data=aki3 out=aki3_out1 ;
column studyid n sex2 add_age;
define studyid/group noprint;
define n/ noprint;
define sex2/mean noprint;
define add_age /min noprint;  /*  check this is the first AKI date and not other FBIS for each given FBI WWWWWWWWWWWWWWWWWWWWWWWWWWWWOOOOOOOOOOOOOOOOOrk*/
run; 
data aki3_out1;set aki3_out1; if n>5 then n=6; run; 
proc freq data=aki3_out1;
table n*sex2/nocum nopercent nocol out=aki3_sexdata outpct;
run; 
data aki3_sexdist;
set aki3_sexdata;
where sex2=2;
nhos_ad=n;
nmales=count;
pctMales=round(pct_row,0.1);
drop n sex2 percent  pct_row pct_col;
run; 
proc print data=aki3_sexdist;
run; 
proc report data=aki3_out1 out=aki3_age;
column n n=n_ind ('age' add_age=mean_age add_age=min_age add_age=max_age add_age=p10_age add_age=p90_age);
define n/group 'hospital admissions';
define n_ind/n;
define mean_age/analysis mean 'mean';
define min_age/analysis min 'min';
define max_age/analysis max 'max';
define p10_age/analysis p10 'p10';
define p90_age/analysis p90 'p90';
run; 
data aki3_age;
retain nhos_ad n mean_age min_age max_age p10_age p90_age ;
set aki3_age;
n=n_ind;
drop n _break_;
*format mean_age f8.1; 
run; 
proc print data=aki_charact;
run; 
data aki_charact;
retain n_ind nhos_ad nmales pctmales mean_age min_age max_age p10_age p90_age;
merge aki3_age aki3_sexdist;
pctMales=round(pctmales,0.1);
mean_age=round(mean_age,0.1);
run; 
proc report data=aki_charact;
column nhos_ad   n_ind ('Male' nmales pctmales) ('Age at hospital admission' mean_age min_age max_age p10_age p90_age );
define nhos_ad/display 'No. of hospital admissions';
define n_ind/display 'No. of Individuals';
define nmales /display 'N';
define pctmales/display '%';
define mean_age /display 'Mean';
define min_age /display;
define max_age /display;
define p10_age/display;
define p90_age/display;
run; 
/*   #####################################       
   
                 number of AKIs per 100,000 persons
*/
/*proc freq data=aki3;
tables add_year*cohort/out=nom_coh (rename=(count=aki_num));
run;*/
 proc freq data=aki3;
tables add_year/out=nom (rename=(count=aki_num));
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
data aki_year;
merge denom_tot nom;
aki_prev=round(aki_num*100000/tot_reg,0.1);
run; 
PROC sgplot DATA=aki_year noautolegend ; 
title "Frequency of AKI hospitalizations per 100,000 person-year";
vline  add_year/ response=aki_prev stat=sum limitstat=stderr markers lineattrs=(thickness=2) legendlabel="" datalabel=aki_prev ;
yaxis label='No. of AKI per 100,000 person-year';
xaxis label=" ";
RUN;
/* COMPARION OF COHORT 1 AND COHORT 3 */
proc freq data=aki3 (where=(cohort=1));
tables add_year/out=nom_coh1 (RENAME= (count=aki_num_coh1));
run; 
proc freq data=aki3 (where=(cohort=3));
tables add_year/out=nom_coh3 (RENAME= (count=aki_num_coh3));
run; 
data aki_year_coh1;
merge denom_coh1_2  nom_coh1;
aki_prev_coh1=int(aki_num_coh1*100000/p_time_coh1);
run; 
data aki_year_coh3;
merge denom_coh3_2  nom_coh3;
aki_prev_coh3=int(aki_num_coh3*100000/p_time_coh3);
run; 
data aki_year_coh;
merge aki_year_coh1 aki_year_coh3 aki_year;
run; 
PROC sgplot DATA=aki_year_coh  ; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
title "Frequency of AKI hospitalizations per 100,000 person-year";
*vline  year/ response=aki_prev  limitstat=stderr markers lineattrs=(thickness=2 color='blue') legendlabel="Overall"  ;
vline  add_year/ response=aki_prev_coh1  limitstat=stderr markers lineattrs=(thickness=2 color='red') legendlabel="Exposed"  datalabel=aki_prev_coh1;
vline  add_year/ response=aki_prev_coh3  limitstat=stderr markers lineattrs=(thickness=2 color='black') legendlabel="Unexposed"  datalabel=aki_prev_coh3;
yaxis label='No. of AKI per 100,000 person-year';
xaxis label="";
keylegend /title='cohort: ';
RUN;

/* FREQUENCY BY AGE   */


/*proc  sql ;create table test as 
select *, count(studyid) as n from aki3
group by studyid;
quit; */

proc freq data=temp_freq;
tables aki_counter*sex /nopercent nocol;
run; 
PROC MEANS DATA=TEMP_FREQ min max mean p10 p90 maxdec=1; /* Age at the first AKI report becauase here we selected the first line for each person. Age calculated based on the birth date  */
CLASS AKI_COUNTER;
VAR ADD_AGE ; /*   add_age is not in the Table     */
RUN; 
proc freq data=temp_freq;
tables aki_counter add_age_grp2/nopercent nocol;
run; 
proc freq data=temp_freq;
tables aki_counter*sex /nopercent nocol;
run; 
proc freq data=temp_freq;
tables aki_counter*add_age_grp/format=maskk. nopercent nocol norow;
format add_age_grp age_grpf.;
run; 





/*  TIME TO NEXT AKI  */
PROC SQL; CREATE TABLE time2next_AKI AS 
SELECT f.* , n.addate as next_date, n.sequela as next_sequela, N.RANK AS NEXT_RANK, n.addate-f.addate AS time2_same_seq
FROM AKI3 F, AKI3 N
WHERE F.STUDYID=N.STUDYID AND F.addate<=n.addate AND f.rownum<n.rownum AND f.sequela=n.sequela="AKI"	; 
QUIT; 
data time2next_AKI ;
set time2next_AKI;
*length graph_var $12; 
label graph_var='time btw'; 
label AKI_counter='# of AKI';
if aki_counter>5 then aki_counter=6; /* 6+  */
if rank=1 and next_rank=2 then graph_var="12"; else 
if rank=2 and next_rank=3 then graph_var="23"; else 
if rank=3 and next_rank=4 then graph_var="34"; else 
if rank=4 and next_rank=5 then graph_var="45"; else 
if rank=5 and next_rank=6 then graph_var="56";  
*keep studyid sequela addate next_sequela next_sequela aki_counter rank next_rank time2_same_seq;
run; 
data test ;
set time2next_AKI;
if RANK=1 AND NEXT_RANK=2;
*if aki_counter=2;
run; 
PROC MEANS DATA=time2next_AKI n median min max mean p10 p90 maxdec=1;
class graph_var aki_counter ;
VAR time2_same_seq ;
RUN; 



/*  SELECT REPEAT AKIs ONE MONTH AFTER THE FIRST ONE  (another way)   */ 
/*data readmision;
set time2next_AKI;
if rank=1 and 0<=time2_same_seq<=30 then AKI_1mflag=1;else AKI_1mflag=0;
if rank=1 and 30<time2_same_seq<=365 then AKI_12mflag=1;else AKI_12mflag=0;
if rank=1 and 365<time2_same_seq then AKI_1yflag=1;else AKI_1yflag=0;
run; 

proc sql; select count(distinct studyid) from readmision where AKI_1mflag=1; quit; 
proc sql; select count(*) from readmision where AKI_1mflag=1 and sequela="AKI"; quit; 

proc sql; select count(distinct studyid) from readmision where AKI_12mflag=1; quit; 
proc sql; select count(*) from readmision where AKI_12mflag=1 and sequela="AKI"; quit; 

proc sql; select count(distinct studyid) from readmision where AKI_1yflag=1; quit; 
proc sql; select count(*) from readmision where AKI_1yflag=1 and sequela="AKI"; quit; */



/* Histograms   */
/*PROC univariate DATA=time2next_AKI;
class aki_counter;
where RANK=1 AND NEXT_RANK=2 and time2_same_seq<1200;
VAR time2_same_seq ;
histogram time2_same_seq /nrow=5 odstitle="kjfkldjflerjgferjg";
ods select histogram;
RUN; 
/* using another Proc   
PROC sgpanel DATA=time2next_AKI;
panelby aki_counter/ rows=5 layout=rowlattice;
where RANK=4 AND NEXT_RANK=5 ;
histogram time2_same_seq  ;
RUN; */

/* Again Proc Univariate  */
ods grahics on /height=1000px width=900px; 
/* this tables was created to represent time in year. but the result histograms are not very interesting 
data time2next_AKI;
set time2next_AKI;
time2_same_seq2=time2_same_seq/365;
run; */
proc sort data=time2next_AKI;
by  cohort AKI_COUNTER  graph_var ; run; 
proc report data=time2next_AKI out=test_out nowindows;
column   cohort graph_var (time2_same_seq=meant time2_same_seq=stdt time2_same_seq=mint time2_same_seq=maxt);
define cohort /group;
define meant /analysis mean 'mean';
define stdt/analysis std 'std';
define graph_var /group '';
define mint/analysis min 'min';
define maxt/analysis max 'max';
break after cohort /summarize skip ol;
rbreak after /summarize dol dul;
compute after;
cohort='mean:';
endcomp;
run; 
PROC univariate DATA=time2next_AKI noprint ; 
class AKI_COUNTER  graph_var ;
where time2_same_seq2<1100 ;
VAR time2_same_seq ;
histogram time2_same_seq /vscale=percent nrows=5 ncols=5  endpoints=(365 to 1100 by 90)  odstitle="  " vaxisLabel="Percent"; *midpoints=30 to 1200 by 90   ;
title " ";
label time2_same_seq="Time to next AKI (each bin represents 90 days)";
format aki_counter aki_counterf.; 
*inset std (5.1);  /*  wwwwwwwwwork*/
RUN; 
PROC univariate DATA=time2next_AKI noprint; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
class AKI_COUNTER  graph_var ;
where time2_same_seq<90 ;
VAR time2_same_seq ;
histogram time2_same_seq /vscale=percent nrows=5 ncols=5   endpoints=(0 to 90 by 7) odstitle="  " vaxisLabel="Percent"; *midpoints=30 to 1200 by 90;
title " ";
label time2_same_seq="Time to next AKI (each bin represents 7 days) ";
format aki_counter aki_counterf.; 
RUN; 
proc means data=time2next_AKI median;
where time2_same_seq<90 ;
var tdays;
run; 
PROC univariate DATA=time2next_AKI noprint; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
*class AKI_COUNTER  graph_var ;
where time2_same_seq<90 ;
VAR tdays ;
histogram tdays /vscale=percent nrows=5 ncols=5   endpoints=(0 to 90 by 1) odstitle="  " vaxisLabel="Percent"  ; *midpoints=30 to 1200 by 90;
title "Length of stay for individuas with two AKI related hospitalizations within 90 days";
label tdays="Length of stay (days)";
*inset std (5.1);  /*  wwwwwwwwwork*/
RUN; 
/*   HISTOGRAMS BY SEX   */ 
ods grahics on /height=500px width=600px; 
PROC univariate DATA=time2next_AKI noprint; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
class sex  graph_var ;
where aki_counter=6 and time2_same_seq<1100 and sex ne "U";
VAR time2_same_seq ;
histogram time2_same_seq /odstitle="# of Aki=6" nrows=2 ncols=6   endpoints=(0 to 1100 by 90)  vaxisLabel="Percent"; *midpoints=30 to 1200 by 90;
*title " Individuals with Six AKI  ";
label time2_same_seq="Time to next AKI";
*inset std (5.1);  /*  wwwwwwwwwork*/
RUN; 
ods graphics off; 
proc sgplot data=temp;
histogram time2_same_seq/vscale=;
run; 
/*   HISTOGRAMS BY age_groups   */ 
ods grahics on /height=500px width=600px; 
PROC univariate DATA=time2next_AKI noprint; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
class add_age_grp2   ;
where  time2_same_seq<1100 ;
VAR time2_same_seq ;
histogram time2_same_seq /odstitle=" " nrows=3 ncols=1   endpoints=(0 to 1100 by 90)  vaxisLabel="Percent"; *midpoints=30 to 1200 by 90;
*title " Individuals with Six AKI  ";
label time2_same_seq="Time to next AKI";
format add_age_grp2 age_grp2f.;
RUN; 
/* Age groups and order of AKI   */
PROC univariate DATA=time2next_AKI noprint; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
class add_age_grp2  graph_var ;
where  time2_same_seq<1100 and aki_counter=3;
VAR time2_same_seq ;
histogram time2_same_seq /odstitle=" " nrows=3 ncols=2   endpoints=(0 to 1100 by 90)  vaxisLabel="Percent"; *midpoints=30 to 1200 by 90;
*title " Individuals with Six AKI  ";
label time2_same_seq="Time to next AKI";
format add_age_grp2 age_grp2f.;
RUN; 
/*   */
ods graphics off; 
proc sgplot data=temp;
histogram time2_same_seq/vscale=;
run; 




/* ************
***********         */
/*  TIME TO NEXT OUTCOME AFTER AKI  */
PROC SQL; CREATE TABLE time2next_FROMAKI AS 
SELECT f.* , n.addate as next_data, n.sequela as next_sequela, N.RANK AS NEXT_RANK, n.addate-f.addate AS time2_NEXT_seq
FROM AKI3 F, AKI3 N
WHERE F.STUDYID=N.STUDYID AND F.addate<=n.addate AND f.rownum<n.rownum	; 
QUIT; 
data time2next_FROMAKI;
set time2next_FROMAKI;
if aki_counter>5 then aki_counter=6; /* 6+  */
run; 
proc sql ;
create table time2next_fromAKI2 as 
select * from time2next_fromAKI 
where (sequela="AKI" ) or (next_sequela="AKI" and time2_next_seq=0);
/* OR part to catch those cases where IBS and another sequela reported at the same hoapital admission, but the row of IBS comes after another */ 
quit;  
/* Time to next sequela */
data time2next_fromAKI3 ;
set time2next_fromAKI2 ;
if next_sequela="AKI" then new_sequela=sequela; else new_sequela=next_sequela;
run; 
proc means data=time2next_fromAKI3 N mean P10 P90 ;
where new_sequela ne "AKI" ;
var time2_next_seq;
run; 
data AKI_HUS;
set time2next_fromAKI3;
if sequela="AKI" and next_sequela="HUS" then ind='AKI_HUS';
if sequela="AKI" and next_sequela="AKI" then ind='AKI_AKI';
if sequela="HUS" and next_sequela="AKI" then ind='HUS_AKI';
if sequela="HUS" and next_sequela="HUS" then ind='HUS_HUS';
run; 
PROC FREQ DATA=AKI_HUS;
TABLES IND/FORMAT= MASKK. nopercent nocol norow list out=newlist;
RUN; 
DATA TEST;  /*  DESCRIBE THESE TWO FILES. IMPORTANT INFO   */
SET AKI_HUS;
IF NEXT_SEQUELA='HUS';RUN; 
DATA TEST2;
SET AKI_HUS;
IF SEQUELA='HUS';RUN;
/*    */ 





/*DATA RANK12;
SET time2next_AKI;
IF RANK='2' AND NEXT_RANK='3' and aki_counter=3;
RUN; 
PROC MEANS DATA=RANK12 n min max mean p10 p90 ;
VAR time2_same_seq ;
RUN;
proc freq data=ibs2 (where=(sequela="IBS"));
tables add_year /out=freqouth2 ;
run; 
data freqouth2_2;
set freqouth2;
if 0<count<5 then count=.;
run; 
proc sgplot data=freqouth2_2;
title " ";
series x=add_year y=count / datalabel markers lineattrs=(thickness=2) ;
xaxis label="Addmision year " values=(2002 to 2016 by 1);
yaxis label="Frequency of IBS reports" ;
run; */
/*

/* Time from IBS to next sequela, including IBS. we need to account for reports at thesame day. */

/* distribution of time to next sequela  */   /*  We can't use this file to calculate time to next ibs (by replacing ne with eq IBS, because this is not counting for the cases when
  Ibs is not directly after an IBS (means that new_seq only count the cases with repeated IBS right after IBS but if someone has IBS A and IBS we willl mis it */
proc freq data=time2next_fromibs2 (where=(new_sequela ne "IBS")) ;
title "Time from IBS to a next diferent sequela";
tables tnext_cat/nocum sparse out=freqouth3;
format tnext_cat t.;
run; 
data freqouth3_2;
set freqouth3;
if 0<count<5 then count=.;
run; 
proc sgplot data=freqouth3_2;
vbarparm category=tnext_cat response=count/datalabel ;
run; 
/* time to next IBS   */
data time2next_ibs;
set time2next_same_sequela ;
where sequela= "IBS" ;
run; 
proc means data=time2next_ibs mean median p10 p90; 
var time2_same_seq;
run; 
proc freq data=time2next_ibs  ;
title "Time from IBS to a subsequent IBS";
tables tnext_cat/nocum sparse out=freqouth4;
format tnext_cat t.;
run; 
data freqouth4_2;
set freqouth4;
if 0<count<5 then count=.;
run; 
proc sgplot data=freqouth4_2;
vbarparm category=tnext_cat response=count/datalabel ;
run; 







/*  TEST. READDMISSIONS WHITHIN A MONTH ARE REMOVED  */
proc sql ;
create table derived.within_212m as /* this dat is being saved on the folder because we need to use it in MSp file  */
select n.* 
, case when exists ( select f.studyid from aki3 f 
where f.studyid=n.studyid and 
f.rownum<n.rownum and
f.sequela=n.sequela and 
f.addate<=n.addate and 
n.addate-f.addate<=30) then 1 else 0 end as hos_FLAG from aki3 n; quit;  
data dad_coh3.test_repeatad;
set test;
run; 
proc sql; select count (distinct studyid) from dad_coh3.test_repeatad; quit; 
proc sql; select count (*) from dad_coh3.test_repeatad where sequela="AKI"; quit; 
data test2 ;
set dad_coh3.test_repeatad ;
if sequela="AKI";
run;
proc sql ;create table multiple_AKI_test as 
select * from test
where sequela="AKI" 
group by studyid
having count(studyid)>1;
quit;
proc sql; select count(distinct studyid) as sample from multiple_AKI_test; quit; 

proc sql; select count (distinct studyid) from test where sequela="AKI" and hos_flag=1; quit; 
proc sql; select count (*) from test where sequela="AKI" and hos_flag=1; quit; 

 
data aki3_test;
set dad_coh3.test_repeatad;
if sequela="AKI" and hos_flag =0;
run; 
proc sql; create table aki3_test2 as  
select *, sum(sequela="AKI") as AKI_counter_test from aki3_test
group by studyid;
quit;

proc sort data=aki3_test2;by studyid; run; 
DATA TEMP_FREQ_test;
SET aki3_test2;
BY STUDYID;
IF FIRST.STUDYID;
if aki_counter_test>5 then aki_counter_test=6; /* 6+  */
RUN; 
proc freq data=temp_freq_test;
tables aki_counter_test /nopercent nocol;
run; 
PROC SQL; CREATE TABLE time2next_AKI_test2 AS 
SELECT f.* , n.addate as next_date, n.sequela as next_sequela, N.RANK AS NEXT_RANK, n.addate-f.addate AS time2_same_seq
FROM AKI3_test2 F, AKI3_test2 N
WHERE F.STUDYID=N.STUDYID AND F.addate<=n.addate AND f.rownum<n.rownum AND f.sequela=n.sequela="AKI"	; 
QUIT; 
data time2next_AKI_test2 ;
set time2next_AKI_test2;
*length graph_var $12; 
label graph_var='time btw'; 
label AKI_counter='# of AKI';
if aki_counter_test>5 then aki_counter_test=6; /* 6+  */
if rank=1 and next_rank=2 then graph_var="12"; else 
if rank=2 and next_rank=3 then graph_var="23"; else 
if rank=3 and next_rank=4 then graph_var="34"; else 
if rank=4 and next_rank=5 then graph_var="45"; else 
if rank=5 and next_rank=6 then graph_var="56";  
*keep studyid sequela addate next_sequela next_sequela aki_counter rank next_rank time2_same_seq;
run; 
PROC univariate DATA=time2next_AKI_test2 noprint; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
class AKI_COUNTER_test  graph_var ;
where time2_same_seq<1100 ;
VAR time2_same_seq ;
histogram time2_same_seq /vscale=percent nrows=5 ncols=5   endpoints=(0 to 1100 by 90) odstitle="  " vaxisLabel="Percent"; *midpoints=30 to 1200 by 90;
title " ";
label time2_same_seq="Time to next AKI (each bin represents 90 days)";
*format aki_counter aki_counterf.; 
*inset std (5.1);  /*  wwwwwwwwwork*/
RUN; 
PROC univariate DATA=time2next_AKI_test2 noprint; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
title "Time to next AKI (readmissions within a month exceluded)";
class   graph_var ;
where time2_same_seq<1100 ;
VAR time2_same_seq ;
histogram time2_same_seq /vscale=percent nrows=1 ncols=5   endpoints=(0 to 1100 by 90) odstitle=" Time to next AKI (readmissions within a month exceluded) " vaxisLabel="Percent"; *midpoints=30 to 1200 by 90;
title " ";
label time2_same_seq="Time to next AKI (each bin represents 90 days)";
*format aki_counter aki_counterf.; 
*inset std (5.1);  /*  wwwwwwwwwork*/
RUN; 
PROC univariate DATA=time2next_AKI noprint; /*      why the means of this proc is different from Proc means (above) WWWWWWWWWWWWWWWWWWWWWWWWWWOooooork   */
title "Time to next AKI (All AKI related addmissions included)";
class   graph_var ;
where time2_same_seq<1100 ;
VAR time2_same_seq ;
histogram time2_same_seq /vscale=percent nrows=1 ncols=5   endpoints=(0 to 1100 by 90) odstitle=" Time to next AKI (All AKI related addmissions included) " vaxisLabel="Percent"; *midpoints=30 to 1200 by 90;
title " ";
label time2_same_seq="Time to next AKI (each bin represents 90 days)";
*format aki_counter aki_counterf.; 
*inset std (5.1);  /*  wwwwwwwwwork*/
RUN;

PROC MEANS DATA=time2next_AKI_test n median min max mean p10 p90 maxdec=1;
class graph_var aki_counter ;
VAR time2_same_seq ;
RUN; 



/*  */
