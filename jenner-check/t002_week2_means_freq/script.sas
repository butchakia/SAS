*******************************************************************
************ Examples of PROC MEANS  ******************************
*******************************************************************;
*Read in Data from a data file;
DATA weight;
 
 INPUT @1 ptid $10. 
     @12 clinic $1. 
     @30 sex $1. 
     @58 height 4.1 
     @85 weight 5.1; 
 * Create new variables here;
 bmi = (weight*703.0768)/(height*height);
 * BMI is calculated in kg/m2;
 DATALINES;
PT0001     A                 M                           64.5                       125.1
PT0002     B                 F                           69.1                       117.2
PT0003     C                 M                           67.5                       146.6
PT0004     A                 F                           60.8                       160.7
PT0005     B                 M                           60.5                       153.4
PT0006     C                 F                           61.0                       119.1
PT0007     A                 M                           65.9                       192.7
PT0008     B                 F                           61.7                       132.3
PT0009     C                 M                           68.8                       204.8
PT0010     A                 F                           68.1                       149.7
PT0011     B                 M                           73.7                       114.7
PT0012     C                 F                           72.0                       139.0
PT0013     A                 M                           62.0                       121.8
PT0014     B                 F                           64.3                       191.6
PT0015     C                 M                           62.5                       168.2
PT0016     A                 F                           68.9                       147.2
PT0017     B                 M                           67.7                       116.3
PT0018     C                 F                           60.8                       130.6
;
RUN;

*Print first three observations to check the data briefly;
PROC PRINT data=weight (obs=3);
    TITLE '';
RUN;
*******************************************************************;
*Example 1: Simplest PROCE MEAN;
PROC MEANS DATA = weight;
     VAR  height weight bmi;
     TITLE 'Proc Means- Example 1 (using default output)';
RUN;
*******************************************************************;
*Example 2- Use MAXDEC option in PROC MEANS; 
PROC MEANS DATA = weight MEAN MEDIAN STD MAXDEC=2;
     VAR  height bmi;
     TITLE 'Proc Means Example- 2 (using specifying options)';
RUN;

*******************************************************************;
*Example 3- Use CLASS statement in PROC MEANS;
PROC MEANS DATA = weight N MEAN STD MAXDEC=2 ;
     CLASS clinic;
     VAR  height weight bmi;
     TITLE 'Proc Means- Example 3 (using a CLASS statement)';
RUN;

*******************************************************************
*Example 4- Using BY statment in PROC MEANS ***********************;
PROC SORT DATA = weight; 
    BY clinic;
RUN;

PROC MEANS DATA = weight N MEAN STD MAXDEC=2 ;
     VAR  height weight bmi;
     BY clinic;
     TITLE 'Proc Means Example 4 (using BY statement)';
RUN;
*******************************************************************
*Example 5- Using OUTPUT statement in PROC MEANS*******************;
PROC MEANS DATA = weight NOPRINT;
     VAR  height weight;
     BY clinic;
     OUTPUT OUT = Average MEAN(weight height) = Mean_Weight Mean_Height
     STD(weight height) = STD_Weight STD_Height;
     TITLE 'Proc Means Example 5 (using OUTPUT statement)';
RUN;

*use print proc to display the new data set Average;
PROC PRINT DATA=Average;
    TITLE 'Proc Means Example 5 (using OUTPUT statement)';
RUN;
*******************************************************************
************** Examples of PROC FREQ  *****************************
*******************************************************************;
*Example 1- One-way frequency table;
PROC FREQ DATA=weight;
    TABLES clinic sex ;
    TITLE 'One-way Frequency Table';
RUN;
*******************************************************************
*Example 2- Two-way frequency table ********************************;
PROC FREQ DATA=weight;
     TABLES sex*clinic ;
     TITLE 'Two-way Frequency Table of Sex by Clinical Center';
RUN;
*******************************************************************
*Example 3- Add NOPERCENT NOROW and NOCOL options to the TABLES statement;
PROC FREQ DATA=weight noprint;
     TABLES sex*clinic /nopercent norow nocol out=Counts_Sex_Clininal;
     TITLE 'Two-way Frequency Table of Sex by Clinical Center';
     TITLE2 'Only Counts-NOPERCENT NOROW and NOCOL';
RUN;
*Use print proc to check the dataset Counts_Sex_Clininal;
PROC PRINT data=Counts_Sex_Clininal;
RUN;
