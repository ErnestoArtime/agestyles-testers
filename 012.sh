# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel ui | grep -n "Iniciar\|Crear"; tel tap "Iniciar sesión" 1; sleep 2; u; f a1
tel campo 0 "noexiste@lab.example"; tel campo 1 "Mala-clave1"; tel atras; tel ui | grep -n Iniciar; tel tap "Iniciar sesión" 1; sleep 3; u; f a2
tel tap "Olvidaste"; sleep 2; u; f a3; tel ui | grep "\*"; tel campo 0 "malo"; tel atras; tel ui | tail -20; f a4
hoja h.jpg a1.jpg a2.jpg a3.jpg a4.jpg
