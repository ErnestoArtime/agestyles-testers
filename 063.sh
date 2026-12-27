S=$(cat /tmp/bel)
tel cierra negocio; tel abre negocio; ir "Mi plan"; tel foto a; tel ui | sed -n 5,40p; bb; tel foto b; tel ui | grep -E '^.F|pagu'
n=0; tel campo 0 "TRF123"; tel atras; busc "Ya pagu"; tel tap "Ya pagu"; tel foto c; sleep 2; tail -1 $T/puerta.log; tel ui | sed -n 5,24p
ir "Más opciones"; for g in "Configurar tienda" "Escaparate y"; do tel tap "$g"; done; tel foto d; tel ui | grep '^\*'
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
