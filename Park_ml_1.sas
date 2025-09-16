/* This is a clasification project in Machine Learing */

/* varible name contain : so to replace it with underscore using options */
options validvarname= v7;

/* importing the data */
proc import datafile="/home/u63822766/projects/parkinsons.data"
out= park_data replace dbms=dlm;
delimiter=',';
run;


data try_1;
	set park_data;
run;

	
/* checking for missing values */
/* checking for outliers */
proc means data= try_1 n nmiss min max mean;
run;




proc sgplot data=try_1;
 vbox MDVP_Jitter_Abs_;
run;


/* checking for outliers */
proc univariate data= try_1;
	id name;
run;

/* no very concering outliers found */
/* train test spling of data */

proc surveyselect data=try_1 out=splitdata
	samprate= 0.7 outall seed= 1234;
run;
	
data train(drop= selected name) test(drop= selected name);
	set splitdata;
	if selected = 1 then output train;
	else output test;
run;

/* selecting all independent numeric varibles */

proc contents data=train out= varlist(keep =name) noprint;
run;

proc sql ;
	select name into :input_var separated by ' '
	from varlist 
	where upcase(name) ne 'STATUS';
quit;

/* training model using hpforest (high perfomance forest) */
proc hpforest data=train;
	target status / level=binary; /* dependent varible */
	input &input_var / level=interval;
	save file = "/home/u63822766/projects/rf_model"; /* saving the trained model to out project folder */
run;
	
/* predicting the classification of test data */
proc hp4score data=test ;
	id status;
	score file="/home/u63822766/projects/rf_model" out=scored_test;
run;

/* checking the accuracy */
/* using ods creating a pdf file documents */
ods pdf file="/home/u63822766/projects/report.pdf";
title "The Acuuracy Of Created Model";
proc freq data=scored_test;
	tables status*i_status / nocol norow nopercent ;
run;

proc freq data=scored_test;
	tables status*i_status / measures;
run;
ods pdf close;












