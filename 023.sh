. $T/f.sh
tail -60 $T/puerta.log | grep "11:36" | cut -c1-110 | head -30
tel baja 1; tel tap "Enviar otro comprobante"; sleep 1; tel baja 1; tel tap "Elegir imagen"; sleep 4; tel xy 177 1580; sleep 3; tel campo 0 "TRF-0002"; kb; tel tap "Enviar comprobante"; sleep 5; tel foto a1
tel atras; sleep 2; tel foto a2
entra.sh bodega; sleep 3; tel ui | sed -n 1,50p; tel foto n1
hoja h.jpg a1.jpg a2.jpg n1.jpg
