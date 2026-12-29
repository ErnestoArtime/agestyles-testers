. $T/h.sh
tel cierra negocio; tel abre negocio; tel tap Inventario; sleep 5; pon Buscar pulover; sleep 1; tel foto r1; tel tap "Historial de Pulover dos colores · XL"; sleep 4; tel foto r2; tel ui | sed -n 5,40p
tel atras; tel tap "Registrar otro movimiento" 1; sleep 1; tel tap Ajuste 0; tel baja 1; tel foto r3; tel ui | grep -vE '^\*'
tel cierra negocio; tel abre negocio; tel tap Más; sleep 2; tel foto r4; tel ui | grep '^\*'; tel baja 1; tel ui | grep '^\*'; tel foto r5
