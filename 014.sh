. $T/f.sh
tel xy 500 1475; tel borra 5; tel escribe "51234567"; kb; tel ui | grep "F "; tel tap Continuar; sleep 6; tel foto a1; tel ui | sed -n 5,60p
tel atras; sleep 1; tel foto a2; tel ui | grep "Paso\|F " ; tel tap Continuar; sleep 6
tel tap "Entrega a domicilio" 0; tel baja 1; tel tap "Recogida" 1; tel foto a3; tel ui | tail -30
hoja h.jpg a1.jpg a2.jpg a3.jpg
