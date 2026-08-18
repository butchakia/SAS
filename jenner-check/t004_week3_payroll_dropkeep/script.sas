************************************************************************
Example-Selecting Columns(Variables) Using DROP or KEEP Data Statement
************************************************************************;
DATA payroll;
    INPUT IdNumber Salary Gender $ DateBirth mmddyy10. DateHired mmddyy10. JobCode $;
    DATALINES;
1000 64647 M 08/15/1990 10/07/2006 ACCT
1001 47101 F 08/21/1987 03/04/2009 SALE
1002 64267 M 03/03/1974 12/21/2007 MGR
1003 37744 F 07/15/1993 12/20/2010 TECH
1004 77603 M 10/01/1965 02/02/2006 ADMIN
1005 37336 F 04/20/1967 08/11/1990 ACCT
1006 63870 M 04/17/1992 11/10/1997 SALE
1007 67753 F 11/03/1955 11/09/2004 MGR
1008 61658 M 02/23/1990 06/25/1998 TECH
1009 50051 F 05/01/1987 10/25/1992 ADMIN
1010 42073 M 02/28/1980 07/03/1999 ACCT
1011 36106 F 01/07/1998 01/16/1996 SALE
1012 59606 M 07/03/1980 11/07/2008 MGR
1013 86020 F 05/11/1998 05/11/1992 TECH
1014 35992 M 02/05/1981 12/04/1997 ADMIN
;
RUN;

*Part 1;
DATA payroll_1;
    SET payroll; 
    DROP IdNumber Salary;
*Drop IdNumber and Salary, read all other columns and pass them to the data set payroll_1;
RUN;

PROC PRINT DATA =payroll_1 (OBS=5);
    FORMAT  DateBirth date7. DateHired date7.;
    TITLE 'Selecting Columns(Variables) Using DROP statement';
RUN;

*Part 2;
DATA payroll_2;
    SET payroll; 
    KEEP Gender Salary DateHired;
*SAS only reads the three columns and pass them to the data set payroll_2;
RUN;

PROC PRINT DATA =payroll_2 (OBS=5);
    *FORMAT DateHired date7.;
    TITLE 'Selecting Columns(Variables) Using Keep Statement';
RUN;

************************************************************************
Example-Selecting Columns(Variables) Using DROP or KEEP Data Set Option
************************************************************************;
*part 1;
DATA payroll_3;
    SET payroll (KEEP= IdNumber Salary);
*SAS only read the two columns and pass them to the data set payroll_3
RUN;

*another way to get the same payroll_3;
DATA payroll_3 (KEEP= IdNumber Salary);
    SET payroll;
*SAS read all the columns and pass only IdNumber and Salary to the data set payroll_3;
RUN;

PROC PRINT DATA =payroll_3 (OBS=5);
    *FORMAT DateHired date7.;
    TITLE 'Selecting Columns(Variables) Using Keep Data Set Options';
RUN;

*part 2;
DATA payroll_4;
    SET payroll (DROP= IdNumber Salary);
*Drop IdNumber and Salary, read all other columns and pass them to the data set payroll_1;
RUN;

*another way to get the same payroll_3;
DATA payroll_4 (DROP= IdNumber Salary);
    SET payroll;
*SAS read all the columns,drop IdNumber and Salary, pass all other columns to the data set payroll_4;
RUN;

PROC PRINT DATA =payroll_4 (OBS=5);
    *FORMAT DateHired date7.;
    TITLE 'Selecting Columns(Variables) Using DROP Data Set Options';
RUN;
