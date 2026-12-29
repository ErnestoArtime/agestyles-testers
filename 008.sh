u() { tel ui | grep -vE "Abrir menú|Notificaciones" | cut -c1-150; }
tel baja 1; tel foto a1; tel baja 1; tel foto a2; u; tel baja 1; tel foto a3; u | tail -22
hoja h1.jpg a1.jpg a2.jpg a3.jpg
