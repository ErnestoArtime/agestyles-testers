. $T/f.sh
tel tap Suspender; sleep 1; tel foto s1; u; tel tap "Suspender" 0; sleep 5; tel foto s2; tel ui | sed -n 1,20p
tel tap Reactivar; sleep 1; tel foto s22; tel ui | head -8; tel tap Reactivar 0; sleep 5; tel ui | sed -n 1,10p
tel tap "Eliminar tienda"; sleep 2; tel foto s3; tel ui | head -14; tel tap Cancelar; sleep 1
c 0 "noescorreo"; tel tap "Invitar a la tienda" 1; sleep 3; tel foto s4; tel ui | grep -iE "correo|válid|invit|no se"
hoja h.jpg s1.jpg s2.jpg s22.jpg s3.jpg s4.jpg
