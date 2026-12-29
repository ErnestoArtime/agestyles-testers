. $T/h.sh
tel baja 1; tel ui | grep -nE 'F '; N=$(tel ui | grep -E 'F ' | grep -n 'F M ' | cut -d: -f1); tel campo $((N-1)) "X"; teclado; tel foto k1; tel tap "Guardar cambios"; sleep 8; tel baja 1; tel foto k2; tel ui | sed -n 10,34p
sq "select v.title,ov.value,v.deleted_at from product_variant v join product p on p.id=v.product_id left join product_variant_option vo on vo.variant_id=v.id left join product_option_value ov on ov.id=vo.option_value_id where p.title like 'Pulover%'"
adb shell settings put system font_scale 1.0
tel cierra tienda; tel abre tienda; sleep 6; tel foto t1; tel ui | head -40
