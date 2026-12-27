/* Sample stand-in for the imported "binary logistic regression.xlsx":
   year code (1933 = 1 ... 1938 = 6) and the seven trope indicators a-g. */
data regression;
	input year a b c d e f g;
	datalines;
1 0 1 0 1 0 0 0
1 1 1 0 0 0 0 0
2 0 1 1 1 0 0 0
2 0 0 0 1 1 0 0
3 0 1 0 1 0 1 0
3 1 1 0 0 0 0 1
4 0 1 1 1 0 0 0
4 0 0 1 0 1 1 0
5 1 1 0 1 0 0 0
5 0 1 1 0 1 0 1
6 0 0 1 1 1 1 0
6 1 1 0 0 0 1 0
;
run;

PROC PRINT DATA=regression; RUN;

/*what it does: runs a multivariate linear regression to try to predict the year fromo the presence or
absence of poster trope*/


proc reg data=regression;
	model year = a b c d e f g;
run;
