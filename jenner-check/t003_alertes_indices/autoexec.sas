/* cap input rows for the captured run */
options obs=100;

/* Thresholds declared at the top of
   "Code Reporting _Solly Naba Tally Wilma_EMS FI.sas". */
%let mv_del15   = 0.85;
%let mv_minima  = 0.9;
%let mv_visites = 0.85;
%let mv_telagt  = 0.9;

/* Sample stand-ins for the three tables the "alertes" step merges:
   cumulative (cc), current month (m0) and previous month (mm1). */
data cumul;
  input numorg del15_cc minima_cc VIS20_cc txapptragt_cc;
  datalines;
101 0.86 0.79 0.843 0.889
102 0.812 0.776 0.845 0.929
;
run;

data mois_m0;
  input numorg del15_m0 minima_m0 VIS20_m0 txapptragt_m0;
  datalines;
101 0.875 0.80 0.852 0.891
102 0.800 0.789 0.852 0.928
;
run;

data mois_mm1;
  input numorg del15_mm1 minima_mm1 VIS20_mm1 txapptragt_mm1;
  datalines;
101 0.845 0.78 0.833 0.888
102 0.825 0.763 0.838 0.928
;
run;
