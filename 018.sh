# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel campo 0 ""; tel borra 5; tel atras; tel tap "Guardar cambios" ; f c0; u | tail -c 300; tel campo 0 "Ana Maria"; tel campo 2 "abc"; tel atras; f c1; tel tap "Guardar cambios"; f c2; sleep 2; tail -3 $T/puerta.log;  tel campo 2 ""; tel borra 5;tel escribe 12; tel atras; tel tap "Guardar cambios"; f c3; sleep 2;tail -3 $T/puerta.log; sql "select first_name,last_name,phone,email from customer"
tel atras; sleep 2;tel tap "Dirección de entrega"; sleep 3; tel ui; f c4; 
hoja h.jpg c0.jpg c1.jpg c2.jpg c3.jpg c4.jpg
