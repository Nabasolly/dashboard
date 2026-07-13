/* Self-contained slice of the monthly-indicators logic from
   "Code Reporting _Solly Naba Tally Wilma_EMS FI.sas".
   Sample rows stand in for the merged "donnees" table so the
   indicateurs_mm PROC SQL can run on its own. */
data donnees;
  format DDREFENR date9.;
  input NUMORG DDREFENR :date9. NCOUA NCOUAS NPIEAT NBVISTOT NBVIM20T
        TELABO TELABOS TELTRAGT TELTRSVT TELABOT TELTRAG TELTRAGS TELABAG TELABAGS
        NPIPSO9T NPIPSO1T NPIRP15T NPIRP16T NPIRA15T NPIRA16T;
  datalines;
101 31JAN2024 1200 300 4500 3400 2900 4200 900 3600 500 5100 3400 700 3800 800 800 200 900 100 850 150
101 29FEB2024 1100 280 4300 3300 2750 4100 880 3500 480 4980 3300 680 3700 780 780 220 870 130 820 180
;
run;

/* indicateurs mensuels (M0) */
PROC SQL;
    CREATE table work.indicateurs_mm as
    SELECT numorg, year(ddrefenr) as annee, month(ddrefenr) as mois,
    ncoua + ncouas as nbcourriers_mm label= "Nombre de courriers",
    NPIEAT as nbpieces_mm label= "Nombre de pieces",
    NBVISTOT as nbvis_mm label= "Nombre de visites",
    TELABO + TELABOS as nbappabo_mm label= "Nombre d'appels aboutis",
    (TELTRAGT + TELTRSVT) / TELABOT as txapptra_mm label= "Taux appels traites",
    (TELTRAG + TELTRAGS) / (TELABAG + TELABAGS) as txapptragt_mm label = "Taux appels traites agents",
    NPIPSO9T / (NPIPSO9T + NPIPSO1T ) as minima_mm label= "minima sociaux",
    (NPIRP15T + NPIRA15T) / (NPIRP15T + NPIRA15T + NPIRP16T + NPIRA16T) as del15_mm label= "Delais 15 min",
    NBVIM20T / NBVISTOT as VIS20_mm label= "Visites en 20 min"
    FROM donnees
    order by numorg, annee, mois ;
quit;

proc print data=work.indicateurs_mm noobs; run;
