tel tap "Vestido de lino"; sleep 5; tel foto a; tel ui | head -60
tel tap "Añadir una unidad de S"; tel tap "Añadir una unidad de S"; tel tap "Quitar una unidad de M"; tel foto b; tel ui | grep -iE "existencias|guardar|unidad"
tel tap "Guardar existencias"; sleep 5; tel foto c; tel ui | head -60
hoja h.jpg a.jpg b.jpg c.jpg
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select i.sku,l.stocked_quantity,l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku like '%MALECON-VESTIDO-LINO%' order by 1"
