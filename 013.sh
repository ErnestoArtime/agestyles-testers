# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tail -5 $T/puerta.log
tel tap "Enviar enlace"; sleep 1; u; f a1; tel campo 0 "@lab.example"; tel atras; tel tap "Enviar enlace"; sleep 3; u; f a2; tail -3 $T/puerta.log
tel tap "Volver a iniciar"; sleep 2; u;  tel campo 0 "noexiste@lab.example"; tel campo 1 "Mala-clave1"; tel atras; tel tap "Iniciar sesión" 1; f a3; sleep 1; f a4; u; tail -3 $T/puerta.log
tel tap "Crear una cuenta" 1; sleep 2; u; f a5
hoja h.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg
