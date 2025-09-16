/* This is a clasification project in Machine Learing */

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

%let numeric_col = MDVP:Fo(Hz) MDVP:Fhi(Hz) MDVP:Flo(Hz) MDVP:Jitter(%) MDVP:Jitter(Abs) MDVP:RAP MDVP:PPQ Jitter:DDP MDVP:Shimmer MDVP:Shimmer(dB) Shimmer:APQ3 Shimmer:APQ5 MDVP:APQ Shimmer:DDA NHR HNR status RPDE DFA spread1 spread2 D2 PPE;

proc sgplot DATA=TRY_1;
	vbox &numeric_col;
run;

proc contents data=try_1 out=varlist(keep=name type) noprint;
run;