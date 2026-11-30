/* Cleaning MSP data 
/* Author: Mahmood Gohari

libname msp_coh1  "R:\mgohari-15-180\Data_trans\msp\cohort1";
libname msp_coh3  "R:\mgohari-15-180\Data_trans\msp\cohort3";
libname reg_coh1 "R:\mgohari-15-180\Data_trans\registry\cohort1";

/*     */
/*  REMOVE RECORDS FOR THOSE HAD NO INFO IN REGISTRY DATASET. THE ARE TWO GROUPS OF THEM. ONE GROUP ARE LABELING BY PUTTING "U" IN THE STUDYID (INSTEAD OF STARTING WITH S)IN THE ORIGINAL PANORAMA FILE WE RECEIVED. THE SECOND GROUP ARE THOSE WHO 
    HAD NO REGISTRY DATA. */
proc sort data=msp_coh1.msp_coh1_tot; by studyid servdate; run; 
/* Merge demographic and regisstry data.  */ 
data demfull_registrynotfull (drop =  startday_03 startday_04 startday_05 startday_06 startday_07 startday_08 startday_09 startday_10 
startday_11 startday_12 startday_13 startday_14 startday_15 startday_16
                     daysreg_03 daysreg_04 daysreg_05 daysreg_06 daysreg_07 daysreg_08 daysreg_09 daysreg_10 daysreg_11 daysreg_12 daysreg_13 daysreg_14 daysreg_15 daysreg_16 source version linefeed seqno  DOBYYYY DOBMM );
merge reg_coh1.combine_registery (in=A) reg_coh1.DEMOGRAPHIC (in=B); 
BY STUDYID;
if B;
run;
data dem_registery_date_temp1;
set reg_coh1.dem_registery_date_1;
drop startday_03 startday_04 startday_05  startday_06 startday_07 startday_08 startday_09 startday_10 startday_11 startday_12 startday_13 startday_14 startday_15 startday_16
                     daysreg_03 daysreg_04 daysreg_05 daysreg_06 daysreg_07 daysreg_08 daysreg_09 daysreg_10 daysreg_11 daysreg_12 daysreg_13 daysreg_14 daysreg_15 daysreg_16 source version linefeed seqno startday_03_date startday_04_date startday_05_date startday_06_date startday_07_date startday_08_date startday_09_date startday_10_date
                      startday_11_date startday_12_date startday_13_date startday_14_date startday_15_date startday_16_date DOBYYYY DOBMM; /*  type of the variable for "version" is different in reg and msp, so delete one */ 
run; 
proc sort data=demfull_registrynotfull; by studyid ; run;  /*   why the merge size is bigger than B data? there are some studyids in REg_demog but they have no MSP records (n=146) */
data msp_coh1_temp1 (drop= linefeed servdate version  );
merge msp_coh1.msp_coh1_tot (in=A) demfull_registrynotfull  (in=B); 
by studyid;
if B;
servdate2= input (servdate, yymmdd8.);
format servdate2 yymmdd8.;
run;
/*    test: who were removed? these are individuals with studyid starting with "u". these individuals were labeled diferently by popdata to show they had no data in Registery datasets   */
proc sql ; create table removed as 
select * from demfull_registrynotfull where studyid not in (select studyid from msp_coh1_temp1);
quit; 
proc sql ; create table removed as 
select * from msp_coh1_temp1 where studyid not in (select studyid from demfull_registrynotfull);
quit; 
proc sql ; create table tets as 
select * from msp_coh1_temp1 where studyid not in (select studyid from msp_coh1.msp_coh1_tot);
quit;
proc sql ; create table tets as 
select * from reg_coh1.combine_registery where studyid not in (select studyid from msp_coh1.msp_coh1_tot);
quit;
proc sql ; create table tets as 
select * from reg_coh1.DEMOGRAPHIC where studyid not in (select studyid from msp_coh1.msp_coh1_tot);
quit;
proc sql ; select count(distinct studyid) from tets as sample;
quit;
/*  ##################################  **/
 /* TEST:   */
data test;
set msp_coh1_temp1;
if tot_reg=0 OR tot_reg=.;
run; 
proc sql ;
select count (distinct studyid) as sample  from test;
quit; 
/*  Remove those WITH NO REGISTERY DATA OR  ZERO REGISTERY DATA  *########################################  
data msp_coh1_temp2;
set  msp_coh1_temp1;
if tot_reg ne 0 and tot_reg ne .;
run; */

