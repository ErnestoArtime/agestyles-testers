# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel campo 2 ""; tel borra 40; tel escribe "ana@lab.example"; f b1; adb shell input swipe 540 1300 540 700 500; sleep 1; f b2; tel atras
tel campo 3 "corta"; sleep 1; f b3; tel atras; tel tap "Crear cuenta" 2; sleep 1; u; tel tap "Mostrar contra"; f b4
tel campo 3 ""; tel borra 9; tel escribe "Larga-2026"; tel atras; tel tap "Crear cuenta" 2; sleep 6; u; f b5; tail -4 $T/puerta.log
hoja h.jpg b1.jpg b2.jpg b3.jpg b4.jpg b5.jpg
