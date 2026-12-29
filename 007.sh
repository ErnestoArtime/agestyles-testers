u() { tel ui | grep -vE "Abrir menú|Notificaciones" | cut -c1-150; }
tel tap "Publicar ficha"; sleep 9; tel foto a1; u; date +%T
tel tap "Poner precio" || tel tap "precio"; sleep 4; tel foto a2; u
hoja h1.jpg a1.jpg a2.jpg
