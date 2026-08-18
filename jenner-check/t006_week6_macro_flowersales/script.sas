************************************************************************
*Example-Substituting Text with Macro Variables;
************************************************************************;
*Part I: Read  and Print ;
DATA flowersales;
    INPUT CustomerID $4. @6 SaleDate MMDDYY10. @17 Variety $9.
        SaleQuantity SaleAmount;
    DATALINES;
240W 02-07-2012 Ginger    120  960
240W 02-10-2012 Protea    180 1710
356W 02-10-2012 Heliconia  60  720
356W 02-15-2012 Anthurium 300 1050
188R 02-16-2012 Ginger     24  192
188R 02-18-2012 Anthurium  24   96
240W 02-21-2012 Heliconia  48  600
240W 02-27-2012 Protea     48  456
356W 02-29-2012 Ginger    240 1980
;
RUN;
PROC PRINT DATA = flowersales;
    FORMAT SaleDate WORDDATE18. SaleAmount DOLLAR7.;
    TITLE "Sales of Flower";
RUN;

*Part II: Creating a global macro variable with %LET;

%LET flowertype = Ginger;
* You may change Ginger to other flower types such as Protea, Heliconia;

* Read the data and subset with a macro variable;
DATA flowersales;
    INPUT CustomerID $4. @6 SaleDate MMDDYY10. @17 Variety $9.
        SaleQuantity SaleAmount;
    DATALINES;
240W 02-07-2012 Ginger    120  960
240W 02-10-2012 Protea    180 1710
356W 02-10-2012 Heliconia  60  720
356W 02-15-2012 Anthurium 300 1050
188R 02-16-2012 Ginger     24  192
188R 02-18-2012 Anthurium  24   96
240W 02-21-2012 Heliconia  48  600
240W 02-27-2012 Protea     48  456
356W 02-29-2012 Ginger    240 1980
;
    IF Variety = "&flowertype";
RUN;

* Print the report using a macro variable;
PROC PRINT DATA = flowersales;
    FORMAT SaleDate WORDDATE18. SaleAmount DOLLAR7.;
    TITLE "Sales of &flowertype";
RUN;


************************************************************************
*Example- Concatenating Macro Variables with Other Text;
************************************************************************;
%LET SumVar = Quantity;

DATA flowersales;
    INPUT CustomerID $4. @6 SaleDate MMDDYY10. @17 Variety $9.
        SaleQuantity SaleAmount;
    DATALINES;
240W 02-07-2012 Ginger    120  960
240W 02-10-2012 Protea    180 1710
356W 02-10-2012 Heliconia  60  720
356W 02-15-2012 Anthurium 300 1050
188R 02-16-2012 Ginger     24  192
188R 02-18-2012 Anthurium  24   96
240W 02-21-2012 Heliconia  48  600
240W 02-27-2012 Protea     48  456
356W 02-29-2012 Ginger    240 1980
;
RUN;

* Summarize the sales for the selected variable;
PROC MEANS DATA = flowersales SUM MIN MAX MAXDEC=0;
    VAR Sale&SumVar;
    CLASS Variety;
    TITLE "Summary of Sales &SumVar by Variety";
RUN;
