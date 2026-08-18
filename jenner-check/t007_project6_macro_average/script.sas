*///*PROBLEM 1*///*;
*Part 1*;
%LET ClassAge = Pre-K 4;

*Part 2*;
DATA final;
    INFILE DATALINES DSD;
    INPUT ClassID ChildID Gender $ ClassAge $ Language $ f1 f2 f3 f4;
    DATALINES;
161441,1990570,Male,,English,7,7,6,6
161441,2646450,Male,Pre-K 4,English,6,6,7,6
161441,2637065,Male,Pre-K 4,English,8,6,6,6
137460,2824695,Female,Pre-K 4,Spanish,7,8,7,7
136490,2688561,Female,Pre-K 4,English,8,8,8,8
161441,2637147,Male,Pre-K 4,English,7,6,6,6
136490,1660020,Male,Pre-K 4,English,7,7,4,5
161441,1990586,Male,Pre-K 4,English,8,8,7,7
136490,1975682,Female,Pre-K 3,English,6,6,4,5
161441,2869181,Female,Pre-K 3,English,6,6,4,5
136490,2113487,Male,Pre-K 3,English,5,5,5,5
136490,2924871,Male,Pre-K 3,English,4,4,3,3
136490,2140105,Female,Pre-K 3,English,6,5,6,5
161441,2646435,Female,Pre-K 3,English,7,6,5,6
161441,2091060,Male,Pre-K 3,English,8,6,6,6
161441,2869170,Female,Pre-K 3,English,4,4,4,3
161441,2637083,Male,Pre-K 3,Spanish,4,5,4,4
161441,2637161,Male,Pre-K 3,English,4,2,3,3
161441,2637152,Male,Pre-K 3,English,4,3,5,3
161441,2646369,Male,Pre-K 3,English,5,4,5,4
136490,2688633,Female,Pre-K 3,English,5,5,3,3
136490,2823811,Female,Pre-K 3,English,5,4,4,3
;
RUN;

PROC PRINT DATA=final;
	TITLE "School Data";
Run;

DATA ClassAge_final;
    INFILE DATALINES DSD;
    INPUT ClassID ChildID Gender $ ClassAge $ Language $ f1 f2 f3 f4;
    DATALINES;
161441,1990570,Male,,English,7,7,6,6
161441,2646450,Male,Pre-K 4,English,6,6,7,6
161441,2637065,Male,Pre-K 4,English,8,6,6,6
137460,2824695,Female,Pre-K 4,Spanish,7,8,7,7
136490,2688561,Female,Pre-K 4,English,8,8,8,8
161441,2637147,Male,Pre-K 4,English,7,6,6,6
136490,1660020,Male,Pre-K 4,English,7,7,4,5
161441,1990586,Male,Pre-K 4,English,8,8,7,7
136490,1975682,Female,Pre-K 3,English,6,6,4,5
161441,2869181,Female,Pre-K 3,English,6,6,4,5
136490,2113487,Male,Pre-K 3,English,5,5,5,5
136490,2924871,Male,Pre-K 3,English,4,4,3,3
136490,2140105,Female,Pre-K 3,English,6,5,6,5
161441,2646435,Female,Pre-K 3,English,7,6,5,6
161441,2091060,Male,Pre-K 3,English,8,6,6,6
161441,2869170,Female,Pre-K 3,English,4,4,4,3
161441,2637083,Male,Pre-K 3,Spanish,4,5,4,4
161441,2637161,Male,Pre-K 3,English,4,2,3,3
161441,2637152,Male,Pre-K 3,English,4,3,5,3
161441,2646369,Male,Pre-K 3,English,5,4,5,4
136490,2688633,Female,Pre-K 3,English,5,5,3,3
136490,2823811,Female,Pre-K 3,English,5,4,4,3
;
    IF ClassAge = "&ClassAge";
RUN;

PROC PRINT Data=ClassAge_final;
	TITLE "School Info";
RUN;

*Part 3*;
%macro average(category, question, outdataset=averagescore);

PROC MEANS DATA=final NOPRINT;
	BY &category;
	VAR &question;
	OUTPUT OUT=&outdataset MEAN=;
RUN;

%mend average;

PROC SORT DATA=final; 
    BY ClassAge; 
RUN;

%average(ClassAge, f1); 

PROC PRINT DATA=averagescore;
    TITLE "Average of f1 by ClassAge";
RUN;

*Part 4*;
PROC SORT DATA=final; 
	BY Gender; 
RUN;
%average(category=Gender, question=f1, outdataset=averagescore_Gender);

*Part 5*;
PROC SORT DATA=final;
	By ClassAge;
RUN;
%average(category= ClassAge, question=f3, outdataset=averagescore_ClassAge);

PROC PRINT DATA=averagescore_ClassAge;
    TITLE "Average of f3 by ClassAge";
RUN;
