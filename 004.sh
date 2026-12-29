q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
u() { tel ui | grep -vE "Abrir menú|Notificaciones|Administración de" | cut -c1-120; }
tel tap "Talla XXL: cambiar"; sleep 3; tel foto c1; u | tail -9
tel campo 0 3XL; tel atras; sleep 1; tel tap "Guardar nombre"; sleep 4; u | grep -E "3XL|XXL|cambi" | head -4
tel tap "Talla XS: cambiar"; sleep 3; tel tap "Eliminar talla"; sleep 2; tel foto c2; u | tail -8; tel tap "Eliminar" 0; sleep 4; tel foto c3
echo "tallas: $(q "select string_agg(v.name,',' order by v.rank) from product_attribute_value v join product_attribute a on a.id=v.attribute_id where a.name='Talla de shorts' and v.deleted_at is null")"
tel tap Cerrar 1; sleep 1; tel tap Familias; sleep 4; tel foto c4; u | head -30
hoja h1.jpg b.jpg c1.jpg c2.jpg c3.jpg c4.jpg 2>/dev/null || hoja h1.jpg c1.jpg c2.jpg c3.jpg c4.jpg; tel fallos
