. $T/f.sh
sec "Avisos de Administración" b0 | head -8; tel tap "Notificaciones"; sleep 4; tel foto b1; tel ui | head -4; tel tap "Sin leer" ; sleep 4; tel foto bt; tel ui | head -4; tel atras; sleep 2; tel atras; sleep 2; tel ui | head -4
sec "Avisos de Administración" b00 >/dev/null; tel tap "Sin leer"; sleep 4;  tel foto b2; tel ui | head -12; tel atras; sleep 2;  tel ui | head -8
echo "- volver"; tel tap "Secciones de Administración"; sleep 1; tel baja; tel foto b3; tel tap "Volver a"; sleep 3; tel ui | head -4
tel tap "Más"; sleep 3; tel foto b4; tel ui | head -70
hoja h.jpg b0.jpg b1.jpg b2.jpg b3.jpg b4.jpg
