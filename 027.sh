# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel tap "Preferencias de avisos"; sleep 2; tel tap "Pedidos: por correo"; sleep 2; f g1; tel ui | grep "por correo"; tail -2 $T/puerta.log; curl -s "http://127.0.0.1:8787/_lab?fallo=503"; tel tap "Pagos: por correo"; sleep 1; f g2; u; curl -s "http://127.0.0.1:8787/_lab?fallo=0"; tel atras; sleep 1; tel tap "Preferencias de avisos"; sleep 3; tel ui | grep "por correo"; tel atras; tel tap "Cerrar sesión"; f g3; sleep 4; f g4; u
tel tap "Carrito"; sleep 3; u; f g5
hoja h.jpg g1.jpg g2.jpg g3.jpg g4.jpg g5.jpg
