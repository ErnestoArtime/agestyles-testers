. $T/ir.sh
sq() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
sq "update product_category set description='Lab desc' where name='Papelería'"
tel tap Categorías; sleep 1; ir Resumen; ir Codificadores; tel tap "Papelería: opciones"; sleep 2; $T/u.sh 14; tel tap Editar; sleep 2; tel foto d0; $T/u.sh 20
tel tap "Lab desc"; adb shell input keyevent 123; tel borra 12; tel atras; tel tap Guardar; sleep 4; tel foto d1; $T/u.sh 9; echo "desc=[$(sq "select description from product_category where name='Papelería'")]"
ir Tiendas; tel tap "Demo · Moda Malecón, Abierta"; sleep 3; tel tap "Editar información pública"; sleep 5; tel foto d2; $T/u.sh 25
ir Entregas; tel foto d3; $T/u.sh 45
hoja h.jpg d0.jpg d1.jpg d2.jpg d3.jpg
