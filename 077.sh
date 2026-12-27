tel tap "Talla de pullover"; sleep 2; tel baja 2; tel ui | tail -20 | grep "^\*"; tel tap "S"; tel tap "M"; tel foto a1; tel tap "Publicar ficha"; sleep 6; tel tap "Poner precio"; sleep 5; tel baja 4; tel ui | grep "F\|Añadir var"; tel foto a2; tel tap "Añadir variante"; sleep 4; tel foto a3; tel ui | tail -10
hoja a.jpg a1.jpg a2.jpg a3.jpg