/*     REMOVE THOSE DUPLICATE ROWS WITH ALL THE SAME EXCEPT SERVUNITS   */ 
proc sort data=msp_coh1_temp1 out=msp_coh1_temp2 nodupkey dupout=msp_coh1_temp1_removed; by studyid servdate2 feeitem icd9 icd9_1 icd9_2 icd9_3 icd9_4  ; run; 
/*  COHORT 1 DEFINE SEQUELA AND CREATE A ROW FOR EACH SEQUELA ICD CODE. SINCE FILES OF COHORT 1 AND COHORT 3 ARE BIG, THE PROCESS IS SEPERATED FOR SAKE OF OPERATIONAL TIME AND PERFORMANCE */ 
data msp_coh1_seq;
set msp_coh1_temp2;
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
num_seq_pervisit=0;/* the number of sequalae in each visit time (so it could be a number between 1 to 5 )*/
do i=1 to dim (diag);
    if whichc(diag[i],of icd(*))>0 THEN DO;
       num_seq_pervisit+1;
	   dis=diag[i];
       output;
	 end;
	 END;
	 IF TOT_REG NE 0 OR TOT_REG NE .;
	 run;
	 /* LABELING SEQUELAE   */
data msp_coh1_seq ;
length sequela $30;
set msp_coh1_seq;
retain studyid; 
if dis="584"   then sequela="AKI" ;
if dis="28311" then sequela="HUS";
if dis='2873'  then sequela= "TTP";
if dis="356" or dis='357' then sequela="GBS/MGS/CIDP";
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
run; 
/*###############################  */ 
/*  REFORMAT THE DATE TO BE COMPARABLE WITH THE DATE IN HOSPITAL DATASET 
data msp_coh1_seq;
set msp_coh1_seq;
servdate2= input (servdate, yymmdd8.);
format servdate2 yymmdd8.;  
run; */
/* SINCE THERE ARE MULTIPLE ROWS FOR EACH VISIT DUE TO FEEITEMS, TO HAVE SAMPLE SIZEs OR OTHER CALCULATIONS, WE FIRST SELCT ONLY ONE ROW FOR EACH PERSON-VISIT  */
proc sql;
create table msp_coh1_seq2 as 
select * from msp_coh1_seq
group by studyid, servdate2
having row_num=min(row_num);/* or having count(distinct servdate)=1 */
quit; 
/* FLAGG CASES WITH THE SAME DISEASE REPORTED AT THE SAME DATE. there is zero record    */
proc sort data=msp_coh1_seq2 out=msp_coh1_seq3 nodupkey dupout=temp_removed; by studyid servdate2  ; run; 
/*  second way  */
/*proc sort data=msp_coh1_seq2;
by studyid servdate2;
run;
proc sql ;
create table msp_coh1.msp_coh1_seq3 as 
select n.* 
, case when exists ( select f.studyid from msp_coh1_seq2 f 
where (
f.studyid=n.studyid and 
f.row_num<n.row_num  AND
f.dis=n.dis and 
f.servdate2=n.servdate2 )) then 1 else 0 end as repeated_flag from msp_coh1_seq2 n; quit;  
proc freq data=msp_coh1.msp_coh1_seq3;tables repeated_flag;run;
data msp_coh1_seq4;
set msp_coh1.msp_coh1_seq3;
if repeated_flag=0;
run; */

/*    add a counter to count THE NUMBER OF SEQUELA FOR EACH STUDYID, INCLUDING MULTIPLE CODES IN ONE DATE )THIS COUNTER IS NOT THE NUMBER OF ADDMISION DATES) */ 
/*data msp_coh1_seq4;
set msp_coh1_seq4;
seq_perperson+1;
by studyid;
if first.studyid then seq_perperson=1;
run;*/
proc sql; create table msp_coh1_seq4 as 
select *,count(*) as seq_perperson, count(distinct servdate2) as No_visit_perperson from msp_coh1_seq3
group by studyid;
quit;
data msp_coh1_seq4_2;
set msp_coh1_seq4;
by studyid;
if first.studyid; 
run; 
proc freq data=msp_coh1_seq4_2;
tables No_visit_perperson;
run; 
/* TEST */
proc sql ; create table test as 
select * from msp_coh1_seq4 where studyid in (select studyid from msp_coh1_seq4 where No_visit_perperson=440);
quit; 
/* test: to ensure all rows inTest file are from distinct visits */
proc sql; create table test2 as select * from test 
group by studyid,servdate2
having count(distinct servdate2)>1;quit; 




