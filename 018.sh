. $T/f.sh
ir n admin/codificadores 4; tel tap "Nueva cat"; tel campo 0 "Categoria con un nombre larguisimo para probar la letra grande en el telefono"; tel foto k0; tel campo 1 "Descripcion larga"; tel foto k1; tel ui | grep "F \|Crear"; cierrakb
red 0 503; tel tap "Crear cat"; sleep 1; tel foto k2; sleep 3; tel ui | grep "F "; red 3000 0
adb shell "input tap 540 2240; input tap 540 2240; input tap 540 2240"; sleep 2; tel foto k3; sleep 10; red 0 0; sleep 3; tel foto k4
db "select id,name,handle from product_category where name like 'Categoria con%'"; tail -6 $T/puerta.log | cut -c1-120
tel tap "Categoria con" ; sleep 1; tel foto k5; tel tap Borrar; sleep 2; tel foto k6; tel ui
hoja a.jpg k0.jpg k1.jpg k2.jpg k3.jpg; hoja b.jpg k4.jpg k5.jpg k6.jpg
