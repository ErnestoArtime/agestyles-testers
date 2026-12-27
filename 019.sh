# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel tap "Añadir dirección"; sleep 3; tel ui; f d1; tel baja; sleep 1; tel ui | tail -30; f d2; tel tap "Guardar"; f d3
hoja h.jpg ../018/c4.jpg d1.jpg d2.jpg d3.jpg
