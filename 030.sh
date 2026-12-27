. $T/f.sh
tel abre negocio; tel tap "Confirmar entrega"; sleep 5; tel foto n1; tel ui | grep "^\*" 
tel abre tienda; sleep 2; tel tap Cuenta; sleep 4; tel foto a1; tel tap Catálogo; sleep 2; tel campo 0 "blusa"; sleep 5; kb; tel foto a2; tel tap "Blusa de"; sleep 5; tel foto a3; tel ui | sed -n 1,50p; tel baja 1; tel foto a4
hoja h.jpg n1.jpg a1.jpg a2.jpg a3.jpg a4.jpg
