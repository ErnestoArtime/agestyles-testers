. $T/h.sh
prods; pon Nombre pulover; sleep 1; tel tap "Pulover dos"; sleep 5; tel tap "Editar producto" 1; sleep 3; tel baja 2; tel tap "Retirar variante XL"; sleep 1; tel tap "Guardar cambios"; sleep 8; tel foto b1; tel ui | grep -E 'guard|Variantes|No se'
sq "select title,deleted_at from product_variant where title='XL' and deleted_at is not null"
tel cierra negocio; tel abre negocio; tel tap Pedidos 1; sleep 4; tel tap "Ver Pedido #1"; sleep 4; tel baja 1; tel foto b2; tel ui | grep -iE 'pulover|XL'
tel cierra negocio; tel abre negocio; tel tap Más; tel tap Movimientos; sleep 4; tel foto b3; tel ui | sed -n 20,60p
