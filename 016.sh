cat >> $T/h.sh <<'H'
prods(){ tel cierra negocio; tel abre negocio; sleep 2; tel tap Productos; sleep 4; }
H
. $T/h.sh
prods; tel tap "Nuevo producto"; sleep 4; tel tap "la foto de portada"; pfoto 0
tel baja 1; tel campo 0 "Pulover dos colores"; teclado; tel baja 2; tel tap Ropa; sleep 1; tel baja 1; tel foto i1
for t in "Talla S" "Talla M"; do tel tap "$t"; done; tel foto i2; tel tap "Publicar ficha"; sleep 7; tel foto i3; tel tap "Poner precio"; sleep 6; tel baja 2; tel foto i4; tel ui
