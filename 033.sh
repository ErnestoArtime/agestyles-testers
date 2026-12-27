. $T/f.sh
for i in 1 2 3 4; do tel tap "Avanzar entrega (adm"; sleep 1; [ $i = 1 ] && tel foto v0; tel tap "Avanzar" 0; sleep 6; tel sube; tel ui | sed -n 4,14p | tr '\n' ';'; echo; tel foto v$i; tel baja 2; done
tel ui | tail -8
tel tap Devoluciones; sleep 3; tel foto d1; tel ui | tail -22
hoja h.jpg v0.jpg v1.jpg v4.jpg d1.jpg
