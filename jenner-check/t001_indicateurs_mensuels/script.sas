/* fusion des tables - Tri necessaire pour le MERGE */
proc sort data = gcaccpmm; by NUMORG DDREFENR; run;
proc sort data = gcacctmm; by NUMORG DDREFENR; run;
proc sort data = gcsdpmm;  by NUMORG DDREFENR; run;

DATA donnees;
    MERGE gcacctmm (in=a) gcsdpmm (in=b) gcaccpmm (in=c) ;
    BY NUMORG DDREFENR;
    if a and b and c;
RUN;

/* indicateurs mensuels (M0) */
PROC SQL;
    CREATE table work.indicateurs_mm as
    SELECT numorg, year(ddrefenr) as annee , month(ddrefenr) as mois,

    ncoua + ncouas as nbcourriers_mm label= "Nombre de courriers",
    NPIEAT as nbpieces_mm label= "Nombre de pieces",
    NBVISTOT as nbvis_mm label= "Nombre de visites",
    TELABO + TELABOS as nbappabo_mm label= "Nombre d'appels aboutis",
    (TELTRAGT + TELTRSVT) / TELABOT as txapptra_mm label= "Taux appels traites",
    (TELTRAG + TELTRAGS) / (TELABAG + TELABAGS) as txapptragt_mm label = "Taux appels traites agents",
    NPIPSO9T / (NPIPSO9T + NPIPSO1T ) as minima_mm label= "minima sociaux",
    (NPIRP15T + NPIRA15T) / (NPIRP15T + NPIRA15T + NPIRP16T + NPIRA16T) as del15_mm label= "Delais 15 min" ,
    NBVIM20T / NBVISTOT as VIS20_mm label= "Visites en 20 min"

    FROM donnees
 order by numorg, annee, mois   ;
quit;

proc print data=work.indicateurs_mm noobs; run;
