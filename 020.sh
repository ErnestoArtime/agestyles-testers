# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel campo 3 "Calle 23 no 456 entre F y G"; tel atras; tel tap "Municipio de La Habana, Sin"; sleep 1; u; f e1; tel tap "Plaza"; sleep 1; tel tap "Guardar dir"; f e2; sleep 1
tel tap "Marcar en el mapa"; sleep 8; tel ui; f e3
hoja h.jpg e1.jpg e2.jpg e3.jpg
