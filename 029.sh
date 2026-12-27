. $T/f.sh
tel tap Aprobar 0; sleep 1; tel foto d1; tel tap Aprobar 0; sleep 4; tel foto d2; u | tail -7
sec "Solicitudes de categoría" x >/dev/null; tel tap Decidir 0; sleep 1; tel tap "Usar una existente"; tel tap "Categoría que debe usar la tienda: "; sleep 1; tel foto l0; tel tap "Belleza y cuidado"; sleep 1; tel tap "Indicar categoría"; sleep 4; u | sed -n 1,3p
tel tap Decidir; sleep 1; tel tap "Dónde va:"; sleep 1; tel tap "Alimentos y bebidas"; sleep 1; tel tap "Crear categoría" 2; sleep 4; tel foto l1; u | head -9
tel tap Todas; sleep 3; tel foto l2; u | tail -26
q "select name,parent_category_id,handle,is_active from product_category where name='Congelados'"
sec "Productos en revisión" r0
hoja h.jpg d1.jpg d2.jpg l0.jpg l1.jpg; hoja h2.jpg  l2.jpg r0.jpg
