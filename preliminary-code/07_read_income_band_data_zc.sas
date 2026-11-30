/*#This SAS code read census data and generate the incoe band information in quintile in csv format
#Author: Zhikang Chen
#Coding period:Jan. 2022
#Please change all working directory and file directory prior running
#Importance: Low*/;

libname cen_coh3 "R:\zchen-15-180\Data_trans\census\cohort3";

filename census05 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2005.G.txt";
filename census06 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2006.G.txt";
filename census07 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2007.G.txt";
filename census08 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2008.G.txt";
filename census09 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2009.H.txt";
filename census10 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2010.H.txt";
filename census11 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2011.H.txt";
filename census12 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2012.H.txt";
filename census13 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2013.H.txt";
filename census14 "R:\zchen-15-180\Data_trans\census\cohort3\census-geodata2014.I.txt";

data cen_coh3.census05;
infile census05 missover;
input quintile $1
		decile $2-3
		studyid $22-31
		;
run;

data cen_coh3.census06;
infile census06 missover;
input quintile $1
		decile $2-3
		studyid $22-31
		;
run;
data cen_coh3.census07;
infile census07 missover;
input quintile $1
		decile $2-3
		studyid $22-31
		;
run;
data cen_coh3.census08;
infile census08 missover;
input quintile $1
		decile $2-3
		studyid $22-31
		;
run;

data cen_coh3.census09;
infile census09 missover;
input quintile $3
		decile $4-5
		studyid $24-33
		;
run;

data cen_coh3.census10;
infile census10 missover;
input quintile $3
		decile $4-5
		studyid $24-33
		;
run;
data cen_coh3.census11;
infile census11 missover;
input quintile $3
		decile $4-5
		studyid $24-33
		;
run;
data cen_coh3.census12;
infile census12 missover;
input quintile $3
		decile $4-5
		studyid $24-33
		;
run;
data cen_coh3.census13;
infile census13 missover;
input quintile $3
		decile $4-5
		studyid $24-33
		;
run;

data cen_coh3.census14;
infile census14 missover;
input quintile $3
		decile $4-5
		studyid $24-33
		;
run;

proc export data=cen_coh3.census05
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census05.csv"
dbms=csv;
run;
proc export data=cen_coh3.census06
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census06.csv"
dbms=csv;
run;
proc export data=cen_coh3.census07
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census07.csv"
dbms=csv;
run;
proc export data=cen_coh3.census08
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census08.csv"
dbms=csv;
run;
proc export data=cen_coh3.census09
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census09.csv"
dbms=csv;
run;
proc export data=cen_coh3.census10
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census10.csv"
dbms=csv;
run;
proc export data=cen_coh3.census11
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census11.csv"
dbms=csv;
run;
proc export data=cen_coh3.census12
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census12.csv"
dbms=csv;
run;
proc export data=cen_coh3.census13
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census13.csv"
dbms=csv;
run;
proc export data=cen_coh3.census14
outfile="R:\zchen-15-180\Data_trans\census\cohort3\census14.csv"
dbms=csv;
run;
