sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Guardar cambios"; echo "guardar con variante a medias:"; tel ui | grep -i "termina"; tel foto 0
tel atras; sleep 1; echo "--- atras"; tel foto 1; tel ui | tail -6; tel tap "Seguir editando"
tel baja; tel ui | tail -14
