tel tap "Marcar como despachado"; sleep 5; tel ui | grep "^\*"; tel tap "Marcar como entregado"||tel tap "Confirmar entrega"; sleep 4; tel ui | grep '^\*'; tel foto a1; tel tap "Confirmar" ; sleep 4; tel baja 3; tel foto a2; tel ui 
hoja a.jpg a1.jpg a2.jpg