/* THE NUMBER of SEQUELAE RECORDS IN Msp (COHORT1)  */
proc sql ;
select count (*) from msp_coh1_seq2 as sample;
quit; 
/* sample size of SEQUELAE RECORDS IN MSP (COHORT1)  */
proc sql ;
select count (DISTINCT STUDYID) from msp_coh1_seq2 as sample;
quit;
/* #################################    */ 
/* time to next visit for the same sequelae. Due to large dataset, I first excluded those with only one service date. this would be similar to finding multiple records in Panorama part. */
proc sql;
create table multiple_visit as
select * from msp_coh1_seq2
group by studyid 
having count(studyid)>1;
quit;
proc sql ;
select count (*) from multiple_visit as sample;
quit; 
proc sql ;
select count (distinct studyid) from multiple_visit as sample;
quit; 
/*  if we have two records exact records of a sequela at the same date, this code will give us two rows for them.  that ww might not want. actualy we dont want the same FBI reports at the same date for a person. 
    so, we may need to remove these rows before getting to this stage. How to remove them: 

proc sql ; create table repeated_sequela as 
select n.*, case when exists (
select f.studyid from multiple_visit f
where 
f.studyid=n.studyid AND
f.servdate2=n.servdate2 AND
f.dis=n.dis AND
f.rownum<n.rownum ) then 1 else 0 end as repeated_flag from multiple_visit n; 
quit; 

proc sql; create table repeated_sequela_temp as 
select studyid from repeated_sequela 
where studyid in (select studyid from repeated_sequela where repeated_flag=1);
quit; 
proc freq data=repeated_sequela;
tables repeated_flag;
run; 
*/ 
/*  Time to next visit for the same sequelae*/ 
PROC SQL; CREATE TABLE msp_coh1.msp_time2next_same_visit AS 
SELECT f.studyid, f.* , n.servdate2, n.servdate2-F.servdate2 AS time2_same_visit
FROM multiple_visit F, multiple_visit N
WHERE F.STUDYID=N.STUDYID AND F.dis=N.dis AND F.servdate2<=n.servdate2 AND  F.rownum<N.rownum AND
NOT EXISTS (SELECT B.servdate2 FROM multiple_visit B 
            WHERE B.STUDYID=F.STUDYID AND
            B.servdate2>F.servdate2 AND B.servdate2< N.servdate2 AND
			B.dis=F.dis)
			; 
QUIT; 
/* test: to find the same disease reported at the same date. This test has been done already using proc sort and NODUPKEY option   */ 
data test;
set  msp_coh1.msp_time2next_same_visit;
if time2_same_visit=0;
run;
/*   ########################################################################  */
/* distributuion of TIME TO NEXT SAME SEQUELA */
ods rtf file="U:\results\Sequelae histograms from MSP.rtf";
proc univariate data=msp_coh1.msp_time2next_same_visit (where=(sequela="AKI"));
title "Time to next AKI in MSP";var time2_same_visit;
where time2_same_visit <960;
histogram time2_same_visit /endpoints=(0 to 960 by 60) vscale=count barlabel=count ;
run;
proc univariate data=msp_coh1.msp_time2next_same_visit (where=(sequela="HUS"));
title "Time to next HUS in MSP";var time2_same_visit;
where time2_same_visit <60;
histogram time2_same_visit /endpoints=(0 to 60 by 60) vscale=count barlabel=count ;
run;
proc univariate data=msp_coh1.msp_time2next_same_visit (where=(sequela="TTP"));
title "Time to next TTP in MSP";var time2_same_visit;
where time2_same_visit <240;
histogram time2_same_visit /endpoints=(0 to 240 by 60) vscale=count barlabel=count ;
run;
proc univariate data=msp_coh1.msp_time2next_same_visit (where=(sequela="IBS"));
title "Time to next IBS in MSP";var time2_same_visit;
where time2_same_visit <980;
histogram time2_same_visit /endpoints=(0 to 980 by 60) vscale=count barlabel=count ;
run;
proc univariate data=msp_coh1.msp_time2next_same_visit (where=(sequela="Celiac disease"));
title "Time to next Celiac disease in MSP";var time2_same_visit;
where time2_same_visit <780;
histogram time2_same_visit /endpoints=(0 to 780 by 60) vscale=count barlabel=count ;
run;
proc univariate data=msp_coh1.msp_time2next_same_visit (where=(sequela="Reactive Arthritis"));
title "Time to next Reactive Arthritis in MSP";var time2_same_visit;
where time2_same_visit <780;
histogram time2_same_visit /endpoints=(0 to 780 by 60) vscale=count barlabel=count ;
run;
/* in shorter intervals   */
ods table histogram=want;
proc univariate data=msp_coh1.msp_time2next_same_visit (where=(sequela="Reactive Arthritis"));
title "Time to next Reactive Arthritis in MSP";var time2_same_visit;
where time2_same_visit <600;
histogram time2_same_visit /endpoints=(0 to 600 by 7) vscale=count  ;
run; 

