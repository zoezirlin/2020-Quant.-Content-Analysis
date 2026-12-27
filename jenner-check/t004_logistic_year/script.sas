/* Sample stand-in for the imported A_log_reg.xlsx (0/1 indicator A by year). */
data Log_A;
	input A Year;
	datalines;
0 1933
1 1933
0 1934
0 1934
1 1935
0 1935
1 1936
1 1936
0 1937
1 1937
1 1938
1 1938
;
run;

PROC PRINT DATA=Log_A; RUN;

proc logistic data=Log_A;
	model A = Year;
run;
