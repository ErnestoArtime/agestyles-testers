q "select * from seller_member where id='selmem_01MAV2FCH6BSNPDFS9VPPZPJE0'"; q "select column_name from information_schema.columns where table_name='seller_member'" | tr '\n' ' '
entra.sh moda-gestor; tel foto a; tel ui | head -30
rol() { entra.sh $1; tel foto r_$1; echo "=== $1 resumen"; tel ui | cut -c1-90 | sed -n 1,40p; tel tap "Abrir menú"; tel sube 2; tel foto m1_$1; echo "--- menu"; tel ui | grep '^\*'; bb 2; tel foto m2_$1; tel ui | grep '^\*'; tel atras; }
rol electrohogar-almacen
hoja h.jpg a.jpg r_electrohogar-almacen.jpg m1_electrohogar-almacen.jpg m2_electrohogar-almacen.jpg
