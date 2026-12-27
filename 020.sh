. $T/f.sh
tel tap "Publicar nueva versión"; sleep 1; u | grep -i "necesita"; tel foto n0
c 2 "Potencia"; tel tap "Número" 1; sleep 1; u | grep "F "; c 3 "W"; tel tap "Publicar nueva versión"; sleep 5; tel foto n1; u | head -12; tel tap Cerrar 1
sec Usuarios us >/dev/null; c 0 "malecon"; sleep 1; u; tel foto us1; tel tap "Ver permisos de" ; sleep 2; tel foto us2; u
hoja h.jpg n0.jpg n1.jpg us1.jpg us2.jpg
