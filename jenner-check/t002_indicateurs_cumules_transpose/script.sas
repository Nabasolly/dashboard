/* indicateurs cumules (CC) - Calcul du cumul jusqu'a M0 */
PROC SQL;
    CREATE table work.indicateurs_cc as
    SELECT numorg, year(ddrefenr) as annee,

    sum(ncoua + ncouas) AS nbcourriers_cc LABEL = "Nombre de courriers",
    sum(NPIEAT) AS nbpieces_cc LABEL = "Nombre de pieces",
    sum(NBVISTOT) AS nbvis_cc LABEL = "Nombre de visites",
    sum(TELABO + TELABOS) AS nbappabo_cc LABEL = "Nombre d'appels aboutis",
    sum(TELTRAGT + TELTRSVT) / sum(TELABOT) AS txapptra_cc LABEL = "Taux appels traites",
    sum(TELTRAG + TELTRAGS) / sum(TELABAG + TELABAGS) AS txapptragt_cc LABEL = "Taux appels traites agents",
    sum(NPIPSO9T) / sum(NPIPSO9T + NPIPSO1T) AS minima_cc LABEL = "Minima sociaux",
    sum(NPIRP15T + NPIRA15T) / sum(NPIRP15T + NPIRA15T + NPIRP16T + NPIRA16T) AS del15_cc LABEL = "Delais 15 min",
    sum(NBVIM20T) / sum(NBVISTOT) AS VIS20_cc LABEL = "Visites en 20 min"

    FROM donnees
    WHERE month(ddrefenr) <= &mv_mois_m0.
    GROUP BY numorg, year(ddrefenr)
    ;
quit;

proc sort data = work.indicateurs_cc; by numorg annee; run;

/* Transposer indicateurs cumules */
proc transpose data = work.indicateurs_cc out = work.transpo_cc (drop = _label_);
    by numorg annee;
run;

proc print data=work.indicateurs_cc noobs label; run;
proc print data=work.transpo_cc noobs; run;
