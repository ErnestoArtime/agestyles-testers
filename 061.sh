. $T/f.sh
tel atras; tel tap Comisiones; sleep 4; tel foto a; tel tap "Abrir menú"; sleep 1; tel atras
entra.sh moda-gestor; sleep 3; tel tap Más; sleep 2; tel ui | grep '^\*'; tel foto b; tel tap "Agotados y avisos" && { sleep 4; tel foto c; } ; tel atras; tel tap Más; tel tap Comisiones; sleep 5; tel foto d; tel ui | sed -n 5,40p
while [ $(( ($(date +%s)) )) -lt $(date -d "07:23:55" +%s) ]; do sleep 5; done
tel cierra negocio; tel abre tienda; sleep 4; tel tap Notificaciones; sleep 4; tel foto e; tel ui | sed -n 1,22p
hoja h.jpg a.jpg b.jpg d.jpg e.jpg
