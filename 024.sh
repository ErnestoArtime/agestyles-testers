. $T/f.sh
tel tap Pedidos 2; sleep 4; tel ui | sed -n 1,40p; tel tap "#4"; sleep 5; tel foto n1; tel ui; tel baja 2; tel foto n2; tel ui | grep -i "cancel"; tel tap "Cancelar pedido"; sleep 2; tel foto n3; tel ui | grep "^\*"
hoja h.jpg n1.jpg n2.jpg n3.jpg
