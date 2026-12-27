. $T/f.sh
tel campo 1 "electronica"; tel foto p2; tel atras; u | sed -n 6,20p; tel tap "Electrónica" 0; sleep 1; u | grep "Dentro de"; tel tap "Guardar cambios"; sleep 4; tel foto mov; u | sed -n 1,16p
# buscar
tel campo 0 "electronica"; sleep 1; tel foto b1; u | head -12; tel tap "Borrar búsqueda"; tel campo 0 "SANDÁLIAS"; tel campo 0 "sandalias"; sleep 1;  u | head -14; tel foto b2; tel atras; tel tap "Borrar búsqueda"
# plegar
tel tap "Plegar las subcategorías de Electrónica"; sleep 1; u | sed -n 5,9p
# mover
tel tap "Zapatos Lab: opciones"; for i in 1 2; do tel tap Subir; sleep 5; tel ui | grep Posici; done; tel foto pos; tel tap Bajar; sleep 5; tel ui | grep Posici; tel tap "Cerrar" 1; sleep 1; u | grep opciones
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select name,rank,parent_category_id is null,is_active,metadata from product_category where deleted_at is null order by 3 desc,2"
hoja h.jpg p2.jpg mov.jpg b1.jpg b2.jpg
adb shell input tap 74 215; sleep 2; tel foto dr; tel atras
tail -25 $T/puerta.log | cut -c1-200
