tel xy 700 706; sleep 6; tel ui | sed -n 1,6p; tel baja 2; sleep 2; tel ui | grep -i "mapa\|calle\|municipio" ; tel foto a1; tel xy 480 1650; sleep 6; tel foto a2; tel tap "Guardar información"; sleep 4; tel foto a3
echo "== distancia propia 0/0"; node $T/ver.mjs
hoja a.jpg a1.jpg a2.jpg a3.jpg
