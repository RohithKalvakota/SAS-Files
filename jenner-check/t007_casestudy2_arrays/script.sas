*Business Scenario 3;

data demo;
input Employee_ID qtr1 qtr2 qtr3 qtr4;
datalines;
100 50 50 45 40
200 20 30 40 50
300 20 30 40 50
400 40 30 50 60
;
run;

data percent(drop=i);
   set demo;
   array contrib{4} qtr1-qtr4;
   array Pct{4};
   Total=sum(of contrib{*});
   do i=1 to 4;
      pct{i}=contrib{i}/Total;
   end;
run;
proc print data=percent noobs;
   var Employee_ID Pct1-Pct4;
   format Pct1-Pct4 percent6.;
run;

*Business Scenario 4;

data compare(drop=i);
   set demo;
   array contrib{4} Qtr1-Qtr4;
   array Diff{4};
   array goal{4} _temporary_ (10,20,20,15);
   do i=1 to 4;
      diff{i}=(contrib{i}-goal{i});
   end;
run;
proc print data=compare noobs;
   var Employee_ID Qtr1-Qtr2 Diff1-Diff4;
run;
