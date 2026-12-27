. $T/f.sh
tel tap "Abrir menú"; tel tap "Administración"; tel tap "Avisos"; sleep 4; tel foto b0; tel ui | sed -n 1,12p; echo; tel tap "Notificaciones"; sleep 4; tel foto b1; tel ui | head -12; tel atras; sleep 2; tel ui | head -4
echo "- sheet volver"; tel tap "Secciones de Administración"; sleep 1; tel baja; tel ui | tail -5; tel foto b2; tel tap "Volver a"; sleep 3; tel ui | head -4; tel atras; sleep 2; tel ui | head -4
tel abre negocio; tel tap "Más"; sleep 3; tel foto b3; tel ui | head -70
hoja h.jpg b0.jpg b1.jpg b2.jpg b3.jpg
