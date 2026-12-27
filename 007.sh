# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
grep -n "filter\|option\|talla\|color" $T/puerta.log | tail -8 | cut -c1-600
tel tap "Blanco"; tel tap "L" ; sleep 1; u; f p1; tel tap "Aumentar cantidad"; sleep 1; u; f p2; tel tap "Agregar"; sleep 3; u; f p3
tel atras; sleep 2; u; f p4; hoja h.jpg p1.jpg p2.jpg p3.jpg p4.jpg
