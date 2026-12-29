. $T/h.sh
cat >> $T/h.sh <<'H'
# en X Y BORRAR TEXTO
en(){ adb shell input tap $1 $2; sleep 1; adb shell input keyevent 123; for i in $(seq $3); do adb shell input keyevent 67; done; [ -n "$4" ] && adb shell input text "$4"; sleep .5; teclado; }
H
. $T/h.sh
en 250 1446 2 ""; tel ui | grep 'F '; en 500 1680 1 "XL"; tel ui | grep 'F '; tel foto l1; tel tap "Guardar cambios"; sleep 8; tel baja 1; tel foto l2; tel ui | sed -n 8,30p
sq "select v.title,ov.value,v.deleted_at from product_variant v join product p on p.id=v.product_id left join product_variant_option vo on vo.variant_id=v.id left join product_option_value ov on ov.id=vo.option_value_id where p.title like 'Pulover%'"
tel cierra tienda; tel abre tienda; sleep 5; tel tap "Pulover dos colores"; sleep 5; tel foto t1; tel baja 1; tel foto t2; tel ui
