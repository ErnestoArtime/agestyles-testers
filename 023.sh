# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel tap "Editar"; sleep 2; tel campo 0 "Casa"; tel atras; tel tap "Marcar en el mapa"; sleep 10; tel ui; f e1; tel xy 400 900; sleep 2; f e2; u
hoja h.jpg e1.jpg e2.jpg
