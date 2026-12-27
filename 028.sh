tel tap "Agregar al carrito"; sleep 4; tel tap "Ver carrito" || { tel tap Cerrar 1; tel tap Carrito; }; sleep 4; tel foto a1; tel ui | grep '^\*'; tel tap "Continuar" || tel tap "Finalizar" || tel tap "Tramitar"; sleep 6; tel foto a2; tel ui
hoja a.jpg a1.jpg a2.jpg
