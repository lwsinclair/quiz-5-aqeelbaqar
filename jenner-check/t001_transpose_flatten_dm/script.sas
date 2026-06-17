/* Derived from "quiz 5-AqeelBaqar.sas" (EPI5143 Quiz 5):
   the diagnosis -> diabetes -> transpose -> flat2 pipeline that flags
   diabetes (ICD prefixes 250 / E10 / E11) per encounter, transposes the
   per-row DM flag to a wide layout, then collapses it back to one DM
   indicator per encounter. classdat.nhrdiagnosis is mocked here with a
   small inline sample so the original logic runs in isolation. */

data diagnosis;                 /* stands in for classdat.nhrdiagnosis */
  infile datalines dlm=',' dsd;
  length hdghraencwid 8 hdgcd $8;
  input hdghraencwid hdgcd $;
datalines;
1001,25000
1001,4019
1002,E119
1003,7242
1004,E10
1004,25001
1005,V700
1006,E113
1006,4011
1007,2724
;
run;

data diabetes;
  set diagnosis;
  by hdghraencwid;
  if hdgcd in: ('250','E10','E11') then DM=1;
  else DM=0;
run;

proc sort data=diabetes;
  by hdghraencwid;
run;

proc transpose data=diabetes out=flat;   /* flatten dataset */
  by hdgHraEncWID;
  var DM;
run;

data flat2;                              /* organize DM across columns */
  set flat;
  if col1=1 or col2=1 or col3=1 or col4=1 or col5=1
  or col6=1 or col7=1 or col8=1 or col9=1 or col10=1
  or col11=1 or col12=1 or col13=1 or col14=1 or col15=1
  or col16=1 or col17=1 or col18=1 or col19=1 or col20=1
  or col21=1 or col22=1 or col23=1 or col24=1 then DM=1;
  else DM=0;
run;

proc print data=flat2;
  var hdgHraEncWID DM;
run;
