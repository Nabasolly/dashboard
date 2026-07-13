/* fusion des trois tables */
proc sort data = cumul;    by numorg; run;
proc sort data = mois_m0;  by numorg; run;
proc sort data = mois_mm1; by numorg; run;

data alertes (keep = numorg
vide1
del15_cc minima_cc VIS20_cc txapptragt_cc
vide2
del15_m0 minima_m0 VIS20_m0 txapptragt_m0
vide3
del min vis tel ind)
;
retain numorg
vide1
del15_cc minima_cc VIS20_cc txapptragt_cc
vide2
del15_m0 minima_m0 VIS20_m0 txapptragt_m0
vide3
del min vis tel ind ;
merge cumul mois_m0 mois_mm1;
by numorg;


/* creation des indices */
/* delais */
if del15_m0 >= &mv_del15. and del15_m0 >= del15_mm1 then del = 1;
if del15_m0 >= &mv_del15. and del15_m0 < del15_mm1 then del = 2;
if del15_m0 < &mv_del15. and del15_m0 >= del15_mm1 then del = 3;
if del15_m0 < &mv_del15. and del15_m0 < del15_mm1 then del = 4;

if minima_m0 >= &mv_minima. and minima_m0 >= minima_mm1 then min = 1;
if minima_m0 >= &mv_minima. and minima_m0 < minima_mm1 then min = 2;
if minima_m0 < &mv_minima. and minima_m0 >= minima_mm1 then min = 3;
if minima_m0 < &mv_minima. and minima_m0 < minima_mm1 then min = 4;

if VIS20_m0 >= &mv_visites. and VIS20_m0 >= VIS20_mm1 then vis = 1;
if VIS20_m0 >= &mv_visites. and VIS20_m0 < VIS20_mm1 then vis = 2;
if VIS20_m0 < &mv_visites. and VIS20_m0 >= VIS20_mm1 then vis = 3;
if VIS20_m0 < &mv_visites. and VIS20_m0 < VIS20_mm1 then vis = 4;

if txapptragt_m0 >= &mv_telagt. and txapptragt_m0 >= txapptragt_mm1 then tel = 1;
if txapptragt_m0 >= &mv_telagt. and txapptragt_m0 < txapptragt_mm1 then tel = 2;
if txapptragt_m0 < &mv_telagt. and txapptragt_m0 >= txapptragt_mm1 then tel = 3;
if txapptragt_m0 < &mv_telagt. and txapptragt_m0 < txapptragt_mm1 then tel = 4;


vide1 = "";
vide2="";
vide3="";

ind = (del15_cc +minima_cc + VIS20_cc + txapptragt_cc) / 4;
run;

proc sort data= alertes; by ind; run;

proc print data=alertes noobs; run;
