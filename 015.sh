. $T/h.sh
tel tap Cerrar 1; sleep 1; tel atras; tel ui | head -5; tel tap "Nuevo producto"; sleep 4; tel ui | head -8
tel tap "la foto de portada"; pfoto 0
tel baja 1; tel campo 0 "Pulover dos colores"; teclado; tel baja 1; tel ui | grep -nE '^\*'; tel tap Ropa; sleep 1; tel baja 1; tel foto i1; tel ui | grep -E '^\*'
for t in "Talla S" "Talla M"; do tel tap "$t"; done; tel foto i2; tel tap "Publicar ficha"; sleep 7; tel foto i3; tel tap "Poner precio"; sleep 6; tel baja 2; tel foto i4; tel ui
