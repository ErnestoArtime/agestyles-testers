# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel tap "Plaza de la"; sleep 1; u; tel tap "Guardar dir"; f e2; sleep 1; u; tail -2 $T/puerta.log
tel tap "Marcar en el mapa"; sleep 8; tel ui; f e3
hoja h.jpg e2.jpg e3.jpg
