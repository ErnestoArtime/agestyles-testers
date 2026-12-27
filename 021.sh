. $T/f.sh
ir n admin/usuarios 4; ir n admin/codificadores 5
tel tap "Buscar cat"; tel escribe "Categoria con"; cierrakb; tel xy 540 1200;sleep 1; tel ui | head -5; tel tap Borrar 1; sleep 1; tel ui | grep "Borrar cat" | head -1
red 0 503; tel tap "Borrar categoría"; sleep 2; tel foto e1; tel atras; red 3000 0
tel xy 540 1200; tel tap Borrar 1; sleep 1; Y=$(tel ui | grep "^\* Borrar cat" | grep -o "\[[^]]*" ); echo $Y; tel tap "Borrar categoría"; tel foto e2; tel xy 540 1200; sleep 1; tel foto e3; sleep 9; tel foto e4; red 0 0
db "select name,deleted_at from product_category where name like 'Categoria con%'"
tail -4 $T/puerta.log | cut -c1-120
ir n admin/usuarios 4; tel tap "Ana Prueba"; sleep 2; tel foto u1; tel ui; tel baja; tel foto u2
hoja a.jpg e1.jpg e2.jpg e3.jpg e4.jpg; hoja b.jpg u1.jpg u2.jpg
