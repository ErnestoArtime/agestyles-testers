# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel atras; sleep 2; u | cut -c1-120; tel tap "Preferencias de avisos"; sleep 3; tel ui; f g1; X1=$(tel ui | grep -n "+" | head -3); echo "$X1"; tel baja; f g2; u
tel atras; sleep 2; tel tap "Notificaciones"; sleep 3; u; f g3; tel atras; sleep 1; f g4
hoja h.jpg g1.jpg g2.jpg g3.jpg g4.jpg
