. $T/h.sh
tel tap "Elegir categor"; sleep 1; tel campo 0 "electro"; teclado; tel foto f1; tel ui | grep -n '^\*' ; tel tap "Electrónica › Audio"; sleep 1
tel tap "Publicar ficha"; sleep 6; tel foto f2; tel ui | grep -E '^\*| F'
tel tap "Poner precio"; sleep 6; tel foto f3; tel ui
tel baja 1; tel foto f4; tel ui
