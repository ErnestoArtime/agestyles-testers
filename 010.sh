. $T/f.sh
q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }; echo 'q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }' >> $T/f.sh
q "select name,description,metadata from product_category where name like 'Sandalias%'"
tel tap "Sandalias Dos: opciones"; sleep 1; tel tap Editar; sleep 1; tel foto ed; tel xy 977 2010; tel xy 540 1810; adb shell input keyevent 123; tel borra 30; tel atras; tel foto ed2; tel tap "Guardar cambios"; sleep 4
q "select name,description,metadata from product_category where name like 'Sandalias%'"
u | grep -A3 "Sandalias Dos: op"
tel tap "Sandalias Dos: opciones"; sleep 1; tel tap Editar; sleep 1; u | grep "\*F"; tel tap Cerrar 1
echo "-- ocultar con hijos"; tel tap "Zapatos Lab: opciones"; tel tap "Ocultar en la Tienda"; sleep 1; tel foto oc; u; tel tap "Ocultar"; sleep 4; tel foto oc2; u | grep -A4 "Zapatos Lab: op"
tel tap "Zapatos Lab: opciones"; tel tap "Mostrar en la Tienda"; sleep 4;  u | grep -A4 "Zapatos Lab: op\|ya se ve"
echo "-- ocultar con productos"; tel tap "Juguetes: opciones"; tel tap "Ocultar en la Tienda"; sleep 1; tel foto oc3; u | grep -i "sus "; tel tap Cancelar; 
echo "-- borrar"; tel tap "Juguetes: opciones"; tel tap "Borrar"; sleep 1; tel foto bo; u; tel tap Entendido || tel atras
tel tap "Moda: opciones"; tel tap "Borrar"; sleep 1; u | grep -i antes; tel foto bo2; tel atras
tel tap "Sandalias Dos: opciones"; tel tap "Borrar"; sleep 1; tel foto bo3; u;  tel tap "Borrar categoría"; sleep 4; u | grep -i "borrada\|Sandal"
hoja h.jpg ed2.jpg oc.jpg oc2.jpg oc3.jpg; hoja h2.jpg bo.jpg bo2.jpg bo3.jpg
