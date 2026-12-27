. $T/f.sh
tel tap "Pedido cancelado"; sleep 5; tel foto a1; tel ui | sed -n 1,5p; tel atras; sleep 1; tel foto a2
cd $T; PED=3 ACC=verify node lab.mjs ./pago.mjs; cd - >/dev/null
entra.sh moda-malecon; tel tap Pedidos 2; sleep 4; tel tap "#3"; sleep 5; tel foto n1; tel ui | grep -v "^\*" | head -40; tel baja 2; tel foto n2; tel ui | grep "^\*"; tel tap "Iniciar preparación"; sleep 6; tel foto n3; tel ui | grep "^\*"
hoja h.jpg a1.jpg a2.jpg n1.jpg n2.jpg n3.jpg
