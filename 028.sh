. $T/f.sh
tel tap "Categoría que debe usar"; sleep 1; tel foto l0; tel tap "Belleza y cuidado"; sleep 1; tel tap "Indicar categoría"; sleep 4; u | sed -n 1,3p
tel tap Decidir; sleep 1; tel tap "Dónde va:"; sleep 1; tel tap "Alimentos y bebidas"; sleep 1; tel tap "Crear categoría" 2; sleep 4; tel foto l1; u | head -9
tel tap Todas; sleep 3; tel foto l2; u | tail -22
q "select name,parent_category_id,handle,is_active from product_category where name='Congelados'"
sec "Direcciones web" d0; tel tap "Rechazar" 0; sleep 1; tel foto d1; u | sed -n 2,3p; c 0 "Nombre reservado"; tel tap Rechazar; sleep 1; tel foto d2; u; tel tap Rechazar 0; sleep 4; tel foto d3; u
hoja h.jpg l0.jpg l1.jpg l2.jpg; hoja h2.jpg d0.jpg d1.jpg d2.jpg d3.jpg
