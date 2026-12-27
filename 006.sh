sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Editar variante S"; sleep 1; tel foto 1; tel ui | grep -n "F " 
tel atras; sleep 1; tel foto 1b
tel ui | head -8
