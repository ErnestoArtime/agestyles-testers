# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel atras; adb shell input swipe 1040 1500 1040 900 500; sleep 2; f e1; tel ui | grep -i "mapa\|zoom\|F \|Guardar"; Y=$(tel ui | grep "Mapa para" | sed 's/.*\[[0-9]*,\([0-9]*\) .*x\([0-9]*\)\]/\1 \2/' | awk '{print int($1+$2/2)}'); tel xy 400 $Y; sleep 2; f e2; u; tel ui | tail -25 | head -14
hoja h.jpg e1.jpg e2.jpg