ods rtf close; 
/*  Histogram for REACTIVE ARTHRITIS */
data RA;
set msp_coh1.msp_time2next_same_visit;
where sequela="Reactive Arthritis" ;
run; 
data RA2;
set RA;
by Studyid;
if first.studyid then count_dis=0;
count_dis+1;
run; 
/* time from the first to the second RA    */ 
proc sort data=RA;
by studyid servdate;
run; 
data RA_711;
set msp_coh1.msp_time2next_same_visit;
where dis="711" ;
run; 
data RA_714;
set msp_coh1.msp_time2next_same_visit;
where dis="714" ;
run;
data RA_696;
set msp_coh1.msp_time2next_same_visit;
where dis="696" ;
run;
data RA_first;
set RA;
by studyid;
if first.studyid;
run;  
/*ods table histogram=want; /* export data of the histo the the table want   */
ods rtf file="u:\results\histogram.rtf";
ods select histogram ; /* suppres the tables and only shows the hiostogram  */ 
proc univariate data=RA;
title "Time to next Reactive Arthritis (total of the three icd 9 codes 696, 711, and 714 in MSP";var time2_same_visit;
where time2_same_visit <1500;
histogram time2_same_visit /endpoints=(0 to 1500 by 60) vscale=count barlabel=count ;
run;
ods select histogram ;
proc univariate data=RA;
title "Time to next Reactive Arthritis (total of the three icd 9 codes 696, 711, and 714 in MSP  WEEKLY";var time2_same_visit;
where time2_same_visit <60;
histogram time2_same_visit /endpoints=(0 to 60 by 7) vscale=count barlabel=count ;
run; 
ods select histogram ;
proc univariate data=RA_first;
title "Time to second Reactive Arthritis from the first one (total of the three icd 9 codes 696, 711, and 714 in MSP";var time2_same_visit;
where time2_same_visit <1500;
histogram time2_same_visit /endpoints=(0 to 1500 by 60) vscale=count barlabel=count ;
run;
ods select histogram ;
proc univariate data=RA_first;
title "Time to second Reactive Arthritis from the first (total of the three icd 9 codes 696, 711, and 714 in MSP";var time2_same_visit;
where time2_same_visit <60;
histogram time2_same_visit /endpoints=(0 to 60 by 7) vscale=count barlabel=count ;
run; 
ods select histogram ;
proc univariate data=RA_711;
title "Time to next icd9=711 in MSP";var time2_same_visit;
where time2_same_visit <180;
histogram time2_same_visit /endpoints=(0 to 1500 by 60) vscale=count barlabel=count ;
run;
ods select histogram ;
proc univariate data=RA_711;
title "Time to next icd9=711 in MSP weekly";var time2_same_visit;
where time2_same_visit <35;
histogram time2_same_visit /endpoints=(0 to 60 by 7) vscale=count barlabel=count ;
run;
ods select histogram ; 
proc univariate data=RA_714;
title "Time to next icd9=714 in MSP";var time2_same_visit;
where time2_same_visit <1500;
histogram time2_same_visit /endpoints=(0 to 1500 by 60) vscale=count barlabel=count ;
run;
ods select histogram ;
proc univariate data=RA_714;
title "Time to next icd9=714 in MSP weekly";var time2_same_visit;
where time2_same_visit <60;
histogram time2_same_visit /endpoints=(0 to 60 by 7) vscale=count barlabel=count ;
run;
ods select histogram ;
proc univariate data=RA_696;
title "Time to next icd9=696 in MSP";var time2_same_visit;
where time2_same_visit <1500;
histogram time2_same_visit /endpoints=(0 to 1500 by 60) vscale=count barlabel=count ;
run;
ods select histogram ;
proc univariate data=RA_696;
title "Time to next icd9=696 in MSP weekly";var time2_same_visit;
where time2_same_visit <60;
histogram time2_same_visit /endpoints=(0 to 60 by 7) vscale=count barlabel=count ;
run;

