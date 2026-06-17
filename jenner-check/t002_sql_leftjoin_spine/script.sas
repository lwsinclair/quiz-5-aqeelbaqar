/* Derived from "quiz 5-AqeelBaqar.sas" (EPI5143 Quiz 5):
   the spine/flat2 linking step. The original built a study "spine" of
   encounters from the abstracts data, then LEFT JOINed the per-encounter
   diabetes flag onto it and filled missing denominators with DM=0.
   classdat sources are mocked inline so the join logic runs in isolation. */

data spine;                 /* encounters in the 2003-2004 study window */
  infile datalines dlm=',' dsd;
  length hraencwid 8;
  input hraencwid;
datalines;
1001
1002
1003
1004
1005
1008
1009
;
run;

data flat2;                 /* per-encounter diabetes indicator */
  infile datalines dlm=',' dsd;
  length hdghraencwid 8 dm 8;
  input hdghraencwid dm;
datalines;
1001,1
1002,1
1003,0
1004,1
1006,1
;
run;

proc sql;
  create table linked as
  select s.hraencwid as ID, f.dm
  from spine as s
  left join flat2 as f
  on s.hraencwid = f.hdghraencwid;
quit;

data finallink;             /* add value to missing denominator rows */
  set linked;
  if dm=. then dm=0;
run;

proc print data=finallink; run;
