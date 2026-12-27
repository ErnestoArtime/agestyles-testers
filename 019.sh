. $T/f.sh
tel tap "Nueva cat"; tel tap "Descripción (op" 1; sleep 1; tel escribe "Texto que no se ve"; sleep 1; tel foto s0; tel ui | grep "F \|Crear"; cierrakb
tel xy 540 200; sleep 1; tel foto s1
tel tap "Nueva cat"; tel ui | grep "F "; tel atras
tel tap "Buscar cat"; tel escribe "Categoria con"; cierrakb; sleep 1; tel tap "Categoria con" 1; tel tap "Categoria con" 2; sleep 1; tel foto s2; tel ui
hoja a.jpg s0.jpg s1.jpg s2.jpg
