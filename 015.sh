. $T/f.sh
cat >> $T/f.sh <<'E'
admin(){ adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 admin@lab.example; tel campo 1 Laboratorio-2026; tel tap Continuar; sleep 8; }
E
. $T/f.sh; admin; tel foto a0; tel ui | head -40
for s in resumen tiendas usuarios pedidos planes codificadores categorias entregas moneda revision mantenimiento subdominios avisos portada; do ir n admin/$s 4; tel foto $s; echo "== $s"; chicos; done
tel tap "Abrir menú"; tel foto menu; tel ui | grep "^\*"
hoja a.jpg a0.jpg tiendas.jpg usuarios.jpg pedidos.jpg planes.jpg; hoja b.jpg codificadores.jpg categorias.jpg entregas.jpg moneda.jpg revision.jpg; hoja c.jpg mantenimiento.jpg subdominios.jpg avisos.jpg portada.jpg menu.jpg
tel fallos
