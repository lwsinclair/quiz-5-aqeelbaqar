/* Derived from "quiz 5-AqeelBaqar.sas" (EPI5143 Quiz 5):
   the final reporting step. After the diabetes flag is linked onto the
   study spine and missing denominators are set to 0, the quiz produces a
   one-way frequency of the DM indicator. The finallink table is mocked
   inline here so the PROC FREQ runs in isolation. */

data finallink;
  infile datalines dlm=',' dsd;
  length ID 8 DM 8;
  input ID DM;
datalines;
1001,1
1002,1
1003,0
1004,1
1005,0
1006,0
1007,1
1008,0
1009,0
1010,1
1011,0
1012,0
;
run;

proc freq data=finallink;   /* frequency table for DM */
  table DM;
run;
