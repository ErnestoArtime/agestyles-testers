u() { tel ui | grep -vE "Abrir menú|Notificaciones" | cut -c1-170; }
date +%T
tel tap "Ver los pasos"; sleep 5; tel foto a1; u
# intentar publicar sin contacto, todavía pendiente
tel tap "Logo y descripci"; sleep 4; tel foto a2; tel atras
tel tap Contacto; sleep 4; tel foto a3; tel baja; tel foto a4; echo ---INFO; u
tel campo 0 "51234567"; tel atras; sleep 1; tel tap "Guardar" ; sleep 4; tel foto a5; u | tail -8
tel atras; sleep 2
tel tap "Entrega y recogida"; sleep 4; tel foto a6; u; tel tap "Atiendo solo con recogida"; sleep 4; tel foto a7; tel atras; sleep 3; tel foto a8; u | head -30; date +%T
tel tap "Cat"; sleep 4; tel foto a9; u
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg; hoja h2.jpg a6.jpg a7.jpg a8.jpg a9.jpg; tel fallos
