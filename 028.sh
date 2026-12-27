# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel tap "Explorar productos"; sleep 3; tel campo 0 "sombrero"; sleep 3; adb shell input keyevent 66; tel atras; tel tap "Agregar"; sleep 3; u; f a1; tel tap "Borrar búsqueda"; tel campo 0 "champu"; sleep 3; adb shell input keyevent 66; sleep 1; tel tap "Agregar"; sleep 3; f a2; u; tel tap "Borrar búsqueda"; tel campo 0 "vestido"; sleep 3; adb shell input keyevent 66; sleep 1; tel tap "Agregar"; sleep 3; f a3; u
hoja h.jpg a1.jpg a2.jpg a3.jpg
