# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel campo 0 "Ana"; f a0; tel campo 1 "Lopez"; tel campo 2 "ana@lab"; tel campo 3 "corta"; f a1; tel atras; tel tap "Crear cuenta" 1; sleep 1; u; f a2
tel campo 2 ".example"; tel campo 3 "Larga-2026"; tel atras; tel tap "Crear cuenta" 1; sleep 6; u; f a3; tail -4 $T/puerta.log
tel baja; f a4; tel ui; tel baja; f a5
hoja h.jpg a0.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg
