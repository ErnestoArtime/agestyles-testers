tel tap "Seguir comprando"; sleep 5; tel campo 0 guayabera; adb shell input keyevent 66; sleep 6; tel ui | grep -i "guaya\|producto"; tel tap "Guayabera" || true; sleep 5; tel foto a1; tel ui | sed -n 1,30p
tel abre negocio; sleep 1; tel tap "Editar producto"; sleep 3; tel baja 3; tel tap "Añadir variante"; sleep 4; tel ui | tail -9; tel foto a2; tel tap Cancelar; sleep 2; tel tap Cerrar 1; sleep 1; tel tap Inventario; sleep 5; tel ui | sed -n 5,60p; tel foto a3
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select i.sku,l.stocked_quantity,i.deleted_at is null from inventory_item i left join inventory_level l on l.inventory_item_id=i.id where i.sku like '%GUAYABERA%'"
hoja a.jpg a1.jpg a2.jpg a3.jpg
