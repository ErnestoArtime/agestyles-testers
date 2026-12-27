. $T/f.sh
adb shell cmd uimode night no; adb shell settings put system font_scale 1.6; sleep 3
ir n admin/resumen 6
for s in resumen tiendas usuarios pedidos planes codificadores entregas moneda mantenimiento portada; do ir n admin/$s 4; tel foto $s; done
tel tap "Abrir menú"; tel foto menu; tel ui; tel atras
ir n admin/codificadores 4; tel ui; tel tap "Nueva"; sleep 1; tel foto nueva; tel atras
hoja a.jpg resumen.jpg tiendas.jpg usuarios.jpg pedidos.jpg planes.jpg; hoja b.jpg codificadores.jpg entregas.jpg moneda.jpg mantenimiento.jpg portada.jpg; hoja c.jpg menu.jpg nueva.jpg
tel fallos
