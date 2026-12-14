*Part 1;

data saledataset;
infile datalines dlm=',';
length EmployeeID 6 Fname $ 10 Lname $ 10 Gender $ 1 Salary 8 JobTitle $ 50 Country $ 3;
input EmployeeID Fname $ Lname $ Gender $ Salary JobTitle $ Country $ BirthDate:Date9. HireDate:Date9.;
datalines;
120101,Patrick,Lu,M,163040,Director,AU,18AUG1980,01JUL2007
120104,Kareen,Billington,F,46230,Administration Manager,au,11MAY1958,01JAN1985
120105,Liz,Povey,F,27110,Secretary I,AU,21DEC1978,01MAY2003
120106,John,Hornsey,M,unknown,Office Assistant II,AU,23DEC1948,01JAN1978
120107,Sherie,Sheedy,F,30475,Office Assistant III,AU,01FEB1982,21JAN1957
120108,Gladys,Gromek,F,27660,Warehouse Assistant II,AU,23FEB1988,01AUG2010
120108,Gabriele,Baker,F,26495,Warehouse Assistant I,AU,15DEC1990,01OCT2010
120110,Dennis,Entwisle,M,28615,Warehouse Assistant III,AU,20NOV1953,01NOV1983
120111,Ubaldo,Spillane,M,26895,Security Guard II,AU,23JUL1953,99NOV1978
120112,Ellis,Glattback,F,26550, ,AU,17FEB1973,01JUL1994
120113,Riu,Horsey,F,26870,Security Guard II,AU,10MAY1948,01JAN1978
120114,Jeannette,Buddery,G,31285,Security Manager,AU,08FEB1948,01JAN1978
120115,Hugh,Nichollas,M,2650,Service Assistant I,AU,08MAY1988,01AUG2009
.,Austen,Ralston,M,29250,Service Assistant II,AU,13JUN1963,01FEB1984
120117,Bill,Mccleary,M,31670,Cabinet Maker III,AU,11SEP1968,01APR1990
120118,Darshi,Hartshorn,M,28090,Cabinet Maker II,AU,03JUN1963,01JUL1988
120119,Lal,Elleman,M,30255,Electrician IV,AU,21DEC1973,01JAN2002
120120,Krishna,Peiris,F,27645,Electrician II,AU,05MAY1948,01JAN1978
120190,Ivor,Czernezkyi,M,24100,Trainee,AU,05DEC1988,01NOV2008
120191,Jannene,Graham-Rowe,F,2401,Trainee,AU,17JAN1963,01JAN2007
120192,Anthony,Nichollas,M,26185,Trainee,AU,08MAY1988,01JUN2009
120193,Russell,Streit,M,24515,Trainee,AU,06DEC1988,01SEP2009
120194,Reece,Harwood,M,25985,Trainee,AU,23SEP1988,01FEB2009
120195,Jina,Fiocca,F,24990,Trainee,AU,25DEC1988,01JUL2010
120196,Merle,Hieds,F,24025,Trainee,AU,31JAN1988,01JAN2007
120197,Kerrin,Dillin,F,25580,Trainee,AU,08AUG1958,01JAN2007
120259,Anthony,Miller,M,433800,Chief Executive Officer,US,25JAN1968,01SEP1993
120260,Christine,Fletcher,F,207885,Chief Marketing Officer,US,02DEC1968,01NOV1988
120262,Max,Crown,M,268455,Chief Financial Officer,US,21OCT1973,01SEP1992
120263,Bobby,Cleverley,M,42605,Financial Analyst III,US,10FEB1968,01OCT1987
120264,Latonya,Croome,F,37510,Financial Analyst II,US,23JAN1988,01DEC2010
120265,Wanda,Branly,F,51950,Auditor III,US,04OCT1948,01JAN1978
120266,Bao,Krafve,F,31750,Secretary IV,US,01JUL1973,01APR1993
120267,Belanda,Rink,F,28585,Secretary III,US,02JUN1990,01FEB2007
120268,Jacques,Villeneuve,M,76105,Senior Strategist,US,01SEP1978,01MAY2001
120269,Shrimatee,Kagolanu,F,52540,Strategist II,US,27SEP1948,01JAN1978
120270,Grezegorz,Nuss,M,48435,Concession Director,US,25MAR1958,01JAN1978
120271,Kenisha,Winge,F,43635,Concession Manager,US,06AUG1968,01SEP1990
120272,Febin,Flow,M,34390,Concession Consultant II,US,15MAR1948,01JAN1978
120273,Doris,Antonini,F,28455,Concession Assistant III,US,07JUN1990,01MAR2010
;

proc print data = saledataset noobs;
format BirthDate Date9. HireDate Date9.;
run;  

proc FREQ data = saledataset;
tables country;
run;

proc FREQ data = saledataset;
tables country*gender;
run;

proc FREQ data = saledataset;
tables country/nocum;
run;

proc FREQ data = saledataset;
tables country/nopercent;
run;

proc FREQ data = saledataset nlevels;
run;

proc FREQ data = saledataset order=freq;
tables jobtitle;
run;

proc FREQ data = saledataset order=data;
tables jobtitle;
run;

proc FREQ data = saledataset order=formatted;
tables jobtitle;
run;

proc FREQ data = saledataset order=internal;
tables jobtitle;
run;

*Part 2;

proc FREQ data = saledataset;
tables country*gender /nocol nopercent norow;
run;

proc means data=saledataset mean SUM;
class country gender;
var salary;
run;

*Part 3;

ods select ExtremeObs;
proc univariate data=saledataset;
var salary;
run;

