. $T/f.sh
tel cierra negocio; tel abre negocio; sleep 3; tel foto a0
for s in tiendas usuarios pedidos planes codificadores entregas moneda mantenimiento portada; do ir n admin/$s 4; tel foto $s; done
tel tap "Abrir menú"; tel foto menu; tel ui | tail -8; tel atras
ir n admin/codificadores 4; tel tap "Electrónica: op"; tel foto ops; tel ui | head -20; tel atras; tel tap "Nueva cat"; tel foto nueva; tel atras
hoja a.jpg a0.jpg tiendas.jpg usuarios.jpg pedidos.jpg planes.jpg; hoja b.jpg codificadores.jpg entregas.jpg moneda.jpg mantenimiento.jpg portada.jpg; hoja c.jpg menu.jpg ops.jpg nueva.jpg
tel fallos
