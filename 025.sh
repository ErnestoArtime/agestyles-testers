# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel tap "Usar Cerro"; sleep 1; u; f e1; adb shell input swipe 1040 1500 1040 600 500; sleep 1; tel tap "Guardar dir"; sleep 3; u; f e2; sql "select address_name,address_1,city,phone,metadata from customer_address where customer_id in (select id from customer where email='ana@lab.example')"
tel tap "Eliminar"; sleep 2; u; f e3; tel tap Cancelar; sleep 1; tel tap "Añadir dirección"; sleep 1; tel campo 0 "Trabajo"; tel campo 3 "Obispo 12"; tel atras; tel tap "Municipio de La Habana, Sin"; sleep 1; tel tap "Centro Habana"; sleep 1;adb shell input swipe 1040 1500 1040 600 500; tel tap "Guardar dir"; sleep 3; u; f e4; tel tap "Eliminar" 1; sleep 1; tel tap "Eliminar dirección"; sleep 3; u; f e5
hoja h.jpg e1.jpg e2.jpg e3.jpg e4.jpg e5.jpg
