. $T/f.sh
tel tap Catálogo; sleep 3; tel foto g0; tel ui | sed -n 1,30p; tel tap "Ordenar por"; sleep 2; tel foto g1; tel ui | grep "^\*" | tail -8; tel tap "Precio más bajo"; tel tap "Menor"; tel tap "Más baratos"; sleep 4; tel foto g2; tel ui | grep "CUP\|Ordenar\|Filtros"
tel tap "Guayabera"; sleep 4; tel tap M; sleep 1; tel baja 1; tel tap "Ver ficha completa"; sleep 6; tel foto g3; tel atras; sleep 3; tel foto g4;  tel ui | grep "CUP\|Ordenar\|Filtros"
hoja h.jpg g0.jpg g1.jpg g2.jpg g3.jpg g4.jpg
