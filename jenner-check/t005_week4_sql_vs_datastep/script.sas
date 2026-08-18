************************************************************************
Example-Comparing PROC SQL with the SAS DATA Step;
************************************************************************;
*Part I;
DATA countries;
    INPUT Name $ 20. Continent $ 15. Population;
    DATALINES;
China               Asia           1412000000
India               Asia           1408000000
United States       North America   334000000
Indonesia           Asia            277000000
Brazil              South America   216000000
Nigeria             Africa          223000000
Bangladesh          Asia            172000000
Russia              Europe          144000000
Mexico              North America   128000000
Ethiopia            Africa          126000000
Japan               Asia            123000000
Germany             Europe           84000000
France              Europe           68000000
United Kingdom      Europe           67000000
Italy               Europe           59000000
South Africa        Africa           60000000
Argentina           South America    46000000
Canada              North America    39000000
Australia           Oceania          26000000
New Zealand         Oceania           5100000
;
RUN;

proc sql; 
title 'Population of Large Countries Grouped by Continent'; 
select Continent, sum(Population) as TotPop format=comma15. 
from countries 
where Population gt 1000000 
group by Continent 
order by TotPop;
quit;

*Part II;
title 'Large Countries Grouped by Continent';
proc summary data=countries; 
    where Population > 1000000; 
    class Continent; 
    var Population; 
    output out=sumPop sum=TotPop;
run;
proc sort data=SumPop; 
    by totPop;
run;
proc print data=SumPop noobs; 
    var Continent TotPop; 
    format TotPop comma15.; 
    where _type_=1;
run;
