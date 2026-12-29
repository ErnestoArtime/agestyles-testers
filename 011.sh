. $T/h.sh
tel tap "la foto de portada"; pfoto 0; tel tap Añadir; pfoto 1; tel ui | sed -n 5,9p
tel baja 1; tel ui | grep -nE 'F |Categ|Nombre'; tel campo 0 "Camiseta roja prueba"; teclado; tel tap "Elegir categor"; sleep 1; tel campo 1 "camis"; teclado; tel foto e1; tel ui