ods rtf close;

 
/* ###################################################   */
/* INDIVIDUALS WHO HAVE RECORDS IN BOTH MSP AND HOSPITAL DATASETS    */
PROC SQL ;
CREATE TABLE TEMP_BOTH AS 
SELECT * FROM msp_coh1_seq2
WHERE STUDYID IN (SELECT STUDYID FROM HOSPITAL_TEMP5) ;
QUIT;
proc sql ;
select count (DISTINCT STUDYID) from TEMP_BOTH as sample;
quit; 
/* INDIVIDUALS WHO HAVE RECORDS IN MSP,BUT NOT IN HOSPITAL DATASET  */
PROC SQL ;
CREATE TABLE TEMP_MSP_NOTHOSP AS 
SELECT * FROM msp_coh1_seq2
WHERE STUDYID NOT IN (SELECT STUDYID FROM HOSPITAL_TEMP5) ;
QUIT;
proc sql ;
select count (DISTINCT STUDYID) from TEMP_MSP_NOTHOSP as sample;
quit; 
/* INDIVIDUALS WHO HAVE RECORDS IN MSP AND HOSPITAL DATASETS AT THE SAME DATE  */
PROC SQL ;
CREATE TABLE temp_both_samedate AS 
SELECT A.STUDYID, A.*, B.*
FROM TEMP_BOTH AS A 
, HOSPITAL_TEMP5 AS B 
WHERE A.STUDYID=B.STUDYID AND A.SERVDATE2=B.ADDATE; QUIT; 
proc sql ;
select count (DISTINCT STUDYID) from temp_both_samedate as sample;
quit; 
/* INDIVIDUALS WHO HAVE THE SAME SEQUELA RECORDS IN MSP AND HOSPITAL DATASETS AT THE SAME DATE  */
PROC SQL ;
CREATE TABLE temp_both_samedateSEQUELA AS 
SELECT A.STUDYID, A.*, B.*
FROM TEMP_BOTH AS A 
, HOSPITAL_TEMP5 AS B 
WHERE A.STUDYID=B.STUDYID AND A.SERVDATE2=B.ADDATE  AND A.SEQUELA=B.SEQUELA; QUIT; 
proc sql ;
select count (DISTINCT STUDYID) from temp_both_samedateSEQUELA as sample;
quit; 

/* FIND THOSE INDIV WITH ONLY ONE RECORDS OF REACTIVE ARTHRITIS   */
PROC SQL; 
CREATE TABLE SINGLE_RA AS
SELECT * FROM msp_coh1_seq2 
GROUP BY STUDYID 
HAVING  SUM(SEQUELA="Reactive Arthritis")=1;
QUIT;
proc sql;
select count (distinct studyid) from SINGLE_RA as sample;
quit; 
proc sql; create table test as 
 select * from reg_coh1.dem_registery_date_1 where studyid in (select studyid from SINLGE_RA);
 quit; 
 proc sort data=test;
 by studyid; 
 run; 
data temp_reg_msp;
merge single_RA (in=A) test (in=b);
by studyid;
if A;
run;  


data test10;
set temp_reg_msp;
array daysreg daysreg_03-daysreg_14;
do i=1 to dim (daysreg);
    if (datayr<daysreg[i] and daysreg) THEN DO;
       num_seq+1;
	   dis=diag[i];
       output;
	 end;
	 END;
	 IF TOT_REG NE 0 OR TOT_REG NE .;
	 run;

/* #################################################################################
	      ####################################################################

	                         CASE DEFINITIONS                              
	  ######################################################################*/

proc sql; 
create table test as 
select * from msp_coh1_seq4 f
where 
2<= (select count(*)
     from msp_coh1_seq2 n 
	 where n.studyid=f.studyid AND n.dis=f.dis AND
     n.servdate2>f.servdate2 AND (n.servdate2-f.servdate2)<=90 )
and 
     not exists (select *
                 from   msp_coh1_seq2 b
				 where  studyid=f.studyid AND b.dis=f.dis   AND b.servdate2 < f.servdate2 AND (f.servdate2-b.servdate2)<=90 AND 2<=(select count(*) from msp_coh1_seq2 a 
				      where  a.studyid=b.studyid AND a.servdate2>b.servdate2 AND (a.servdate2-b.servdate2)<=90));
quit; 
