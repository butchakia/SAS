************ Examples of PROC TABULATE  ***************************
*******************************************************************;
* Read data from a data file; 
DATA boats; 
    INPUT Name $ 1-12 Port $ 14-20 Locomotion $ 22-26 Type $ 28-30 Price 32-37 Length 39-41;
    DATALINES;
Silent Lady  Maalea  sail  sch  95.00  64
America II   Maalea  sail  yac  72.95  65
Aloha Anai   Lahaina sail  cat 112.00  60
Ocean Spirit Maalea  power cat  62.00  65
Anuenue      Maalea  sail  sch 177.50  52
Hana Lei     Maalea  power cat  88.99 110
Leilani      Maalea  power yac  99.99  45
Kalakaua     Maalea  power cat  69.50  70
Reef Runner  Lahaina power yac  59.95  50
Blue Dolphin Maalea  sail  cat  92.95  65
;
RUN;

PROC PRINT DATA = boats;
    title 'boats';
RUN;

******************************************************************
*Exasmpe 1- Creating a simple two-dimension table in PROC TABULATE;
PROC TABULATE DATA = boats;
    CLASS Port Locomotion Type;
    TABLE Locomotion, Type;
    TITLE 'Number of Boats by Locomotion and Type';
RUN;
******************************************************************
* Example 2- Creating a simple three-dimension table in PROC TABULATE;
PROC TABULATE DATA = boats;
    CLASS Port Locomotion Type;
    TABLE Port, Locomotion, Type;
    TITLE 'Number of Boats by Port, Locomotion, and Type';
RUN;
******************************************************************
* Example 3- Adding Statistics to PROC TABULATE Output************;
PROC TABULATE DATA = boats;
    CLASS Locomotion Type;
    VAR Price Length;
    TABLE Locomotion ALL, Mean*(Price*FORMAT=dollar8.2 Length*FORMAT=4.0)*(Type ALL);
    TITLE 'Means of Price and Length by Locomotion and Type';
RUN;
