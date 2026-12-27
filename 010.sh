# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel sube; tel tap "Con envío"; sleep 2; u; tel tap "Con envío"; tel tap "Recogida"; sleep 1; u; tel tap "Recogida"; tel tap "Cerca de mí"; sleep 4; u; f t1; adb shell input keyevent 4; sleep 1; u;
tel cierra tienda; tel abre tienda; tel tap "Abrir menú"; sleep 1; tel xy 600 830; sleep 3
tel campo 0 "malecon"; sleep 1; u; f t2; tel tap "Ver los productos de Demo · Moda"; sleep 5; u; f t3; tel baja 2; u; f t4; hoja h.jpg t1.jpg t2.jpg t3.jpg t4.jpg
