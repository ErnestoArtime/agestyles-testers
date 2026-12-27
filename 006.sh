# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel tap "Azul"; tel tap "M"; sleep 1; u; f p1; tel tap "Ver ficha completa"; sleep 4; u; f p2; tel baja; u; f p3; tel baja 3; u; f p4; hoja h.jpg p1.jpg p2.jpg p3.jpg p4.jpg
tel sube 5; tel tap Compartir; sleep 3; u; f s1; tel atras; sleep 1; u; 
